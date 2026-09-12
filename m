From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hmmlearn: fix numpy 2.5 deprecation, modernize
Date: Sat, 12 Sep 2026 06:43:20 +0000
Message-ID: <562490.patch.1113d3f7d58c@nixpkgs.nixlore.dev>
In-Reply-To: <562490@nixpkgs.nixlore.dev>
References: <562490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562490/commits/1113d3f7d58cb10b7965b7722f7b62c48b739d28
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hmmlearn/default.nix       | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
index 446aba5ab037..6cd0ef2cc9c8 100644
--- a/pkgs/development/python-modules/hmmlearn/default.nix
+++ b/pkgs/development/python-modules/hmmlearn/default.nix
@@ -4,33 +4,44 @@
   buildPythonPackage,
   numpy,
   scikit-learn,
+  scipy,
   pybind11,
+  setuptools,
   setuptools-scm,
   cython,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hmmlearn";
   version = "0.3.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-HTxdxMUlfgwjjcH+U4dwC4y5h+q4CO2z4Mc4KfHMROw=";
   };
 
-  buildInputs = [
+  build-system = [
+    setuptools
     setuptools-scm
     cython
     pybind11
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scikit-learn
+    scipy
   ];
 
+  postPatch = ''
+    substituteInPlace src/hmmlearn/utils.py \
+      --replace-fail \
+        'a_sum.shape = shape' \
+        'a_sum = np.reshape(a_sum, shape, copy=False)'
+  '';
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "hmmlearn" ];
@@ -46,4 +57,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
