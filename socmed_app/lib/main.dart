import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

void main() {
  runApp(const BakingApp());
}

class BakingApp extends StatelessWidget {
  const BakingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> posts = const [
    {"type": "image", "media": "https://richanddelish.com/wp-content/uploads/2023/04/Matildas-Chocolate-Cake.jpg", "title": "Chocolate Cake", "author": "Baker Studio"},
    {"type": "gif", "media": "https://media.tenor.com/Ign5fLPzUQwAAAAM/pumpkin-pie-pie.gif", "title": "Egg Pie", "author": "Sweet Studio"},
    {"type": "image", "media": "https://homebodyeats.com/wp-content/uploads/2023/06/vanilla-cupcake-frosting-720x720.jpg", "title": "Cupcakes", "author": "Sweet Delights"},
    {"type": "image", "media": "https://www.yourhomebasedmom.com/wp-content/uploads/2020/06/strawberry-tart-14-1.jpg", "title": "Strawberry Tart", "author": "Tart Lovers"},
    {"type": "gif", "media": "https://media.tenor.com/tZ7Nh3ATXIAAAAAM/lasagna-pastas.gif", "title": "Lasagna", "author": "Pastry Pro"},
    {"type": "image", "media": "https://www.resplendentkitchen.com/wp-content/uploads/2024/07/Vegan-Banana-Bread-GF05943-1.jpg", "title": "Banana Bread", "author": "Baker Studio"},
    {"type": "gif", "media": "https://media.tenor.com/3FXj0DDsIksAAAAM/pie-apple-pie.gif", "title": "Apple Pie", "author": "Try it yourself"},
    {"type": "image", "media": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAbByOGxeCf8yoSEAcoSsWIN1eCW7l4PpQtQ&s", "title": "Cheesecake", "author": "Bakery Port"},
  ];

  final Set<int> favorites = {};
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // Filter posts based on search
    final filteredPosts = posts
        .where((post) =>
        post['title']!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.black),
              child: Text("Menu", style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Log Out"),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: null, // Remove default title to allow actions to align correctly
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0), // Add padding to the right
            child: Center(
              child: Text(
                "Baking Gallery",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search baking...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
        ),
      ),
      body: MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        padding: const EdgeInsets.all(12),
        itemCount: filteredPosts.length,
        itemBuilder: (context, index) {
          final post = filteredPosts[index];
          final isFavorite = favorites.contains(index);

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PostDetailsScreen(
                    imageUrl: post['media']!,
                    title: post['title']!,
                  ),
                ),
              );
            },
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.network(
                          post['media']!,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, ImageChunkEvent? progress) {
                            if (progress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                value: progress.expectedTotalBytes != null
                                    ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.error),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          post['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                        child: Text(
                          post['author']!,
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
                // Favorite icon
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        if (isFavorite) {
                          favorites.remove(index);
                        } else {
                          favorites.add(index);
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Favorites"),
        ],
      ),
    );
  }
}

class PostDetailsScreen extends StatelessWidget {
  final String imageUrl;
  final String title;

  const PostDetailsScreen({super.key, required this.imageUrl, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Image.network(imageUrl, fit: BoxFit.cover)),
    );
  }
}
