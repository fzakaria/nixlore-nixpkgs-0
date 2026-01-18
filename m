From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.filesystem.listFilesRecursiveCond: init
Date: Sun, 18 Jan 2026 18:11:02 +0000
Message-ID: <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
In-Reply-To: <481379@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379/commits/1d35fb2f1b42160f17cd649808aa66a0949f1e6a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix | 69 ++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 66 insertions(+), 3 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 47ca72543ca6..ae541a8ea096 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -7,7 +7,10 @@
 # Tested in lib/tests/filesystem.sh
 let
   inherit (builtins)
+    attrNames
+    concatMap
     pathExists
+    readDir
     toString
     ;
 
@@ -17,9 +20,7 @@ let
     packagesFromDirectoryRecursive
     ;
 
-  inherit (lib.strings)
-    hasSuffix
-    ;
+  inherit (lib.strings) hasSuffix;
 in
 
 {
@@ -241,6 +242,68 @@ in
     in
     dir: lib.flatten (internalFunc dir);
 
+  /**
+    Lists files conditionally from a directory tree.
+
+    Given a directory and some condition, return a flattened list of all files that matched the condition.
+
+    # Inputs
+
+    `dir`
+
+    : The path to recursively list files from
+
+    `condition`
+
+    : The condition is a function that receives the filename as argument and returns a boolean.
+
+    # Type
+
+    ```
+    listFilesRecursiveCond :: Path -> (String -> Bool) -> [ Path ]
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.filesystem.listFilesRecursiveCond` usage example
+
+    ```nix
+    listFilesRecursiveCond ./modules (filename: true)
+    => [./modules/foo.nix ./modules/nested/_bar.nix ./modules/nested/baz.json]
+
+    listFilesRecursiveCond ./modules (lib.hasSuffix ".nix")
+    => [./modules/foo.nix ./modules/nested/_bar.nix]
+
+    listFilesRecursiveCond ./modules (filename: lib.hasSuffix ".nix" filename && !lib.hasPrefix "_" filename)
+    => [./modules/foo.nix]
+    ```
+
+    :::
+  */
+  listFilesRecursiveCond =
+    dir: condition:
+    let
+      internalFunc =
+        folder:
+        let
+          contents = readDir folder;
+        in
+        concatMap (
+          filename:
+          let
+            subpath = folder + "/${filename}";
+            type = contents.${filename};
+          in
+          if type == "regular" && condition filename then
+            [ subpath ]
+          else if type == "directory" then
+            internalFunc subpath
+          else
+            [ ]
+        ) (attrNames contents);
+    in
+    internalFunc dir;
+
   /**
     Transform a directory tree containing package files suitable for
     `callPackage` into a matching nested attribute set of derivations.
