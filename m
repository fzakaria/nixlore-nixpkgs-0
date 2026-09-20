From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.dask-glm: 0.3.2 -> 0.4.0
Date: Sun, 20 Sep 2026 21:01:25 +0000
Message-ID: <565343.patch.0b326d2f44a7@nixpkgs.nixlore.dev>
In-Reply-To: <565343@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343/commits/0b326d2f44a7aeeddd2318cf71eb8d81cdb64d44
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-glm/default.nix       | 36 ++++++++++++-------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
index 114d8d1f1ebe..fa095220742b 100644
--- a/pkgs/development/python-modules/dask-glm/default.nix
+++ b/pkgs/development/python-modules/dask-glm/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  config,
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  cudaSupport ? config.cudaSupport,
 
   # build-system
   setuptools_80,
@@ -23,24 +25,19 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dask-glm";
-  version = "0.3.2";
+  version = "0.4.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask-glm";
-    tag = version;
-    hash = "sha256-q98QMmw1toashimS16of54cgZgIPqkua3xGD1FZ1nTc=";
+    tag = finalAttrs.version;
+    hash = "sha256-u3KASmBamc7qU/GxGT0QBqWJ1HDk81xI0MOoRng8BzA=";
   };
 
-  # ValueError: The truth value of an empty array is ambiguous. Use `array.size > 0` to check that an array is not empty.
-  postPatch = ''
-    substituteInPlace dask_glm/utils.py \
-      --replace-fail "if arr:" "if (arr is not None) and (arr.size > 0):"
-  '';
-
   # Use pinned setuptools for pkg_resources
   build-system = [
     setuptools_80
@@ -78,6 +75,21 @@ buildPythonPackage rec {
     "test_sparse"
   ];
 
+  disabledTestPaths = [
+    # TypeError: fmin_l_bfgs_b() got an unexpected keyword argument 'iprint'
+    "dask_glm/tests/test_algos_families.py::test_basic_unreg_descent"
+    "dask_glm/tests/test_algos_families.py::test_methods"
+  ]
+  ++ lib.optionals (!cudaSupport) [
+    # cupy_backends.cuda.api.runtime.CUDARuntimeError: cudaErrorInsufficientDrive...
+    "dask_glm/tests/test_algos_families.py::test_basic_reg_descent"
+    "dask_glm/tests/test_algos_families.py::test_basic_unreg_descent"
+    "dask_glm/tests/test_algos_families.py::test_methods"
+    "dask_glm/tests/test_estimators.py::test_fit"
+    "dask_glm/tests/test_estimators.py::test_lm"
+    "dask_glm/tests/test_utils.py::test_dot_with_cupy"
+  ];
+
   # On darwin, tests saturate the entire system, even when constrained to run single-threaded
   # Removing pytest-xdist AND setting --cores to one does not prevent the load from exploding
   doCheck = !stdenv.hostPlatform.isDarwin;
@@ -85,8 +97,8 @@ buildPythonPackage rec {
   meta = {
     description = "Generalized Linear Models with Dask";
     homepage = "https://github.com/dask/dask-glm/";
-    changelog = "https://github.com/dask/dask-glm/releases/tag/${version}";
+    changelog = "https://github.com/dask/dask-glm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
