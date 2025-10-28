From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: deprecate fold
Date: Tue, 28 Oct 2025 18:50:52 +0000
Message-ID: <456532.patch.f4d36941eba6@nixpkgs.nixlore.dev>
In-Reply-To: <456532@nixpkgs.nixlore.dev>
References: <456532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456532/commits/f4d36941eba6c290a1f839b77f85d9579f087c22
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix      | 10 ++++++----
 lib/tests/misc.nix | 15 ++++++---------
 2 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index a59613f06ef3..fa2a526d1602 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -9,7 +9,6 @@ let
     min
     id
     warn
-    pipe
     ;
   inherit (lib.attrsets) mapAttrs attrNames;
   inherit (lib) max;
@@ -144,10 +143,13 @@ rec {
     fold' 0;
 
   /**
-    `fold` is an alias of `foldr` for historic reasons
+    `fold` is an alias of `foldr` for historic reasons.
+
+    ::: {.warning}
+    This function will be removed in 26.05.
+    :::
   */
-  # FIXME(Profpatsch): deprecate?
-  fold = foldr;
+  fold = warn "fold has been deprecated, use foldr instead" foldr;
 
   /**
     “left fold”, like `foldr`, but from the left:
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d12c27c34bbc..e907054a131b 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1288,25 +1288,23 @@ runTests {
     expected = [ 15 ];
   };
 
-  testFold =
+  testFoldr =
     let
-      f = op: fold: fold op 0 (range 0 100);
-      # fold with associative operator
+      f = op: foldr: foldr op 0 (range 0 100);
+      # foldr with associative operator
       assoc = f builtins.add;
-      # fold with non-associative operator
+      # foldr with non-associative operator
       nonAssoc = f builtins.sub;
     in
     {
       expr = {
         assocRight = assoc foldr;
-        # right fold with assoc operator is same as left fold
+        # foldr with assoc operator is same as foldl
         assocRightIsLeft = assoc foldr == assoc foldl;
         nonAssocRight = nonAssoc foldr;
         nonAssocLeft = nonAssoc foldl;
-        # with non-assoc operator the fold results are not the same
+        # with non-assoc operator the foldr results are not the same
         nonAssocRightIsNotLeft = nonAssoc foldl != nonAssoc foldr;
-        # fold is an alias for foldr
-        foldIsRight = nonAssoc fold == nonAssoc foldr;
       };
       expected = {
         assocRight = 5050;
@@ -1314,7 +1312,6 @@ runTests {
         nonAssocRight = 50;
         nonAssocLeft = (-5050);
         nonAssocRightIsNotLeft = true;
-        foldIsRight = true;
       };
     };
 
