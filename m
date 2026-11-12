From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] htmlcxx: fix build
Date: Thu, 12 Nov 2026 11:45:09 +0000
Message-ID: <587152.patch.90432545670c@nixpkgs.nixlore.dev>
In-Reply-To: <587152@nixpkgs.nixlore.dev>
References: <587152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587152/commits/90432545670ca8c286176db0a24e76cb156ca879
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htmlcxx/c++20.patch | 69 +++++++++++++++++++++++++++++
 pkgs/by-name/ht/htmlcxx/package.nix |  1 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ht/htmlcxx/c++20.patch

diff --git a/pkgs/by-name/ht/htmlcxx/c++20.patch b/pkgs/by-name/ht/htmlcxx/c++20.patch
new file mode 100644
index 000000000000..f0dbc944a626
--- /dev/null
+++ b/pkgs/by-name/ht/htmlcxx/c++20.patch
@@ -0,0 +1,69 @@
+diff --git a/html/tree.h b/html/tree.h
+index 8c8a5e4..0c359ab 100644
+--- a/html/tree.h
++++ b/html/tree.h
+@@ -416,8 +416,8 @@ tree<T, tree_node_allocator>::~tree()
+ template <class T, class tree_node_allocator>
+ void tree<T, tree_node_allocator>::head_initialise_() 
+    { 
+-   head = alloc_.allocate(1,0); // MSVC does not have default second argument 
+-   feet = alloc_.allocate(1,0);
++   head = alloc_.allocate(1);
++   feet = alloc_.allocate(1);
+ 
+    head->parent=0;
+    head->first_child=0;
+@@ -672,7 +672,7 @@ iter tree<T, tree_node_allocator>::append_child(iter position)
+    {
+    assert(position.node!=head);
+ 
+-   tree_node* tmp = alloc_.allocate(1,0);
++   tree_node* tmp = alloc_.allocate(1);
+    kp::constructor(&tmp->data);
+    tmp->first_child=0;
+    tmp->last_child=0;
+@@ -700,7 +700,7 @@ iter tree<T, tree_node_allocator>::append_child(iter position, const T& x)
+    // the API change.
+    assert(position.node!=head);
+ 
+-   tree_node* tmp = alloc_.allocate(1,0);
++   tree_node* tmp = alloc_.allocate(1);
+    kp::constructor(&tmp->data, x);
+    tmp->first_child=0;
+    tmp->last_child=0;
+@@ -756,7 +756,7 @@ iter tree<T, tree_node_allocator>::insert(iter position, const T& x)
+       position.node=feet; // Backward compatibility: when calling insert on a null node,
+                           // insert before the feet.
+       }
+-   tree_node* tmp = alloc_.allocate(1,0);
++   tree_node* tmp = alloc_.allocate(1);
+    kp::constructor(&tmp->data, x);
+    tmp->first_child=0;
+    tmp->last_child=0;
+@@ -776,7 +776,7 @@ iter tree<T, tree_node_allocator>::insert(iter position, const T& x)
+ template <class T, class tree_node_allocator>
+ typename tree<T, tree_node_allocator>::sibling_iterator tree<T, tree_node_allocator>::insert(sibling_iterator position, const T& x)
+    {
+-   tree_node* tmp = alloc_.allocate(1,0);
++   tree_node* tmp = alloc_.allocate(1);
+    kp::constructor(&tmp->data, x);
+    tmp->first_child=0;
+    tmp->last_child=0;
+@@ -804,7 +804,7 @@ template <class T, class tree_node_allocator>
+ template <class iter>
+ iter tree<T, tree_node_allocator>::insert_after(iter position, const T& x)
+    {
+-   tree_node* tmp = alloc_.allocate(1,0);
++   tree_node* tmp = alloc_.allocate(1);
+    kp::constructor(&tmp->data, x);
+    tmp->first_child=0;
+    tmp->last_child=0;
+@@ -864,7 +864,7 @@ iter tree<T, tree_node_allocator>::replace(iter position, const iterator_base& f
+ 
+    // replace the node at position with head of the replacement tree at from
+    erase_children(position);  
+-   tree_node* tmp = alloc_.allocate(1,0);
++   tree_node* tmp = alloc_.allocate(1);
+    kp::constructor(&tmp->data, (*from));
+    tmp->first_child=0;
+    tmp->last_child=0;
diff --git a/pkgs/by-name/ht/htmlcxx/package.nix b/pkgs/by-name/ht/htmlcxx/package.nix
index 27266cf94378..28cc75df32ac 100644
--- a/pkgs/by-name/ht/htmlcxx/package.nix
+++ b/pkgs/by-name/ht/htmlcxx/package.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./ptrdiff.patch
     ./c++17.patch
+    ./c++20.patch
   ];
 
   postPatch = ''
