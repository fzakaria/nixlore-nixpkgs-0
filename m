From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topydo: switch to PEP517 format
Date: Fri, 07 Nov 2025 13:57:22 +0000
Message-ID: <459463.patch.1e309fc66db0@nixpkgs.nixlore.dev>
In-Reply-To: <459463@nixpkgs.nixlore.dev>
References: <459463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459463/commits/1e309fc66db0ab78b2bdf5e330079fc5103f98d6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topydo/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/to/topydo/package.nix b/pkgs/by-name/to/topydo/package.nix
index cd5844f1757e..c53db3d0d7c9 100644
--- a/pkgs/by-name/to/topydo/package.nix
+++ b/pkgs/by-name/to/topydo/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   glibcLocales,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "topydo";
   version = "0.16";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "topydo";
@@ -17,7 +17,17 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-f31tp4VBMv1usViYN50IaGeyQpo3oRSf/WDz99UEpss=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  postPatch = ''
+    # Strip deprecated pytest-runner from pyproject.toml build requirements
+    substituteInPlace pyproject.toml \
+      --replace-fail 'requires = ["setuptools", "wheel", "pytest-runner"]' 'requires = ["setuptools", "wheel"]'
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
     arrow
     glibcLocales
     icalendar
@@ -26,7 +36,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     watchdog
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     freezegun
     unittestCheckHook
   ];
@@ -43,7 +53,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Cli todo application compatible with the todo.txt format";
     mainProgram = "topydo";
     homepage = "https://github.com/topydo/topydo";
-    changelog = "https://github.com/topydo/topydo/blob/${finalAttrs.src.rev}/CHANGES.md";
+    changelog = "https://github.com/topydo/topydo/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
