From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pot: cleanup, fix
Date: Sun, 05 Apr 2026 23:29:56 +0000
Message-ID: <507101.patch.1ed63ae89755@nixpkgs.nixlore.dev>
In-Reply-To: <507101@nixpkgs.nixlore.dev>
References: <507101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507101/commits/1ed63ae89755ee0209303ec0a4069c767ac4a8ce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pot/default.nix            | 84 +++++++++++--------
 1 file changed, 49 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
index 36f22f78c3bd..f82c757f3198 100644
--- a/pkgs/development/python-modules/pot/default.nix
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -1,25 +1,39 @@
 {
   lib,
-  autograd,
   buildPythonPackage,
   fetchFromGitHub,
-  cvxopt,
+
+  # build-system
   cython,
+  numpy,
+  setuptools,
+
+  # dependencies
+  scipy,
+
+  # optional-dependencies
+  # backend-jax
   jax,
   jaxlib,
-  matplotlib,
-  numpy,
+  # backend-tf
+  tensorflow,
+  # backend-torch
+  torch,
+  # cvxopt
+  cvxopt,
+  # dr
+  scikit-learn,
   pymanopt,
+  autograd,
+  # plot
+  matplotlib,
+
+  # tests
   pytestCheckHook,
   pytest-cov-stub,
-  scikit-learn,
-  scipy,
-  setuptools,
-  tensorflow,
-  torch,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pot";
   version = "0.9.6.post1";
   pyproject = true;
@@ -27,14 +41,23 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PythonOT";
     repo = "POT";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-db4fKXqvg9DEmbI/RTQWcOdw+3ccPk74ME0VDsXZlsQ=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail " --durations=20" "" \
+      --replace-fail " --junit-xml=junit-results.xml" ""
+
+    # we don't need setup.py to find the macos sdk for us
+    sed -i '/sdk_path/d' setup.py
+  '';
+
   build-system = [
-    setuptools
     cython
     numpy
+    setuptools
   ];
 
   dependencies = [
@@ -62,19 +85,6 @@ buildPythonPackage rec {
       # torch-geometric
     ];
     plot = [ matplotlib ];
-    all =
-      with optional-dependencies;
-      (
-        backend-numpy
-        ++ backend-jax
-        ++ backend-cupy
-        ++ backend-tf
-        ++ backend-torch
-        ++ optional-dependencies.cvxopt
-        ++ dr
-        ++ gnn
-        ++ plot
-      );
   };
 
   nativeCheckInputs = [
@@ -82,15 +92,6 @@ buildPythonPackage rec {
     pytest-cov-stub
   ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace " --durations=20" "" \
-      --replace " --junit-xml=junit-results.xml" ""
-
-    # we don't need setup.py to find the macos sdk for us
-    sed -i '/sdk_path/d' setup.py
-  '';
-
   # need to run the tests with the built package next to the test directory
   preCheck = ''
     pushd build/lib.*
@@ -99,6 +100,7 @@ buildPythonPackage rec {
 
   postCheck = ''
     popd
+    rm -rf ot
   '';
 
   disabledTests = [
@@ -125,8 +127,18 @@ buildPythonPackage rec {
     "test_wasserstein_1d_type_devices"
     "test_wasserstein"
     "test_weak_ot_bakends"
+
     # TypeError: Only integers, slices...
     "test_emd1d_device_tf"
+
+    # ValueError: setting an array element with a sequence
+    "test_fully_relaxed_path"
+    "test_pointwise_gromov"
+    "test_semi_relaxed_path"
+
+    # ValueError: Unknown Distance Metric: sokalmichener
+    "test_dist"
+    "test_dist_vs_cdist"
   ];
 
   pythonImportsCheck = [
@@ -137,7 +149,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python Optimal Transport Library";
     homepage = "https://pythonot.github.io/";
+    downloadPage = "https://github.com/PythonOT/POT";
+    changelog = "https://github.com/PythonOT/POT/blob/${finalAttrs.src.tag}/RELEASES.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yl3dy ];
   };
-}
+})
