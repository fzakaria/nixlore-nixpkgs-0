From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/48] python: enable Conda tests for cross builds
Date: Mon, 12 Oct 2026 05:03:11 +0000
Message-ID: <573073.patch.d86db9ed93db@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/d86db9ed93db754ac9983d3761db518ad2bb68df
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6-Astra xhigh
---
 .../development/interpreters/python/tests.nix | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 66df46fc50d4..97bf9cf89b03 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -339,16 +339,17 @@ let
       }
     );
 
-  # depends on mypy, which depends on CPython internals
-  condaTests = lib.optionalAttrs (!python.isPyPy) (
+  # Test importing a package installed from a Conda archive.
+  condaTests =
     let
-      requests = callPackage (
+      testPython = python.pythonOnBuildForHost;
+      requests = pkgs.pkgsBuildBuild.callPackage (
         {
           autoPatchelfHook,
           fetchurl,
           pythonCondaPackages,
         }:
-        python.pkgs.buildPythonPackage {
+        testPython.pkgs.buildPythonPackage {
           pname = "requests";
           version = "2.24.0";
           pyproject = false;
@@ -359,12 +360,12 @@ let
           nativeBuildInputs = [
             autoPatchelfHook
           ]
-          ++ (with python.pkgs; [
+          ++ (with testPython.pkgs; [
             condaUnpackHook
             condaInstallHook
           ]);
           buildInputs = pythonCondaPackages.condaPatchelfLibs;
-          propagatedBuildInputs = with python.pkgs; [
+          propagatedBuildInputs = with testPython.pkgs; [
             chardet
             idna
             urllib3
@@ -374,16 +375,15 @@ let
       ) { };
       pythonWithRequests = requests.pythonModule.withPackages (ps: [ requests ]);
     in
-    lib.optionalAttrs (python.isPy3k && stdenv.hostPlatform.isLinux) {
+    lib.optionalAttrs (!python.isPyPy && python.isPy3k && stdenv.buildPlatform.isLinux) {
       condaExamplePackage = runCommand "import-requests" { } ''
         ${pythonWithRequests.interpreter} -c "import requests" > $out
       '';
-    }
-  );
+    };
 
 in
 overrideTests
 // editableTests
 // environmentTests
 // integrationTests
-// lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) condaTests
+// condaTests
