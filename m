From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] buildPythonPackage: throw against overriding disabled via overridePythonAttrs
Date: Tue, 06 Oct 2026 08:16:32 +0000
Message-ID: <570803.patch.186e12cca4f2@nixpkgs.nixlore.dev>
In-Reply-To: <570803@nixpkgs.nixlore.dev>
References: <570803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570803/commits/186e12cca4f2349e520f7e11ff68e6940a1bf926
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
---
 doc/release-notes/rl-2611.section.md          |  3 +-
 .../python/mk-python-derivation.nix           | 63 ++++++++++++-------
 2 files changed, 41 insertions(+), 25 deletions(-)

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
index 233a12912333..4ab06c108481 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -436,38 +436,53 @@ lib.extendMkDerivation {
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
+          ## Implementation details, subject to changes (`buildPythonPackage-internal-*`)
+
+          # Deprecated <pkg>.overridePythonPackage argument disabled (internal)
+          # attrs.disabled must come from overridePythonPackage,
+          # since the one from buildPythonPackage has been converted and removed
+          # in python-packages-base.nix
+          ${if attrs ? disabled then "buildPythonPackage-internal-disabled-overridePythonAttrs" else null} = {
+            kind = "broken";
+            message =
+              let
+                pos = unsafeGetAttrPos "disabled" attrs;
+                posString = lib.optionalString (pos != null) "At ${pos.file}:${toString pos.line}\n";
+              in
+              ''
+                buildPythonPackage: ${finalAttrs.name}: Overriding argument `disabled` with `<pkg>.overridePythonAttrs` is deprecated.
+                  Add/remove `meta.problems.unsupportedPython` instead.
+              ''
+              + posString;
+          };
 
-            # Deprecated argument stdenv (internal)
-            ${if attrs ? stdenv then "buildPythonPackage-internal-stdenv" else null} = {
-              kind = "broken";
-              message =
-                let
-                  pos = unsafeGetAttrPos "stdenv" attrs;
-                  posString = lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
-                in
-                ''
-                  `buildPythonPackage`/`buildPythonApplication`: Deprecated argument `stdenv` found${posString}
-                    Override `stdenv` with `buildPythonPackage.override` or `buildPythonApplication.override` instead.
-                '';
-            };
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
