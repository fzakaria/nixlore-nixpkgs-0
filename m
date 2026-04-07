From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/fileset/internal.nix: nixfmt
Date: Tue, 07 Apr 2026 15:45:04 +0000
Message-ID: <507639.patch.45f2fdec4a0e@nixpkgs.nixlore.dev>
In-Reply-To: <507639@nixpkgs.nixlore.dev>
References: <507639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507639/commits/45f2fdec4a0e353ab1148d96290e0a830934eb4d
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/internal.nix | 6 ++----
 lib/lists.nix            | 4 +---
 lib/tests/misc.nix       | 5 ++++-
 3 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index ecbe357afaef..6a9876d9d92f 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -835,8 +835,7 @@ rec {
       # The common base components prefix, e.g.
       # (/foo/bar, /foo/bar/baz) -> /foo/bar
       # (/foo/bar, /foo/baz) -> /foo
-      commonBaseComponentsLength =
-        commonPrefixLength fileset1._internalBaseComponents fileset2._internalBaseComponents;
+      commonBaseComponentsLength = commonPrefixLength fileset1._internalBaseComponents fileset2._internalBaseComponents;
 
       # To be able to intersect filesetTree's together, they need to have the same base path.
       # Base paths can be intersected by taking the longest one (if any)
@@ -916,8 +915,7 @@ rec {
       # The common base components prefix, e.g.
       # (/foo/bar, /foo/bar/baz) -> /foo/bar
       # (/foo/bar, /foo/baz) -> /foo
-      commonBaseComponentsLength =
-        commonPrefixLength positive._internalBaseComponents negative._internalBaseComponents;
+      commonBaseComponentsLength = commonPrefixLength positive._internalBaseComponents negative._internalBaseComponents;
 
       # We need filesetTree's with the same base to be able to compute the difference between them
       # This here is the filesetTree from the negative file set, but for a base path that matches the positive file set.
diff --git a/lib/lists.nix b/lib/lists.nix
index 1193b57f8b54..57a294e407b5 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1767,9 +1767,7 @@ rec {
 
     :::
   */
-  commonPrefix =
-    list1: list2:
-    take (commonPrefixLength list1 list2) list1;
+  commonPrefix = list1: list2: take (commonPrefixLength list1 list2) list1;
 
   /**
     Returns the length of the common prefix of two lists,
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index a256ce9b6422..4c956bc6e3d6 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1809,7 +1809,10 @@ runTests {
     expected = 3;
   };
   testListCommonPrefixLengthLazy = {
-    expr = lists.commonPrefixLength [ 1 ] [ 1 (abort "lib.lists.commonPrefixLength shouldn't evaluate this") ];
+    expr =
+      lists.commonPrefixLength
+        [ 1 ]
+        [ 1 (abort "lib.lists.commonPrefixLength shouldn't evaluate this") ];
     expected = 1;
   };
   testListCommonPrefixLengthLong =
