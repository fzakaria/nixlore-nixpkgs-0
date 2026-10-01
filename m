From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemon-graph: fix build with C++20
Date: Thu, 01 Oct 2026 08:23:21 +0000
Message-ID: <568934.patch.5ca1daa448cf@nixpkgs.nixlore.dev>
In-Reply-To: <568934@nixpkgs.nixlore.dev>
References: <568934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568934/commits/5ca1daa448cf08dbf409eba9adad0eb580da6847
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../le/lemon-graph/fix_path_allocator.patch   | 68 +++++++++++++++++++
 pkgs/by-name/le/lemon-graph/package.nix       |  3 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/le/lemon-graph/fix_path_allocator.patch

diff --git a/pkgs/by-name/le/lemon-graph/fix_path_allocator.patch b/pkgs/by-name/le/lemon-graph/fix_path_allocator.patch
new file mode 100644
index 000000000000..fef88eae5d14
--- /dev/null
+++ b/pkgs/by-name/le/lemon-graph/fix_path_allocator.patch
@@ -0,0 +1,68 @@
+diff --git a/lemon/path.h b/lemon/path.h
+--- a/lemon/path.h
++++ b/lemon/path.h
+@@ -26,6 +26,7 @@
+ 
+ #include <vector>
+ #include <algorithm>
++#include <memory>
+ 
+ #include <lemon/error.h>
+ #include <lemon/core.h>
+@@ -448,7 +449,10 @@ namespace lemon {
+ 
+     Node *first, *last;
+ 
+-    std::allocator<Node> alloc;
++    typedef std::allocator<Node> Allocator;
++    typedef std::allocator_traits<Allocator> AllocatorTraits;
++
++    Allocator alloc;
+ 
+   public:
+ 
+@@ -582,7 +586,7 @@ namespace lemon {
+     void clear() {
+       while (first != 0) {
+         last = first->next;
+-        alloc.destroy(first);
++        AllocatorTraits::destroy(alloc, first);
+         alloc.deallocate(first, 1);
+         first = last;
+       }
+@@ -596,7 +600,7 @@ namespace lemon {
+     /// \brief Add a new arc before the current path
+     void addFront(const Arc& arc) {
+       Node *node = alloc.allocate(1);
+-      alloc.construct(node, Node());
++      AllocatorTraits::construct(alloc, node, Node());
+       node->prev = 0;
+       node->next = first;
+       node->arc = arc;
+@@ -617,7 +621,7 @@ namespace lemon {
+       } else {
+         last = 0;
+       }
+-      alloc.destroy(node);
++      AllocatorTraits::destroy(alloc, node);
+       alloc.deallocate(node, 1);
+     }
+ 
+@@ -629,7 +633,7 @@ namespace lemon {
+     /// \brief Add a new arc behind the current path.
+     void addBack(const Arc& arc) {
+       Node *node = alloc.allocate(1);
+-      alloc.construct(node, Node());
++      AllocatorTraits::construct(alloc, node, Node());
+       node->next = 0;
+       node->prev = last;
+       node->arc = arc;
+@@ -650,7 +654,7 @@ namespace lemon {
+       } else {
+         first = 0;
+       }
+-      alloc.destroy(node);
++      AllocatorTraits::destroy(alloc, node);
+       alloc.deallocate(node, 1);
+     }
+ 
diff --git a/pkgs/by-name/le/lemon-graph/package.nix b/pkgs/by-name/le/lemon-graph/package.nix
index 0490bbc5187e..58e08d50c58d 100644
--- a/pkgs/by-name/le/lemon-graph/package.nix
+++ b/pkgs/by-name/le/lemon-graph/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # fix C++20 compatibility. vendored from https://github.com/The-OpenROAD-Project/lemon-graph/commit/f871b10396270cfd09ffddc4b6ead07722e9c232
     ./update_cxx20.patch
+
+    # fix C++20 compatibility of ListPath, submitted to OpenROAD's fork in https://github.com/The-OpenROAD-Project/lemon-graph/pull/5
+    ./fix_path_allocator.patch
   ];
 
   meta = {
