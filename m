From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-principal: 0.4.0 -> 0.5.0
Date: Tue, 08 Dec 2026 21:33:41 +0000
Message-ID: <599579.patch.7a22c91626d2@nixpkgs.nixlore.dev>
In-Reply-To: <599579@nixpkgs.nixlore.dev>
References: <599579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599579/commits/7a22c91626d24261059666efd1211b2011a13c31
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/flask-principal/compare/0.4.0...0.5.0

Changelog: https://github.com/pallets-eco/flask-principal/blob/0.5.0/CHANGES
---
 .../python-modules/flask-principal/default.nix      | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/flask-principal/default.nix b/pkgs/development/python-modules/flask-principal/default.nix
index 90867d43f751..6812359b1c43 100644
--- a/pkgs/development/python-modules/flask-principal/default.nix
+++ b/pkgs/development/python-modules/flask-principal/default.nix
@@ -2,39 +2,36 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  blinker,
   flask,
+  flit-core,
   pytestCheckHook,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "flask-principal";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-principal";
     tag = version;
-    hash = "sha256-E9urzZc7/QtzAohSNAJsQtykrplb+MC189VGZI5kmEE=";
+    hash = "sha256-macg0+NJSJlhvWA3T7eYF/xXDA4VgzHL7/4IONWLej8=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ flit-core ];
 
   dependencies = [
     flask
-    blinker
   ];
 
   pythonImportsCheck = [ "flask_principal" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  enabledTestPaths = [ "test_principal.py" ];
-
   meta = {
     homepage = "http://packages.python.org/Flask-Principal/";
+    changelog = "https://github.com/pallets-eco/flask-principal/blob/${src.tag}/CHANGES";
     description = "Identity management for flask";
     license = lib.licenses.mit;
     maintainers = [ ];
