From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.packagesFromDirectoryRecursive: default to newScope from callPackage
Date: Wed, 27 Aug 2025 07:20:52 +0000
Message-ID: <437426.patch.562acd3fb9b4@nixpkgs.nixlore.dev>
In-Reply-To: <437426@nixpkgs.nixlore.dev>
References: <437426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437426/commits/562acd3fb9b4c40aba28b86e3219a4bfa01bb41a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based on https://github.com/NixOS/nixpkgs/pull/359984#discussion_r2001178033
and fixes the issue described in https://github.com/NixOS/nixpkgs/pull/437251.

When no scope is provided, we fall back to the scope defined by
callPackage. This way, we can still control whether to use nested
scopes via passing 'newScope' as argument or not, while not failing in
case no 'newScope' is provided.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 lib/filesystem.nix                            |   2 +-
 lib/tests/misc.nix                            | 116 ++++++++++++------
 .../plain/my-namespace/b.nix                  |   1 +
 3 files changed, 79 insertions(+), 40 deletions(-)
 create mode 100644 lib/tests/packages-from-directory/plain/my-namespace/b.nix

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index a950720602a7..f90164ef4c33 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -424,7 +424,7 @@ in
     in
     {
       callPackage,
-      newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",
+      newScope ? (callPackage ({ newScope }: { inherit newScope; }) { }).newScope,
       directory,
     }@args:
     let
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 880396a0de72..d3d7bf42ae65 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4205,56 +4205,94 @@ runTests {
     expected = false;
   };
 
-  testPackagesFromDirectoryRecursive = {
-    expr = packagesFromDirectoryRecursive {
-      callPackage = path: overrides: import path overrides;
-      directory = ./packages-from-directory/plain;
-    };
-    expected = {
-      a = "a";
-      b = "b";
-      # Note: Other files/directories in `./test-data/c/` are ignored and can be
-      # used by `package.nix`.
-      c = "c";
-      my-namespace = {
-        d = "d";
-        e = "e";
-        f = "f";
-        my-sub-namespace = {
-          g = "g";
-          h = "h";
+  testPackagesFromDirectoryRecursive =
+    let
+      inherit (lib) makeScope;
+      originalScope = makeScope lib.callPackageWith (_: {
+        b = "b from original scope";
+      });
+    in
+    {
+      expr =
+        lib.filterAttrsRecursive
+          (
+            name: value:
+            !lib.elem name [
+              "callPackage"
+              "newScope"
+              "overrideScope"
+              "packages"
+            ]
+          )
+          (packagesFromDirectoryRecursive {
+            inherit (originalScope) callPackage;
+            directory = ./packages-from-directory/plain;
+          });
+      expected = {
+        a = "a";
+        b = "b";
+        # Note: Other files/directories in `./test-data/c/` are ignored and can be
+        # used by `package.nix`.
+        c = "c";
+        my-namespace = {
+          b = "b from original scope";
+          d = "d";
+          e = "e";
+          f = "f";
+          my-sub-namespace = {
+            g = "g";
+            h = "h";
+          };
         };
       };
     };
-  };
 
   # Make sure that passing a string for the `directory` works.
   #
   # See: https://github.com/NixOS/nixpkgs/pull/361424#discussion_r1934813568
   # See: https://github.com/NixOS/nix/issues/9428
-  testPackagesFromDirectoryRecursiveStringDirectory = {
-    expr = packagesFromDirectoryRecursive {
-      callPackage = path: overrides: import path overrides;
-      # Do NOT remove the `builtins.toString` call here!!!
-      directory = builtins.toString ./packages-from-directory/plain;
-    };
-    expected = {
-      a = "a";
-      b = "b";
-      # Note: Other files/directories in `./test-data/c/` are ignored and can be
-      # used by `package.nix`.
-      c = "c";
-      my-namespace = {
-        d = "d";
-        e = "e";
-        f = "f";
-        my-sub-namespace = {
-          g = "g";
-          h = "h";
+  testPackagesFromDirectoryRecursiveStringDirectory =
+    let
+      inherit (lib) makeScope;
+      originalScope = makeScope lib.callPackageWith (_: {
+        b = "b from original scope";
+      });
+    in
+    {
+      expr =
+        lib.filterAttrsRecursive
+          (
+            name: value:
+            !lib.elem name [
+              "callPackage"
+              "newScope"
+              "overrideScope"
+              "packages"
+            ]
+          )
+          (packagesFromDirectoryRecursive {
+            inherit (originalScope) callPackage;
+            # Do NOT remove the `builtins.toString` call here!!!
+            directory = builtins.toString ./packages-from-directory/plain;
+          });
+      expected = {
+        a = "a";
+        b = "b";
+        # Note: Other files/directories in `./test-data/c/` are ignored and can be
+        # used by `package.nix`.
+        c = "c";
+        my-namespace = {
+          b = "b from original scope";
+          d = "d";
+          e = "e";
+          f = "f";
+          my-sub-namespace = {
+            g = "g";
+            h = "h";
+          };
         };
       };
     };
-  };
 
   # Check that `packagesFromDirectoryRecursive` can process a directory with a
   # top-level `package.nix` file into a single package.
diff --git a/lib/tests/packages-from-directory/plain/my-namespace/b.nix b/lib/tests/packages-from-directory/plain/my-namespace/b.nix
new file mode 100644
index 000000000000..555d25c09995
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/my-namespace/b.nix
@@ -0,0 +1 @@
+{ b }: b
