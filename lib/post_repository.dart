import 'dart:convert';
import 'package:http/http.dart' as http;
import 'post.dart';

class PostRepository {
  final String baseUrl = "https://jsonplaceholder.typicode.com";
  final Duration _timeout = const Duration(seconds: 10);

  Future<List<Post>> fetchPosts() async {
    final response = await http
        .get(Uri.parse('$baseUrl/posts'))
        .timeout(_timeout);

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => Post.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load posts (${response.statusCode})');
    }
  }

  Future<Post> createPost(Post post) async {
    final response = await http
        .post(
      Uri.parse('$baseUrl/posts'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(post.toJson()),
    )
        .timeout(_timeout);

    if (response.statusCode == 201) {
      return Post.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create post (${response.statusCode})');
    }
  }
}