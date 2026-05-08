From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/39] aab: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:34 +0000
Message-ID: <518115.patch.b8889fc58a67@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/b8889fc58a67c1b0821fab45d1583332c7f8f9fa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aab/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/aa/aab/package.nix b/pkgs/by-name/aa/aab/package.nix
index a7129e675644..f61c11ee3c67 100644
--- a/pkgs/by-name/aa/aab/package.nix
+++ b/pkgs/by-name/aa/aab/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "aab";
   version = "1.0.0-dev.5";
   pyproject = true;
@@ -22,9 +22,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ./allow-manually-setting-modtime.patch
   ];
 
-  build-system = [ python3.pkgs.poetry-core ];
+  build-system = [ python3Packages.poetry-core ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     jsonschema
     whichcraft
     pyqt5
@@ -32,9 +32,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    python3.pkgs.pytestCheckHook
-    python3.pkgs.pyqt5
-    python3.pkgs.pyqt6
+    python3Packages.pytestCheckHook
+    python3Packages.pyqt5
+    python3Packages.pyqt6
   ];
 
   pythonImportsCheck = [ "aab" ];
