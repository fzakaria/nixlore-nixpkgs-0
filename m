From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.lmfit: reorder inputs & arguments
Date: Sun, 20 Jul 2025 10:01:15 +0000
Message-ID: <426868.patch.66e5509a89f7@nixpkgs.nixlore.dev>
In-Reply-To: <426868@nixpkgs.nixlore.dev>
References: <426868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426868/commits/66e5509a89f7f978f8a163c7faf148c1dd6c9d1f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lmfit/default.nix          | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
index 4a8cabbaa2b7..697d120dd744 100644
--- a/pkgs/development/python-modules/lmfit/default.nix
+++ b/pkgs/development/python-modules/lmfit/default.nix
@@ -1,19 +1,25 @@
 {
   lib,
   buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   asteval,
   dill,
-  fetchPypi,
-  matplotlib,
   numpy,
-  pandas,
-  pytest-cov-stub,
-  pytestCheckHook,
-  pythonOlder,
   scipy,
-  setuptools-scm,
-  setuptools,
   uncertainties,
+
+  # tests
+  pytestCheckHook,
+  pytest-cov-stub,
+  matplotlib,
+  pandas,
 }:
 
 buildPythonPackage rec {
@@ -42,10 +48,10 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
     matplotlib
     pandas
-    pytest-cov-stub
-    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "lmfit" ];
