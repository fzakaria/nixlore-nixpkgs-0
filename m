From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runCommand: add finalAttrs
Date: Tue, 11 Aug 2026 23:14:07 +0000
Message-ID: <551663.patch.22c26aa437ac@nixpkgs.nixlore.dev>
In-Reply-To: <551663@nixpkgs.nixlore.dev>
References: <551663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551663/commits/22c26aa437ac4a0370d7d269cfe9baef273c3d4a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-build-helpers.chapter.md          | 46 ++++++++++++++++---
 doc/redirects.json                            |  6 +++
 .../trivial-builders/default.nix              | 21 +++++----
 .../trivial-builders/test/default.nix         |  1 +
 .../trivial-builders/test/runCommand.nix      | 25 ++++++++++
 5 files changed, 83 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/build-support/trivial-builders/test/runCommand.nix

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index d4c1ca026342..590cd691c019 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -3,6 +3,35 @@
 Nixpkgs provides a variety of wrapper functions that help build commonly useful derivations.
 Like [`stdenv.mkDerivation`](#sec-using-stdenv), each of these build helpers creates a derivation, but the arguments passed are different (usually simpler) from those required by `stdenv.mkDerivation`.
 
+## Arguments with finalAttrs {#trivial-builder-finalAttrs}
+
+In parameters that reference this section, you may either pass the value itself,
+or a function that produces it.
+When it's a function the argument value is [`finalAttrs`] from [`mkDerivation`].
+
+Typically both the *attributes* and *script* arguments support this, simultaneously if needed.
+
+::: {.example #ex-trivial-builder-finalAttrs}
+# Using `finalAttrs` in a build helper
+
+```nix
+runCommand "hi" (finalAttrs: { passthru.exe = "${finalAttrs.finalPackage}/bin/hi"; }) ''
+  mkdir -p $out/bin
+  substitute ${./hi.foo} $out/bin/hi --replace-fail "@foo@" ${lib.getExe foo}
+''
+```
+
+This creates a package with an executable script that's in the standard `bin/` directory,
+but also convenient to interpolate without reliance on `$PATH`, e.g assuming the result of the above is in binding `hi`:
+```nix
+''
+  echo START_GREETING
+  ${hi.exe} --rude
+  echo END_GREETING
+''
+```
+
+:::
 
 ## `runCommandWith` {#trivial-builder-runCommandWith}
 
@@ -23,8 +52,10 @@ runCommandWith :: {
   name :: name;
   stdenv? :: Derivation;
   runLocal? :: Bool;
-  derivationArgs? :: { ... };
-} -> String -> Derivation
+  derivationArgs? :: { ... } | finalAttrs@{ finalPackage :: Derivation, ... } -> { ... };
+}
+  -> (String | finalAttrs@{ finalPackage :: Derivation, ... } -> String)
+  -> Derivation
 ```
 
 ### Inputs {#trivial-builder-runCommandWith-Inputs}
@@ -47,10 +78,10 @@ runCommandWith :: {
 `stdenv` (Derivation)
 :   The [standard environment](#chap-stdenv) to use, defaulting to `pkgs.stdenv`.
 
-`derivationArgs` (Attribute set)
+`derivationArgs` (Attribute set *or* [function from `finalAttrs`](#trivial-builder-finalAttrs))
 :   Additional arguments for [`mkDerivation`](#sec-using-stdenv).
 
-`buildCommand` (String)
+`buildCommand` (String *or* [function from `finalAttrs`](#trivial-builder-finalAttrs))
 :   Shell commands to run in the derivation builder.
 
     ::: {.note}
@@ -109,10 +140,10 @@ While the type signature(s) differ from [`runCommandWith`], individual arguments
 `name` (String)
 :   The derivation's name
 
-`derivationArgs` (Attribute set)
+`derivationArgs` (Attribute set *or* [function from `finalAttrs`](#trivial-builder-finalAttrs))
 :   Additional parameters passed to [`mkDerivation`]
 
-`buildCommand` (String)
+`buildCommand` (String *or* [function from `finalAttrs`](#trivial-builder-finalAttrs))
 :   The command(s) run to build the derivation.
 
 
@@ -902,3 +933,6 @@ produces an output path `/nix/store/<hash>-runtime-references` containing
 
 but none of `hello`'s dependencies because those are not referenced directly
 by `hi`'s output.
+
+[`finalAttrs`]: #mkderivation-recursive-attributes
+[`mkDerivation`]: #sec-using-stdenv
diff --git a/doc/redirects.json b/doc/redirects.json
index a36ac7fdf522..78626a6a375e 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -140,6 +140,9 @@
   "ex-testEqualArrayOrMap-test-function-add-cowbell": [
     "index.html#ex-testEqualArrayOrMap-test-function-add-cowbell"
   ],
+  "ex-trivial-builder-finalAttrs": [
+    "index.html#ex-trivial-builder-finalAttrs"
+  ],
   "ex-writeShellApplication": [
     "index.html#ex-writeShellApplication"
   ],
@@ -999,6 +1002,9 @@
   "treefmt": [
     "index.html#treefmt"
   ],
+  "trivial-builder-finalAttrs": [
+    "index.html#trivial-builder-finalAttrs"
+  ],
   "typst": [
     "index.html#typst",
     "doc/languages-frameworks/typst.section.md#typst"
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 276fb71800d2..220da7f929f9 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -71,7 +71,6 @@ rec {
       stdenv ? defaultStdenv,
       # whether to build this derivation locally instead of substituting
       runLocal ? false,
-      # extra arguments to pass to stdenv.mkDerivation
       derivationArgs ? { },
       # name of the resulting derivation
       name,
@@ -79,22 +78,24 @@ rec {
     }:
     buildCommand:
     stdenv.mkDerivation (
+      finalAttrs:
+      let
+        userAttrs = lib.toFunction derivationArgs finalAttrs;
+      in
       {
         enableParallelBuilding = true;
-        inherit buildCommand name;
-        passAsFile = defaultPassAsFile ++ (derivationArgs.passAsFile or [ ]);
-        ${if !derivationArgs ? meta then "pos" else null} =
+        inherit name;
+        buildCommand = lib.toFunction buildCommand finalAttrs;
+        passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);
+        ${if !userAttrs ? meta then "pos" else null} =
           let
-            args = builtins.attrNames derivationArgs;
+            args = builtins.attrNames userAttrs;
           in
-          if builtins.length args > 0 then
-            builtins.unsafeGetAttrPos (builtins.head args) derivationArgs
-          else
-            null;
+          if builtins.length args > 0 then builtins.unsafeGetAttrPos (builtins.head args) userAttrs else null;
         ${if runLocal then "preferLocalBuild" else null} = true;
         ${if runLocal then "allowSubstitutes" else null} = false;
       }
-      // removeAttrs derivationArgs removedNames
+      // removeAttrs userAttrs removedNames
     );
 
   # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
index e83a41a1cc7b..69f5a1ebcf3a 100644
--- a/pkgs/build-support/trivial-builders/test/default.nix
+++ b/pkgs/build-support/trivial-builders/test/default.nix
@@ -26,6 +26,7 @@ recurseIntoAttrs {
   overriding = callPackage ../test-overriding.nix { };
   inherit references;
   requireFile = callPackage ./requireFile.nix { };
+  runCommand = callPackage ./runCommand.nix { };
   writeCBin = callPackage ./writeCBin.nix { };
   writeClosure-union = callPackage ./writeClosure-union.nix {
     inherit (references) samples;
diff --git a/pkgs/build-support/trivial-builders/test/runCommand.nix b/pkgs/build-support/trivial-builders/test/runCommand.nix
new file mode 100644
index 000000000000..3cf9c39691f6
--- /dev/null
+++ b/pkgs/build-support/trivial-builders/test/runCommand.nix
@@ -0,0 +1,25 @@
+{ lib, runCommand, ... }:
+
+lib.recurseIntoAttrs {
+
+  runCommandBasic = runCommand "hi" { greeting = "hello"; } ''
+    [[ $greeting == hello ]] || { echo wtf; exit 1; }
+    touch $out
+  '';
+
+  runCommandFinalAttrs =
+    runCommand "hi-finalAttrs"
+      (finalAttrs: {
+        message = finalAttrs.greeting;
+        greeting = "hello";
+      })
+      (
+        finalAttrs:
+        assert finalAttrs.message == "hello";
+        ''
+          [[ $message == hello ]] || { echo wtf; exit 1; }
+          touch $out
+        ''
+      );
+
+}
