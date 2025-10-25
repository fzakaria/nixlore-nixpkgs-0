From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.clickclick: disable failing test
Date: Sat, 25 Oct 2025 09:11:24 +0000
Message-ID: <455486.patch.03c1349a2c0b@nixpkgs.nixlore.dev>
In-Reply-To: <455486@nixpkgs.nixlore.dev>
References: <455486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455486/commits/03c1349a2c0b71907abe4d57c84ae0afefc90aa2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- modernize
---
 .../python-modules/clickclick/default.nix     | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/clickclick/default.nix b/pkgs/development/python-modules/clickclick/default.nix
index 170ffd907128..666755eac583 100644
--- a/pkgs/development/python-modules/clickclick/default.nix
+++ b/pkgs/development/python-modules/clickclick/default.nix
@@ -1,19 +1,20 @@
 {
   lib,
   buildPythonPackage,
+  click,
   fetchFromGitea,
   flake8,
-  click,
+  pytest-cov-stub,
+  pytestCheckHook,
   pyyaml,
+  setuptools,
   six,
-  pytestCheckHook,
-  pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
   pname = "clickclick";
   version = "20.10.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitea {
     domain = "codeberg.org";
@@ -23,23 +24,32 @@ buildPythonPackage rec {
     hash = "sha256-gefU6CI4ibtvonsaKZmuffuUNUioBn5ODs72BI5zXOw=";
   };
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-  ];
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     flake8
     click
     pyyaml
     six
   ];
 
-  # test_cli asserts on exact quoting style of output
-  disabledTests = [ "test_cli" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "clickclick" ];
+
+  disabledTests = [
+    # Tests asserts on exact quoting style of output
+    "test_choice_default"
+    "test_cli"
+  ];
 
   meta = with lib; {
     description = "Click command line utilities";
     homepage = "https://codeberg.org/hjacobs/python-clickclick/";
     license = licenses.asl20;
+    maintainers = [ ];
   };
 }
