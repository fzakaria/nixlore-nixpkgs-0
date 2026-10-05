From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] buildPythonPackage: throw against overriding disabled via overridePythonAttrs
Date: Mon, 05 Oct 2026 20:51:10 +0000
Message-ID: <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621/commits/85831189d6c6e51b36393f9b223e20dbe3ec3d89
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add
meta.problems.buildPythonPackage-internal-disabled-overridePythonAttrs
when <pkg>.overridePythonAttrs taking deprecated argument disabled.

buildPythonPackage and buildPythonApplication
still takes argument disabled,
transformed with makeOverridablePythonPackages.

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 doc/release-notes/rl-2611.section.md          |  3 +-
 .../python/mk-python-derivation.nix           | 58 +++++++++++-----
 .../python/python-packages-base.nix           | 22 +++++-
 pkgs/test/overriding.nix                      | 69 +++++++++++++++++++
 4 files changed, 129 insertions(+), 23 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1645b739c913..ca0c6f535bcf 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -277,7 +277,8 @@
 
 - `buildPythonPackage` and `buildPythonApplication` now uses `meta.problems.unsupportedPython` to mark Python packages with unsupported Python interpreters.
   - The `disabled` argument automatically converts to `meta.problems.unsupportedPython` with the default message.
-  - Overriding the `passthru.disabled` attribute no longer affects such marks.
+  - Overriding the `disabled` argument or the `passthru.disabled` attribute is deprecated.
+    Add/remove `meta.problems.unsupportedPython` instead.
   - `<pkg> ? meta.problems.unsupportedPython` is now the canonical way to identify if the package uses an incompatible Python interpreter.
     The `passthru.disabled` attribute is deprecated and will be removed in future releases.
 
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 233a12912333..4133a0f994db 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -436,38 +436,58 @@ lib.extendMkDerivation {
       }
       // meta
       // {
-        problems =
-          let
-            disabled' = if meta ? problems then meta.problems ? unsupportedPython else disabled;
-          in
-          meta.problems or { }
-          // {
-            ## Public meta.problems interface for all Python packages
-
-            # Unsupported Python interpreter
-            ${if disabled' then "unsupportedPython" else null} = meta.problems.unsupportedPython or { } // {
+        problems = meta.problems or { } // {
+          ## Public meta.problems interface for all Python packages
+
+          # Unsupported Python interpreter
+          ${if meta ? problems.unsupportedPython then "unsupportedPython" else null} =
+            meta.problems.unsupportedPython or { }
+            // {
               kind = "broken";
               message =
                 meta.problems.unsupportedPython.message
                   or "${removePrefix namePrefix finalAttrs.name} not supported for interpreter ${python.executable}";
             };
 
-            ## Implementation details, subject to changes (`buildPythonPackage-internal-*`)
-
-            # Deprecated argument stdenv (internal)
-            ${if attrs ? stdenv then "buildPythonPackage-internal-stdenv" else null} = {
+          ## Implementation details, subject to changes (`buildPythonPackage-internal-*`)
+
+          # Deprecated <pkg>.overridePythonPackage argument disabled (internal)
+          # makeOverridablePythonPackage will specify this problem as { } when <pkg>.overridePythonAttrs overrides argument disabled;
+          # fill its content here.
+          ${
+            if meta ? problems.buildPythonPackage-internal-disabled-overridePythonAttrs then
+              "buildPythonPackage-internal-disabled-overridePythonAttrs"
+            else
+              null
+          } =
+            {
               kind = "broken";
               message =
                 let
-                  pos = unsafeGetAttrPos "stdenv" attrs;
-                  posString = lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
+                  pos = unsafeGetAttrPos "disabled" attrs;
+                  posString = lib.optionalString (pos != null) "At ${pos.file}:${toString pos.line}\n";
                 in
                 ''
-                  `buildPythonPackage`/`buildPythonApplication`: Deprecated argument `stdenv` found${posString}
-                    Override `stdenv` with `buildPythonPackage.override` or `buildPythonApplication.override` instead.
-                '';
+                  buildPythonPackage: ${finalAttrs.name}: Overriding argument `disabled` with `<pkg>.overridePythonAttrs` is deprecated.
+                    Add/remove `meta.problems.unsupportedPython` instead.
+                ''
+                + posString;
             };
+
+          # Deprecated argument stdenv (internal)
+          ${if attrs ? stdenv then "buildPythonPackage-internal-stdenv" else null} = {
+            kind = "broken";
+            message =
+              let
+                pos = unsafeGetAttrPos "stdenv" attrs;
+                posString = lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
+              in
+              ''
+                `buildPythonPackage`/`buildPythonApplication`: Deprecated argument `stdenv` found${posString}
+                  Override `stdenv` with `buildPythonPackage.override` or `buildPythonApplication.override` instead.
+              '';
           };
+        };
       };
     }
     // optionalAttrs (attrs ? checkPhase) {
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 9334c81316bd..a0abba268f88 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -8,6 +8,7 @@
 let
   inherit (lib)
     isFunction
+    recursiveUpdate
     toExtension
     ;
 in
@@ -25,6 +26,13 @@ let
   # Overridings specified through `overridePythonAttrs` will always be applied
   # before those specified by `overrideAttrs`, even if invoked after them.
   makeOverridablePythonPackage =
+    let
+      boilerplateProblems = {
+        # Handle `<pkg>.overridePythonAttrs` taking argument `disabled`
+        meta.problems.buildPythonPackage-internal-disabled-overridePythonAttrs = { };
+      };
+      boilerplateDisabledAttrNames = [ "disabled" ];
+    in
     f:
     lib.mirrorFunctionArgs f (
       origArgs':
@@ -45,15 +53,23 @@ let
         overrideWith =
           newArgs:
           # Only build a fixed-point when origArgs or newArgs are functions
+          # or when we need to handle the `disabled` argument taken by `<pkg>.overridePyhtonAttrs`
           # to reduce allocation/GC.
-          if isFunction origArgs || isFunction newArgs then
-            # In-lined `lib.extends`.
+          if isFunction origArgs || isFunction newArgs || newArgs ? disabled then
+            # In-lined `lib.extends` with custom filter logic.
             finalAttrs:
             let
               previousArgs = if isFunction origArgs then origArgs finalAttrs else origArgs;
               updatingArgs = if isFunction newArgs then toExtension newArgs finalAttrs previousArgs else newArgs;
             in
-            previousArgs // updatingArgs
+            if updatingArgs ? disabled then
+              # Remove disabled from newArgs
+              # and add `meta.problems.buildPythonPackage-internal-disabled-overridePythonAttrs`.
+              recursiveUpdate (
+                previousArgs // removeAttrs updatingArgs boilerplateDisabledAttrNames
+              ) boilerplateProblems
+            else
+              previousArgs // updatingArgs
           else
             origArgs // newArgs;
       in
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index d055426ff37f..b41d4434de92 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -645,6 +645,75 @@ let
           };
         };
 
+      overridePythonAttrs-deprecated-disabled =
+        let
+          packageStubs = {
+            unsupportedPython = package-stub-unsupportedPython;
+            disabled = package-stub-disabled;
+          };
+          newArgsCandidatesDisabled = rec {
+            plainAttrsDisabled = {
+              disabled = false;
+            };
+            plainFunctionDisabled = previousArgs: plainAttrsDisabled;
+            extensionDisabled = finalAttrs: plainFunctionDisabled;
+          };
+          newArgsCandidatesId = {
+            plainAttrsId = { };
+            plainFunctionDisabled = previousArgs: { };
+            extensionDisabled = finalAttrs: previousArgs: { };
+          };
+          applyOverridingWith =
+            newArgsCandidates: packageStubs:
+            lib.concatMapAttrs (
+              packageStubName: package-stub:
+              lib.mapAttrs' (newArgsName: newArgs: {
+                name = "${packageStubName}-${newArgsName}";
+                value = package-stub.overridePythonAttrs newArgs;
+              }) newArgsCandidates
+            ) packageStubs;
+        in
+        {
+          expr =
+            lib.mapAttrs
+              # Whether the problem buildPythonPackage-internal-disabled-overridePythonAttrs is present
+              (_: package: package ? meta.problems.buildPythonPackage-internal-disabled-overridePythonAttrs)
+              (
+                # .overridePythonAttrs { disabled = false; }
+                applyOverridingWith newArgsCandidatesDisabled packageStubs
+                # Nested overriding.
+                // applyOverridingWith newArgsCandidatesDisabled (
+                  applyOverridingWith newArgsCandidatesId packageStubs
+                )
+                // applyOverridingWith newArgsCandidatesId (
+                  applyOverridingWith newArgsCandidatesDisabled packageStubs
+                )
+                // applyOverridingWith newArgsCandidatesDisabled (
+                  applyOverridingWith newArgsCandidatesDisabled packageStubs
+                )
+              );
+          expected = lib.genAttrs (lib.crossLists (p: s: p + "-" + s) [
+            # { "${packageStudName}-${newArgsCandidateName}" = true; }
+            (lib.attrNames packageStubs)
+            # { "${packageStudName}-${newArgsCandidateName1}-${newArgsCandidateName2}" = true; }
+            (
+              (lib.attrNames newArgsCandidatesDisabled)
+              ++ (lib.crossLists (p: s: p + "-" + s) [
+                (lib.attrNames newArgsCandidatesDisabled)
+                (lib.attrNames newArgsCandidatesId)
+              ])
+              ++ (lib.crossLists (p: s: p + "-" + s) [
+                (lib.attrNames newArgsCandidatesId)
+                (lib.attrNames newArgsCandidatesDisabled)
+              ])
+              ++ (lib.crossLists (p: s: p + "-" + s) [
+                (lib.attrNames newArgsCandidatesDisabled)
+                (lib.attrNames newArgsCandidatesDisabled)
+              ])
+            )
+          ]) (_: true);
+        };
+
       overridePythonAttrs-deprecated-arg-stdenv = {
         expr =
           (package-stub-gcc.overridePythonAttrs {
