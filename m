From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildPythonPackage: remove stdenv compatibility layer; guard w/ meta.problems
Date: Tue, 06 Oct 2026 13:05:49 +0000
Message-ID: <570872.patch.888ebaf05705@nixpkgs.nixlore.dev>
In-Reply-To: <570872@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872/commits/888ebaf05705966c5fd09be1f4226d2270b28b99
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove overrideStdenvCompat from python-packages-base.nix

Add meta.problems.buildPythonPackage-internal-stdenv
when getting the stdenv argument
to make it an package evaluation error.

Add a test case in tests.overriding
(overridePythonAttrs-deprecated-arg-stdenv)
asserting that the problem appears when overriding with
<pkg>overridePythonAttrs with the deprecated stdenv argument.
---
 doc/release-notes/rl-2611.section.md          |  3 +
 .../python/mk-python-derivation.nix           | 23 ++++--
 .../python/python-packages-base.nix           | 75 ++++---------------
 pkgs/test/overriding.nix                      | 10 +++
 4 files changed, 42 insertions(+), 69 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index cf0640dcb311..a65d4429bd38 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -261,6 +261,9 @@
   - `<pkg> ? meta.problems.unsupportedPython` is now the canonical way to identify if the package uses an incompatible Python interpreter.
     The `passthru.disabled` attribute is deprecated and will be removed in future releases.
 
+- `buildPythonPackage` and `buildPythonApplication` no longer provides compatibility support to the deprecated `stdenv` argument.
+  Passing such argument now results in an evaluation error.
+
 - `vimacs` has been removed, as it has not been maintained in 10 years and was built for an old version of vim (6.0).
 
 - The deprecated `appimageTools.extractType1`, `appimageTools.extractType2`, and `appimageTools.wrapType1` aliases now emit warnings. Use `appimageTools.extract` and `appimageTools.wrapType2` instead.
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 9735d0884fb9..ba2f56b7c7b8 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -118,7 +118,6 @@ lib.extendMkDerivation {
     "doInstallCheck"
     "pyproject"
     "format"
-    "stdenv"
     "dependencies"
     "optional-dependencies"
     "build-system"
@@ -427,12 +426,6 @@ lib.extendMkDerivation {
         disabled = finalAttrs ? meta.problems.unsupportedPython;
 
         updateScript = nix-update-script { };
-        # __stdenvPythonCompat[Pos] attributes are here for overrideStdenvCompat in `python-packages-base.nix` to work.
-        # They are internal and subject to changes.
-        # TODO(@ShamrockLee): Remove when overrideStdenvCompat gets removed.
-        ${if attrs ? stdenv then "__stdenvPythonCompat" else null} = attrs.stdenv;
-        ${if attrs ? stdenv then "__stdenvPythonCompatPos" else null} =
-          builtins.unsafeGetAttrPos "stdenv" attrs;
       }
       // attrs.passthru or { };
 
@@ -458,6 +451,22 @@ lib.extendMkDerivation {
                 meta.problems.unsupportedPython.message
                   or "${removePrefix namePrefix finalAttrs.name} not supported for interpreter ${python.executable}";
             };
+
+            ## Implementation details, subject to changes (`buildPythonPackage-internal-*`)
+
+            # Deprecated argument stdenv (internal)
+            ${if attrs ? stdenv then "buildPythonPackage-internal-stdenv" else null} = {
+              kind = "broken";
+              message =
+                let
+                  pos = unsafeGetAttrPos "stdenv" attrs;
+                  posString = lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
+                in
+                ''
+                  `buildPythonPackage`/`buildPythonApplication`: Deprecated argument `stdenv` found${posString}
+                    Override `stdenv` with `buildPythonPackage.override` or `buildPythonApplication.override` instead.
+                '';
+            };
           };
       };
     }
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 68b10dfc8c6a..97c72486de28 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -24,18 +24,13 @@ let
       let
         result = f origArgs;
         overrideWith =
-          # Preserve the plain arguments whenever possible,
-          # as `overrideStdenvCompat` works more reliably with `args.stdenv`
-          # than `result.__stdenvPythonCompat`.
-          # TODO(@ShamrockLee): After `overrideStdenvCompat` is fully deprecated,
-          # simplify as
-          # ```nix
-          # newArgs: lib.extends (lib.toExtension newArgs) origArgs
-          # ```
           if lib.isFunction origArgs then
             newArgs: lib.extends (lib.toExtension newArgs) origArgs
           else
             newArgs:
+            # origAttrs is a plain set here.
+            # Only build a fixed-point when newArgs is an extension
+            # to reduce allocation/GC.
             if !(lib.isFunction newArgs) then
               origArgs // newArgs
             else if !(lib.isFunction (newArgs origArgs)) then
@@ -61,46 +56,6 @@ let
       );
     };
 
-  overrideStdenvCompat =
-    f:
-    lib.fix (
-      f':
-      lib.mirrorFunctionArgs f (
-        args:
-        let
-          result = f args;
-          handleStdenvArg =
-            attrs: attrName:
-            let
-              name = attrs.pname or (lib.getName (attrs.name or "<unnamed>"));
-              pos = attrs.__stdenvPythonCompatPos or (builtins.unsafeGetAttrPos attrName attrs);
-              msg = [
-                "${name}: Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:"
-                "  buildPythonPackage.override { stdenv = customStdenv; } { }"
-              ]
-              ++ lib.optionals (pos != null) [
-                "`stdenv` argument found at ${pos.file}:${toString pos.line}"
-              ];
-            in
-            lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) (lib.concatLines msg) attrs.${attrName};
-        in
-        if lib.isFunction args && result ? __stdenvPythonCompat then
-          # Less reliable, as constructing with the wrong `stdenv` might lead to evaluation errors in the package definition.
-          f'.override { stdenv = handleStdenvArg result "__stdenvPythonCompat"; } (
-            finalAttrs: removeAttrs (args finalAttrs) [ "stdenv" ]
-          )
-        else if (!lib.isFunction args) && (args ? stdenv) then
-          # More reliable, but only works when args is not `(finalAttrs: { })`
-          f'.override { stdenv = handleStdenvArg args "stdenv"; } (removeAttrs args [ "stdenv" ])
-        else
-          result
-      )
-      // {
-        # Preserve the effect of overrideStdenvCompat when calling `buildPython*.override`.
-        override = lib.mirrorFunctionArgs f.override (newArgs: overrideStdenvCompat (f.override newArgs));
-      }
-    );
-
   mkPythonDerivation =
     if python.isPy3k then
       ./mk-python-derivation.nix
@@ -109,23 +64,19 @@ let
       ../../misc/resholve/python2/mk-python-derivation.nix;
 
   buildPythonPackage = makeOverridablePythonPackage (
-    overrideStdenvCompat (
-      callPackage mkPythonDerivation {
-        inherit namePrefix; # We want Python libraries to be named like e.g. "python3.6-${name}"
-        inherit toPythonModule; # Libraries provide modules
-        inherit (python) stdenv;
-      }
-    )
+    callPackage mkPythonDerivation {
+      inherit namePrefix; # We want Python libraries to be named like e.g. "python3.6-${name}"
+      inherit toPythonModule; # Libraries provide modules
+      inherit (python) stdenv;
+    }
   );
 
   buildPythonApplication = makeOverridablePythonPackage (
-    overrideStdenvCompat (
-      callPackage mkPythonDerivation {
-        namePrefix = ""; # Python applications should not have any prefix
-        toPythonModule = x: x; # Application does not provide modules.
-        inherit (python) stdenv;
-      }
-    )
+    callPackage mkPythonDerivation {
+      namePrefix = ""; # Python applications should not have any prefix
+      toPythonModule = x: x; # Application does not provide modules.
+      inherit (python) stdenv;
+    }
   );
 
   # Check whether a derivation provides a Python module.
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index f0244c530bf4..5d354bedc9c0 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -522,6 +522,16 @@ let
           overridePythonAttrsFlagP1 = 2;
         };
       };
+
+      overridePythonAttrs-deprecated-arg-stdenv = {
+        expr =
+          (package-stub-gcc.overridePythonAttrs {
+            stdenv = pkgs.clangStdenv;
+          })
+            ? meta.problems.buildPythonPackage-internal-stdenv;
+        expected = true;
+      };
+
       overrideAttrs-overridePythonAttrs-test-overrideAttrs = {
         expr = {
           inherit (applyOverridePythonAttrs (overrideAttrsFooBar package-stub))
