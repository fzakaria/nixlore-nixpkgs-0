From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] buildPythonPackage: convert disabled to unsupportedPython in origArgs
Date: Mon, 05 Oct 2026 20:51:09 +0000
Message-ID: <570621.patch.2ed0f15856f5@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621/commits/2ed0f15856f5a3c256c87ef38f84b16f82053859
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
Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 .../python/python-packages-base.nix           | 41 +++++++++++-
 pkgs/test/overriding.nix                      | 65 +++++++++++++++++++
 2 files changed, 105 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 92dd6ceb9157..9334c81316bd 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -27,8 +27,20 @@ let
   makeOverridablePythonPackage =
     f:
     lib.mirrorFunctionArgs f (
-      origArgs:
+      origArgs':
       let
+        # Transparently transition `disabled` -> `meta.problems.unsupportedPython`
+        origArgs =
+          if isFunction origArgs' then
+            finalAttrs:
+            let
+              fixedOrigArgs' = origArgs' finalAttrs;
+            in
+            if fixedOrigArgs' ? disabled then handleDisabledArg fixedOrigArgs' else fixedOrigArgs'
+          else if origArgs' ? disabled then
+            handleDisabledArg origArgs'
+          else
+            origArgs';
         result = f origArgs;
         overrideWith =
           newArgs:
@@ -63,6 +75,33 @@ let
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
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index 2c3153503121..d055426ff37f 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -476,6 +476,20 @@ let
         }
       ) { };
 
+      package-stub-disabled-finalAttrs = pkgs.python3Packages.callPackage (
+        {
+          buildPythonPackage,
+          emptyDirectory,
+        }:
+        buildPythonPackage (finalAttrs: {
+          pname = "python-package-stub";
+          version = "0.1.0";
+          pyproject = true;
+          src = emptyDirectory;
+          disabled = true;
+        })
+      ) { };
+
       package-stub-unsupportedPython = pkgs.python3Packages.callPackage (
         {
           buildPythonPackage,
@@ -490,6 +504,20 @@ let
         }
       ) { };
 
+      package-stub-unsupportedPython-finalAttrs = pkgs.python3Packages.callPackage (
+        {
+          buildPythonPackage,
+          emptyDirectory,
+        }:
+        buildPythonPackage (finalAttrs: {
+          pname = "python-package-stub";
+          version = "0.1.0";
+          pyproject = true;
+          src = emptyDirectory;
+          meta.problems.unsupportedPython = { };
+        })
+      ) { };
+
       applyOverridePythonAttrs =
         p:
         p.overridePythonAttrs (previousAttrs: {
@@ -580,6 +608,43 @@ let
         };
       };
 
+      # Even if buildPythonPackage takes `{ disabled = true }` instead of `{ meta.problems.unsupportedPython = { }; }`
+      # <pkg>.overridePythonAttrs should still be able to remove attribute `unsupportedPython` from `meta.problems`
+      # and remediate the problem.
+      overridePythonAttrs-unsupportedPython-remediation =
+        let
+          packageStubs = {
+            unsupportedPython = package-stub-unsupportedPython;
+            disabled = package-stub-disabled;
+          };
+          newArgsCandidates = rec {
+            plainFunction =
+              previousArgs:
+              previousArgs
+              // {
+                meta = previousArgs.meta or { } // {
+                  problems = removeAttrs previousArgs.problems or { } [ "unsupportedPython" ];
+                };
+              };
+            extension = finalAttrs: plainFunction;
+          };
+        in
+        {
+          expr = lib.concatMapAttrs (
+            packageStubName: package-stub:
+            lib.mapAttrs' (newArgsName: newArgs: {
+              name = "${packageStubName}-${newArgsName}";
+              value = (package-stub.overridePythonAttrs newArgs) ? meta.problems.unsupportedPython;
+            }) newArgsCandidates
+          ) packageStubs;
+          expected = {
+            unsupportedPython-plainFunction = false;
+            unsupportedPython-extension = false;
+            disabled-plainFunction = false;
+            disabled-extension = false;
+          };
+        };
+
       overridePythonAttrs-deprecated-arg-stdenv = {
         expr =
           (package-stub-gcc.overridePythonAttrs {
