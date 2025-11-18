From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.gensim: 4.3.3 -> 4.4.0
Date: Tue, 18 Nov 2025 13:14:08 +0000
Message-ID: <462893.patch.91c9e8b5aa23@nixpkgs.nixlore.dev>
In-Reply-To: <462893@nixpkgs.nixlore.dev>
References: <462893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462893/commits/91c9e8b5aa23d83fb5461b8d3c4269b624e56657
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gensim/default.nix         | 59 +++++++++++--------
 1 file changed, 35 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index 05311cf6f846..4cf38bdb3d0a 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -1,65 +1,76 @@
 {
   lib,
   buildPythonPackage,
-  cython_0,
-  oldest-supported-numpy,
+  fetchFromGitHub,
+
+  # build-system
+  cython,
   setuptools,
-  fetchPypi,
-  mock,
+
+  # dependencies
   numpy,
   scipy,
   smart-open,
+
+  # tests
+  mock,
   pyemd,
   pytestCheckHook,
-  pythonOlder,
+  testfixtures,
 }:
 
 buildPythonPackage rec {
   pname = "gensim";
-  version = "4.3.3";
+  version = "4.4.0";
   pyproject = true;
 
-  # C code generated with CPython3.12 does not work cython_0.
-  disabled = !(pythonOlder "3.12");
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hIUgdqaj2I19rFviReJMIcO4GbVl4UwbYfo+Xudtz1c=";
+  src = fetchFromGitHub {
+    owner = "piskvorky";
+    repo = "gensim";
+    tag = version;
+    hash = "sha256-TXutcU43ReBj9ss9+zBJFUxb5JqVHpl+B0c7hqcJAJY=";
   };
 
   build-system = [
-    cython_0
-    oldest-supported-numpy
+    cython
     setuptools
   ];
 
   dependencies = [
-    smart-open
     numpy
     scipy
+    smart-open
   ];
 
   nativeCheckInputs = [
     mock
     pyemd
     pytestCheckHook
-  ];
-
-  pythonRelaxDeps = [
-    "scipy"
+    testfixtures
   ];
 
   pythonImportsCheck = [ "gensim" ];
 
-  # Test setup takes several minutes
-  doCheck = false;
-
   enabledTestPaths = [ "gensim/test" ];
 
-  meta = with lib; {
+  # test_parallel is flaky under load
+  disabledTests = [ "test_parallel" ];
+
+  preCheck = ''
+    export GENSIM_DATA_DIR="$NIX_BUILD_TOP/gensim-data"
+    mkdir -p "$GENSIM_DATA_DIR"
+    export SKIP_NETWORK_TESTS=1
+  ''
+  # Prevent python from importing gensim from the source files during tests
+  + ''
+    rm gensim/__init__.py
+  '';
+
+  meta = {
     description = "Topic-modelling library";
     homepage = "https://radimrehurek.com/gensim/";
+    downloadPage = "https://github.com/piskvorky/gensim";
     changelog = "https://github.com/RaRe-Technologies/gensim/blob/${version}/CHANGELOG.md";
-    license = licenses.lgpl21Only;
+    license = lib.licenses.lgpl21Only;
   };
 }
