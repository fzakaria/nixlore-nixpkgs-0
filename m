From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/fileset/internal.nix: introduce `lib.lists.commonPrefixLength`
Date: Tue, 07 Apr 2026 15:45:03 +0000
Message-ID: <507639.patch.9a70ebfb147d@nixpkgs.nixlore.dev>
In-Reply-To: <507639@nixpkgs.nixlore.dev>
References: <507639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507639/commits/9a70ebfb147d6c4ef9d2822c0d3ebde8ce06ef12
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracts the existing length-computation logic from `commonPrefix` into
its own function so callers that only need the length can avoid the
intermediate list allocation. `commonPrefix` is reimplemented in terms
of the new function. Updates the two TODOs in `lib/fileset/internal.nix`
that were waiting for this.
---
 lib/fileset/internal.nix |  7 +++----
 lib/lists.nix            | 35 +++++++++++++++++++++++++++++++++--
 lib/tests/misc.nix       | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 69 insertions(+), 6 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 675027c1fee0..ecbe357afaef 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -30,6 +30,7 @@ let
   inherit (lib.lists)
     all
     commonPrefix
+    commonPrefixLength
     concatLists
     elemAt
     filter
@@ -835,8 +836,7 @@ rec {
       # (/foo/bar, /foo/bar/baz) -> /foo/bar
       # (/foo/bar, /foo/baz) -> /foo
       commonBaseComponentsLength =
-        # TODO: Have a `lib.lists.commonPrefixLength` function such that we don't need the list allocation from commonPrefix here
-        length (commonPrefix fileset1._internalBaseComponents fileset2._internalBaseComponents);
+        commonPrefixLength fileset1._internalBaseComponents fileset2._internalBaseComponents;
 
       # To be able to intersect filesetTree's together, they need to have the same base path.
       # Base paths can be intersected by taking the longest one (if any)
@@ -917,8 +917,7 @@ rec {
       # (/foo/bar, /foo/bar/baz) -> /foo/bar
       # (/foo/bar, /foo/baz) -> /foo
       commonBaseComponentsLength =
-        # TODO: Have a `lib.lists.commonPrefixLength` function such that we don't need the list allocation from commonPrefix here
-        length (commonPrefix positive._internalBaseComponents negative._internalBaseComponents);
+        commonPrefixLength positive._internalBaseComponents negative._internalBaseComponents;
 
       # We need filesetTree's with the same base to be able to compute the difference between them
       # This here is the filesetTree from the negative file set, but for a base path that matches the positive file set.
diff --git a/lib/lists.nix b/lib/lists.nix
index abd9aceed0e3..1193b57f8b54 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1768,6 +1768,38 @@ rec {
     :::
   */
   commonPrefix =
+    list1: list2:
+    take (commonPrefixLength list1 list2) list1;
+
+  /**
+    Returns the length of the common prefix of two lists,
+    i.e. the number of leading elements that are pairwise equal.
+
+    This is more efficient than `length (commonPrefix a b)` because
+    it avoids allocating an intermediate list.
+
+    # Type
+
+    ```
+    commonPrefixLength :: [a] -> [a] -> Int
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.lists.commonPrefixLength` usage example
+
+    ```nix
+    commonPrefixLength [ 1 2 3 4 5 6 ] [ 1 2 4 8 ]
+    => 2
+    commonPrefixLength [ 1 2 3 ] [ 1 2 3 4 5 ]
+    => 3
+    commonPrefixLength [ 1 2 3 ] [ 4 5 6 ]
+    => 0
+    ```
+
+    :::
+  */
+  commonPrefixLength =
     list1: list2:
     let
       # Zip the lists together into a list of booleans whether each element matches
@@ -1776,9 +1808,8 @@ rec {
       # which will then also be the length of the common prefix.
       # If all elements match, we fall back to the length of the zipped list,
       # which is the same as the length of the smaller list.
-      commonPrefixLength = findFirstIndex id (length matchings) matchings;
     in
-    take commonPrefixLength list1;
+    findFirstIndex id (length matchings) matchings;
 
   /**
     Returns the last element of a list.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 1a69d7dfb484..a256ce9b6422 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1788,6 +1788,39 @@ runTests {
       expected = longList;
     };
 
+  testListCommonPrefixLengthExample1 = {
+    expr = lists.commonPrefixLength [ 1 2 3 4 5 6 ] [ 1 2 4 8 ];
+    expected = 2;
+  };
+  testListCommonPrefixLengthExample2 = {
+    expr = lists.commonPrefixLength [ 1 2 3 ] [ 1 2 3 4 5 ];
+    expected = 3;
+  };
+  testListCommonPrefixLengthExample3 = {
+    expr = lists.commonPrefixLength [ 1 2 3 ] [ 4 5 6 ];
+    expected = 0;
+  };
+  testListCommonPrefixLengthEmpty = {
+    expr = lists.commonPrefixLength [ ] [ 1 2 3 ];
+    expected = 0;
+  };
+  testListCommonPrefixLengthSame = {
+    expr = lists.commonPrefixLength [ 1 2 3 ] [ 1 2 3 ];
+    expected = 3;
+  };
+  testListCommonPrefixLengthLazy = {
+    expr = lists.commonPrefixLength [ 1 ] [ 1 (abort "lib.lists.commonPrefixLength shouldn't evaluate this") ];
+    expected = 1;
+  };
+  testListCommonPrefixLengthLong =
+    let
+      longList = genList (n: n) 100000;
+    in
+    {
+      expr = lists.commonPrefixLength longList longList;
+      expected = 100000;
+    };
+
   testSort = {
     expr = sort builtins.lessThan [
       40
