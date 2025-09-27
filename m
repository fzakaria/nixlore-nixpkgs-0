From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.control: update check part
Date: Sat, 27 Sep 2025 08:50:55 +0000
Message-ID: <446581.patch.34941de89230@nixpkgs.nixlore.dev>
In-Reply-To: <446581@nixpkgs.nixlore.dev>
References: <446581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446581/commits/34941de8923076fe2d069dd34f60feaf8314a5d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/control/default.nix        | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/control/default.nix b/pkgs/development/python-modules/control/default.nix
index 16bb10a94ea0..4f766f00fcbd 100644
--- a/pkgs/development/python-modules/control/default.nix
+++ b/pkgs/development/python-modules/control/default.nix
@@ -1,15 +1,16 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonPackage,
-  numpy,
-  scipy,
-  matplotlib,
-  setuptools,
-  setuptools-scm,
   cvxopt,
+  fetchFromGitHub,
+  matplotlib,
+  numpy,
+  numpydoc,
   pytest-timeout,
   pytestCheckHook,
+  scipy,
+  setuptools-scm,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -41,17 +42,23 @@ buildPythonPackage rec {
     cvxopt = [ cvxopt ];
   };
 
-  pythonImportsCheck = [ "control" ];
-
   nativeCheckInputs = [
-    cvxopt
+    numpydoc
     pytest-timeout
     pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "control" ];
+
+  disabledTestPaths = [
+    # Don't test the docs
+    "doc/test_sphinxdocs.py"
   ];
 
   meta = {
-    changelog = "https://github.com/python-control/python-control/releases/tag/${src.tag}";
     description = "Python Control Systems Library";
+    changelog = "https://github.com/python-control/python-control/releases/tag/${src.tag}";
     homepage = "https://github.com/python-control/python-control";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ Peter3579 ];
