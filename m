From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] build-support/trivial-builders: remove assertMsg usage
Date: Tue, 26 May 2026 18:28:47 +0000
Message-ID: <524535.patch.9442881b7bf9@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/9442881b7bf9dd1b8212118d4936c1b867eb12ef
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 42 ++++++++++---------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 2174846b986c..6c65cc1c1c57 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -131,12 +131,14 @@ rec {
           preferLocalBuild
           ;
         destination =
-          assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''
-            destination must be an absolute path, relative to the derivation's out path,
-            got '${destination}' instead.
+          assert
+            (destination != "" -> (lib.hasPrefix "/" destination && destination != "/"))
+            || throw ''
+              destination must be an absolute path, relative to the derivation's out path,
+              got '${destination}' instead.
 
-            Ensure that the path starts with a / and specifies at least the filename.
-          '';
+              Ensure that the path starts with a / and specifies at least the filename.
+            '';
           destination;
         passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
 
@@ -184,8 +186,9 @@ rec {
   writeText =
     name: text:
     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
-    assert lib.assertMsg (lib.strings.isConvertibleWithToString text)
-      "pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.";
+    assert
+      lib.strings.isConvertibleWithToString text
+      || throw "pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.";
     lib.warnIf (!lib.isString text)
       "pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead, which is deprecated. Use `toString` to convert the value to a string first."
       writeTextFile
@@ -534,9 +537,9 @@ rec {
       finalAttrs:
       args@{
         name ?
-          assert lib.assertMsg (
-            finalAttrs ? pname && finalAttrs ? version
-          ) "symlinkJoin requires either a `name` OR `pname` and `version`";
+          assert
+            (finalAttrs ? pname && finalAttrs ? version)
+            || throw "symlinkJoin requires either a `name` OR `pname` and `version`";
           "${finalAttrs.pname}-${finalAttrs.version}",
         paths,
         stripPrefix ? "",
@@ -546,11 +549,13 @@ rec {
         failOnMissing ? stripPrefix == "",
         ...
       }:
-      assert lib.assertMsg (stripPrefix != "" -> (hasPrefix "/" stripPrefix && stripPrefix != "/")) ''
-        stripPrefix must be either an empty string (disable stripping behavior), or relative path prefixed with /.
+      assert
+        (stripPrefix != "" -> (hasPrefix "/" stripPrefix && stripPrefix != "/"))
+        || throw ''
+          stripPrefix must be either an empty string (disable stripping behavior), or relative path prefixed with /.
 
-        Ensure that the path starts with / and specifies path to the subdirectory.
-      '';
+          Ensure that the path starts with / and specifies path to the subdirectory.
+        '';
       let
         mapPaths =
           f:
@@ -1007,12 +1012,9 @@ rec {
         src,
         ...
       }@args:
-      assert lib.assertMsg (
-        !args ? meta
-      ) "applyPatches will not merge 'meta', change it in 'src' instead";
-      assert lib.assertMsg (
-        !args ? passthru
-      ) "applyPatches will not merge 'passthru', change it in 'src' instead";
+      assert !args ? meta || throw "applyPatches will not merge 'meta', change it in 'src' instead";
+      assert
+        !args ? passthru || throw "applyPatches will not merge 'passthru', change it in 'src' instead";
       let
         keepAttrs = names: lib.filterAttrs (name: val: lib.elem name names);
         # enables tools like nix-update to determine what src attributes to replace
