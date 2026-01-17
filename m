From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Sat, 17 Jan 2026 23:33:18 +0000
Message-ID: <480392.c3764474690@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3764474690
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't tested this for real, but it should make it use the host python in the shebang:

I doesn't even evaluate, here's why:

https://github.com/NixOS/nixpkgs/blob/f4cccc1b841eaaa9ead88388bb76ee399fa05d14/pkgs/development/interpreters/python/cpython/default.nix#L165-L167

It can simply be `{ }`, and not be equal a derivation.

But anyway in I almost managed to find a proper fix where `wrapPython` stays in `nativeBuildInputs` - `pkgsCross.aarch64-multiplatform.python-wrap-cross-test` built for me, but `pkgsCross.armv7l-hf-multiplatform.buildPackages.python3.pkgs.editables` all of a sudden had _targetPackages_ bash used in shebangs in `bin/`, so this might be close but still not good. Here's most of the diff:

```diff
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 0bba05d7330e..fd081e0637f9 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -474,7 +474,25 @@ in
   ) { };
 
   wrapPython = callPackage ../wrap-python.nix {
-    inherit (pkgs.buildPackages) makeWrapper;
+    # wrapPython goes in nativeBuildInputs, so it's spliced from buildPackages.
+    # It propagates makeWrapper, which needs to use the host platform's shell for wrapper scripts.
+    # Problem: buildPackages.makeWrapper can't automatically determine the host shell because
+    # in the buildPackages context, targetPackages is __raw (unevaluated).
+    #
+    # Solution: Create a fresh makeWrapper with explicit shell substitution.
+    # - python.pythonOnTargetForTarget gives us the host platform's Python (when cross-compiling)
+    # - .pkgs.pkgs navigates: first .pkgs → Python package set, second .pkgs → top-level nixpkgs
+    # - .runtimeShell gets the host platform's shell
+    # - Fallback to python when pythonOnTargetForTarget is {} (native builds)
+    makeWrapper = pkgs.buildPackages.makeSetupHook {
+      name = "make-shell-wrapper-hook";
+      propagatedBuildInputs = [ pkgs.buildPackages.dieHook ];
+      substitutions = {
+        shell =
+          (if python.pythonOnTargetForTarget == { } then python else python.pythonOnTargetForTarget)
+          .pkgs.pkgs.runtimeShell;
+      };
+    } ../../../../build-support/setup-hooks/make-wrapper.sh;
   };
 
   sphinxHook = callPackage (
diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index 0bc93d600ea7..9c0e2469cb0f 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -11,7 +11,9 @@ makePythonHook {
   substitutions.sitePackages = python.sitePackages;
   substitutions.executable = python.interpreter;
   substitutions.python = python.pythonOnBuildForHost;
-  substitutions.pythonHost = python;
+  # pythonOnTargetForTarget is not a derivation when not cross compiling
+  substitutions.pythonHost =
+    if python.pythonOnTargetForTarget == { } then python else python.pythonOnTargetForTarget;
   substitutions.magicalSedExpression =
     let
       # Looks weird? Of course, it's between single quoted shell strings.
```
