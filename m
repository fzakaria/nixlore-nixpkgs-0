From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python2Packages.buildPytonPackage: restructure with lib.extendMkDerivation
Date: Sun, 04 Jan 2026 20:57:39 +0000
Message-ID: <476950.patch.79580f83ee99@nixpkgs.nixlore.dev>
In-Reply-To: <476950@nixpkgs.nixlore.dev>
References: <476950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476950/commits/79580f83ee9970c418ce5419f6651ebba2046f0f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port to python2/mk-python-derivation.nix commit 0969c6624713
(buildPython*: support fixed-point arguments via lib.extendMkDerivation")

Postpone formatting to minimize diff.

(cherry picked from commit ea28d03e3313264c579fbb9fdcfde8a6bf240166)
---
 .../python/python2/mk-python-derivation.nix   | 49 ++++++++++---------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 2738a3206155..550cc8fa4081 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -27,7 +27,24 @@
   eggBuildHook,
   eggInstallHook,
 }:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
 
+  excludeDrvArgNames = [
+        "disabled"
+        "checkPhase"
+        "checkInputs"
+        "nativeCheckInputs"
+        "doCheck"
+        "doInstallCheck"
+        "dontWrapPythonPrograms"
+        "catchConflicts"
+        "format"
+        "disabledTestPaths"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
 {
   name ? "${attrs.pname}-${attrs.version}",
 
@@ -173,22 +190,8 @@ let
     in
     inputs: map checkDrv inputs;
 
-  # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
-  self = toPythonModule (
-    stdenv.mkDerivation (
-      (removeAttrs attrs [
-        "disabled"
-        "checkPhase"
-        "checkInputs"
-        "nativeCheckInputs"
-        "doCheck"
-        "doInstallCheck"
-        "dontWrapPythonPrograms"
-        "catchConflicts"
-        "format"
-        "disabledTestPaths"
-      ])
-      // {
+in
+      {
 
         name = namePrefix + name_;
 
@@ -274,7 +277,7 @@ let
             ;
           updateScript =
             let
-              filename = builtins.head (lib.splitString ":" self.meta.position);
+              filename = builtins.head (lib.splitString ":" finalAttrs.finalPackage.meta.position);
             in
             [
               update-python-libraries
@@ -297,10 +300,10 @@ let
       }
       // lib.optionalAttrs (disabledTestPaths != [ ]) {
         disabledTestPaths = lib.escapeShellArgs disabledTestPaths;
-      }
-    )
-  );
+      };
 
+  transformDrv =
+    let
   # Workaround to make the `lib.extendDerivation`-based disabled functionality
   # respect `<pkg>.overrideAttrs`
   # It doesn't cover `<pkg>.<output>.overrideAttrs`.
@@ -313,5 +316,7 @@ let
     // {
       overrideAttrs = fdrv: disablePythonPackage (drv.overrideAttrs fdrv);
     };
-in
-disablePythonPackage self
+    in
+    drv:
+    disablePythonPackage (toPythonModule drv);
+}
