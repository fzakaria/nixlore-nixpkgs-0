From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] buildPythonPackage: convert disabled to unsupportedPython in origArgs
Date: Tue, 06 Oct 2026 08:16:31 +0000
Message-ID: <570803.patch.d83cbc482006@nixpkgs.nixlore.dev>
In-Reply-To: <570803@nixpkgs.nixlore.dev>
References: <570803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570803/commits/d83cbc48200648dc2e4adb3591c675cd8555fdd1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transparently convert the { disabled = true; } to
meta.problems.unsupportedPython
and remove the `disabled` argument,
such that <pkg>.overridePythonAttrs can always
mitigate unsupportedPython by removing it from meta.problems

Co-authored-by: Eman Resu <ellakalle6@gmail.com>
---
 .../python/python-packages-base.nix           | 58 ++++++++++++++++---
 1 file changed, 51 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 97c72486de28..acbe8db689f9 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -5,6 +5,12 @@
   python,
 }:
 
+let
+  inherit (lib)
+    isFunction
+    ;
+in
+
 self:
 
 let
@@ -18,10 +24,21 @@ let
   # Overridings specified through `overridePythonAttrs` will always be applied
   # before those specified by `overrideAttrs`, even if invoked after them.
   makeOverridablePythonPackage =
-    f:
+    isInitialCall: f:
     lib.mirrorFunctionArgs f (
-      origArgs:
+      origArgs':
       let
+        origArgs =
+          if isFunction origArgs' then
+            finalAttrs:
+            let
+              previousArgs = origArgs' finalAttrs;
+            in
+            if previousArgs ? disabled then handleDisabledArg previousArgs else previousArgs
+          else if isInitialCall && origArgs' ? disabled then
+            handleDisabledArg origArgs'
+          else
+            origArgs';
         result = f origArgs;
         overrideWith =
           if lib.isFunction origArgs then
@@ -41,9 +58,9 @@ let
       if lib.isAttrs result then
         result
         // {
-          overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
+          overridePythonAttrs = newArgs: makeOverridablePythonPackage false f (overrideWith newArgs);
           overrideAttrs =
-            newArgs: makeOverridablePythonPackage (args: (f args).overrideAttrs newArgs) origArgs;
+            newArgs: makeOverridablePythonPackage isInitialCall (args: (f args).overrideAttrs newArgs) origArgs;
         }
       else
         result
@@ -52,10 +69,37 @@ let
       # Support overriding `f` itself, e.g. `buildPythonPackage.override { }`.
       # Ensure `makeOverridablePythonPackage` is applied to the result.
       override = lib.mirrorFunctionArgs f.override (
-        newArgs: makeOverridablePythonPackage (f.override newArgs)
+        newArgs: makeOverridablePythonPackage isInitialCall (f.override newArgs)
       );
     };
 
+  # When buildPython* is called,
+  # convert { disabled = true; } to meta.problems.unsupportedPython
+  # and remove the disabled argument.
+  # This ensure that <pkg>.overridePythonAttrs can remediate `{ disabled = true; }`
+  # by removing `unsupportedPython` from `meta.problems`.
+  handleDisabledArg =
+    let
+      boilerplateProblems = {
+        unsupportedPython = { };
+      };
+      ignoredNames = [ "disabled" ];
+    in
+    args:
+    if args.disabled == args ? meta.problems.unsupportedPython then
+      removeAttrs args ignoredNames
+    else if args.disabled then
+      removeAttrs args ignoredNames
+      // {
+        meta = args.meta or { } // {
+          problems = args.meta.problems or { } // boilerplateProblems;
+        };
+      }
+    else
+      throw "${
+        args.name or args.pname or "buildPythonPackage"
+      }: { disabled = false; } conflicts with the presence of meta.problems.unsupportedPython";
+
   mkPythonDerivation =
     if python.isPy3k then
       ./mk-python-derivation.nix
@@ -63,7 +107,7 @@ let
       # Python 2 build infrastructure lives with its only consumers (resholve, pypy27).
       ../../misc/resholve/python2/mk-python-derivation.nix;
 
-  buildPythonPackage = makeOverridablePythonPackage (
+  buildPythonPackage = makeOverridablePythonPackage true (
     callPackage mkPythonDerivation {
       inherit namePrefix; # We want Python libraries to be named like e.g. "python3.6-${name}"
       inherit toPythonModule; # Libraries provide modules
@@ -71,7 +115,7 @@ let
     }
   );
 
-  buildPythonApplication = makeOverridablePythonPackage (
+  buildPythonApplication = makeOverridablePythonPackage true (
     callPackage mkPythonDerivation {
       namePrefix = ""; # Python applications should not have any prefix
       toPythonModule = x: x; # Application does not provide modules.
