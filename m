From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildPythonPackage: implement disabled with meta.problems.unsupportedPython
Date: Sat, 11 Jul 2026 11:36:53 +0000
Message-ID: <540720.patch.c502237b421d@nixpkgs.nixlore.dev>
In-Reply-To: <540720@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720/commits/c502237b421d34f2c41d311b4167a948bf26598f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implement the `disabled` argument behaviour with
meta.problems.unsupportedPython
instead of the ugly and buggy `lib.extendDerivation`.

For compatibility purposes,
keep the `passthru.disabled` attribute's overridable with overrideAttrs
while giving higher precedence to direct specification/overriding of
`meta.problems.unsupportedPython`,
making this commit safe to backport.
---
 doc/languages-frameworks/python.section.md    | 37 +++++++++++++++++-
 .../python/mk-python-derivation.nix           | 38 ++++++++++---------
 2 files changed, 55 insertions(+), 20 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 0a69d93bb745..e078e8dce9e8 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -163,8 +163,41 @@ following are specific to `buildPythonPackage`:
 
 * `catchConflicts ? true`: If `true`, abort package build if a package name
   appears more than once in dependency tree. Default is `true`.
-* `disabled ? false`: If `true`, package is not built for the particular Python
-  interpreter version.
+* `disabled ? false`:
+  If set to `true` for a particular Python interpreter version or implementation, the package is marked with `meta.problems.unsupportedPython`, and will throw an error message complaining the Python interpreter being unsupported during package instantiation.
+
+  ```nix
+  {
+    lib,
+    pythonAtLeast,
+    buildPythonPackage,
+    fetchFromGitHub,
+    setuptools,
+  }:
+  buildPythonPackage (finalAttrs: {
+    pname = "coconut";
+    version = "3.1.2";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "evhub";
+      repo = "coconut";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-Vd6ZY3PlbPOy63/0/0YJ1U2PpsVdctOoInyKftj//cM=";
+    };
+
+    disabled = pythonAtLeast "3.13";
+
+    build-system = [
+      setuptools
+    ];
+
+    meta = {
+      homepage = "http://coconut-lang.org/";
+    };
+  })
+  ```
+
 * `dontWrapPythonPrograms ? false`: Skip wrapping of Python programs.
 * `permitUserSite ? false`: Skip setting the `PYTHONNOUSERSITE` environment
   variable in wrapped programs.
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index bc44a7de7178..a697c82d71a0 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -411,12 +411,14 @@ lib.extendMkDerivation {
 
       passthru = {
         inherit
-          disabled
           pyproject
           build-system
           dependencies
           optional-dependencies
           ;
+
+        disabled = meta ? problems.unsupportedPython || disabled;
+
         updateScript = nix-update-script { };
         # __stdenvPythonCompat[Pos] attributes are here for overrideStdenvCompat in `python-packages-base.nix` to work.
         # They are internal and subject to changes.
@@ -432,7 +434,22 @@ lib.extendMkDerivation {
         platforms = python.meta.platforms;
         isBuildPythonPackage = python.meta.platforms;
       }
-      // meta;
+      // meta
+      // {
+        problems =
+          let
+            disabled' = meta ? problems.unsupportedPython || finalAttrs.disabled;
+          in
+          meta.problems or { }
+          // {
+            ${if disabled' then "unsupportedPython" else null} = meta.problems.unsupportedPython or { } // {
+              kind = "broken";
+              message =
+                meta.problems.unsupportedPython.message
+                  or "${removePrefix namePrefix finalAttrs.name} not supported for interpreter ${python.executable}";
+            };
+          };
+      };
     }
     // optionalAttrs (attrs ? checkPhase) {
       # If given use the specified checkPhase, otherwise use the setup hook.
@@ -468,20 +485,5 @@ lib.extendMkDerivation {
 
   # This derivation transformation function must be independent to `attrs`
   # for fixed-point arguments support in the future.
-  transformDrv =
-    let
-      # Workaround to make the `lib.extendDerivation`-based disabled functionality
-      # respect `<pkg>.overrideAttrs`
-      # It doesn't cover `<pkg>.<output>.overrideAttrs`.
-      disablePythonPackage =
-        drv:
-        extendDerivation (
-          drv.disabled
-          -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
-        ) { } drv
-        // {
-          overrideAttrs = fdrv: disablePythonPackage (drv.overrideAttrs fdrv);
-        };
-    in
-    drv: disablePythonPackage (toPythonModule drv);
+  transformDrv = toPythonModule;
 }
