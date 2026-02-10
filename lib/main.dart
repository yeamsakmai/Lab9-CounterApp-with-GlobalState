import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app/controllers/counter_state.dart';
import 'app/views/home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}