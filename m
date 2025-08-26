From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.packagesFromDirectoryRecursive: add `recurseIntoDirectory` test
Date: Tue, 26 Aug 2025 20:10:31 +0000
Message-ID: <437251.patch.847fc6c93c76@nixpkgs.nixlore.dev>
In-Reply-To: <437251@nixpkgs.nixlore.dev>
References: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251/commits/847fc6c93c76705ee2eaa5ec9df7f99b7ae80215
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix                            | 39 +++++++++++++++++++
 .../packages-from-directory/non-scope/a.nix   |  1 +
 .../packages-from-directory/non-scope/b.nix   |  1 +
 .../non-scope/my-group/b.nix                  |  1 +
 4 files changed, 42 insertions(+)
 create mode 100644 lib/tests/packages-from-directory/non-scope/a.nix
 create mode 100644 lib/tests/packages-from-directory/non-scope/b.nix
 create mode 100644 lib/tests/packages-from-directory/non-scope/my-group/b.nix

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d12c27c34bbc..c43ad3b24175 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4696,6 +4696,45 @@ runTests {
       };
     };
 
+  # Check that `packagesFromDirectoryRecursive` can be used to create scopes
+  # for sub-directories
+  testPackagesFromDirectoryOneScope =
+    let
+      inherit (lib) makeScope;
+      originalScope = makeScope lib.callPackageWith (_: {
+        a = "a from original scope";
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
+            inherit (originalScope) callPackage newScope;
+            directory = ./packages-from-directory/non-scope;
+            # The `recurseIntoDirectory` argument is very important for the
+            # flexibility of the API. Do not remove it!
+            recurseIntoDirectory =
+              processDir: args: lib.recurseIntoAttrs (makeScope args.newScope (self: processDir args));
+          });
+      expected = lib.recurseIntoAttrs {
+        a = "a from non-scope";
+        b = "b from non-scope";
+        my-group = lib.recurseIntoAttrs {
+          b = "b from my-group, b from non-scope = b from original scope";
+        };
+      };
+    };
+
   testFilesystemResolveDefaultNixFile1 = {
     expr = lib.filesystem.resolveDefaultNix ./foo.nix;
     expected = ./foo.nix;
diff --git a/lib/tests/packages-from-directory/non-scope/a.nix b/lib/tests/packages-from-directory/non-scope/a.nix
new file mode 100644
index 000000000000..3c3c3f9be7cc
--- /dev/null
+++ b/lib/tests/packages-from-directory/non-scope/a.nix
@@ -0,0 +1 @@
+{ }: "a from non-scope"
diff --git a/lib/tests/packages-from-directory/non-scope/b.nix b/lib/tests/packages-from-directory/non-scope/b.nix
new file mode 100644
index 000000000000..e320169e9590
--- /dev/null
+++ b/lib/tests/packages-from-directory/non-scope/b.nix
@@ -0,0 +1 @@
+{ }: "b from non-scope"
diff --git a/lib/tests/packages-from-directory/non-scope/my-group/b.nix b/lib/tests/packages-from-directory/non-scope/my-group/b.nix
new file mode 100644
index 000000000000..b3377ea02e70
--- /dev/null
+++ b/lib/tests/packages-from-directory/non-scope/my-group/b.nix
@@ -0,0 +1 @@
+{ b }: "b from my-group, b from non-scope = ${b}"
