From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pyca: python3.pkgs -> python3Packages
Date: Fri, 17 Jul 2026 23:39:13 +0000
Message-ID: <543086.patch.2a4c204e2e36@nixpkgs.nixlore.dev>
In-Reply-To: <543086@nixpkgs.nixlore.dev>
References: <543086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543086/commits/2a4c204e2e365c0554e0fa8a9df358f2bb66c0f7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyca/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
index 1411b776c632..af199967f9c7 100644
--- a/pkgs/by-name/py/pyca/package.nix
+++ b/pkgs/by-name/py/pyca/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   buildNpmPackage,
   fetchFromGitHub,
   jq,
@@ -8,14 +8,14 @@
 }:
 
 let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
       # pyca is incompatible with SQLAlchemy 2.0
       # error: self.assertIn('autocommit', db.get_session().__dict__.keys())
       sqlalchemy = super.sqlalchemy_1_4;
-    };
-  };
+    }
+  );
+  inherit (pythonPackages) python;
 
   frontend = buildNpmPackage rec {
     pname = "pyca";
@@ -51,7 +51,7 @@ let
   };
 
 in
-python3.pkgs.buildPythonApplication (finalAttrs: {
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "pyca";
   version = "4.5";
   pyproject = true;
@@ -63,9 +63,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with pythonPackages; [ setuptools ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with pythonPackages; [
     pycurl
     python-dateutil
     configobj
@@ -86,7 +86,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "pyca" ];
 
   nativeCheckInputs = [
-    python3.pkgs.pytestCheckHook
+    pythonPackages.pytestCheckHook
   ];
 
   disabledTests = [
