From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mkdocs-literate-nav: 0.6.2 -> 0.6.3
Date: Tue, 10 Nov 2026 16:07:29 +0000
Message-ID: <586213.patch.73c71f130038@nixpkgs.nixlore.dev>
In-Reply-To: <586213@nixpkgs.nixlore.dev>
References: <586213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586213/commits/73c71f1300389447661ea154f077109db5adb6f8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-literate-nav/default.nix   | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-literate-nav/default.nix b/pkgs/development/python-modules/mkdocs-literate-nav/default.nix
index 45a5e51eefd2..66b9c74af766 100644
--- a/pkgs/development/python-modules/mkdocs-literate-nav/default.nix
+++ b/pkgs/development/python-modules/mkdocs-literate-nav/default.nix
@@ -4,21 +4,22 @@
   fetchFromGitHub,
   hatchling,
   mkdocs,
+  properdocs,
   pytestCheckHook,
   testfixtures,
   pytest-golden,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mkdocs-literate-nav";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oprypin";
     repo = "mkdocs-literate-nav";
-    tag = "v${version}";
-    hash = "sha256-WP8VqiD/Kqswh1TWhSBsNfxn3gxKlRlg6RvGayAdQto=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YsWZhMGmOaZjJpQSPddW3TlBCieefQ42Tne85fdP1t0=";
   };
 
   build-system = [
@@ -27,6 +28,7 @@ buildPythonPackage rec {
 
   dependencies = [
     mkdocs
+    properdocs
   ];
 
   pythonImportsCheck = [
@@ -45,4 +47,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];
   };
-}
+})
