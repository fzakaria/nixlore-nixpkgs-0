From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.numba: 0.66.0 -> 0.67.0
Date: Thu, 03 Sep 2026 10:11:26 +0000
Message-ID: <559477.patch.c20d9c4cf443@nixpkgs.nixlore.dev>
In-Reply-To: <559477@nixpkgs.nixlore.dev>
References: <559477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559477/commits/c20d9c4cf443389afc37a2d959b164c24740549e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numba/numba/compare/0.66.0...0.67.0

Changelog: https://numba.readthedocs.io/en/stable/release/0.67.0-notes.html
---
 .../python-modules/numba/default.nix          | 25 +++---------------
 .../python-modules/numba/numpy2.5.patch       | 26 -------------------
 2 files changed, 3 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/numba/numpy2.5.patch

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index f9e436a384c4..a1cb75b877f2 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -56,7 +56,7 @@ let
       addDriverRunpath.driverLink;
 in
 buildPythonPackage (finalAttrs: {
-  version = "0.66.0";
+  version = "0.67.0";
   pname = "numba";
   pyproject = true;
   __structuredAttrs = true;
@@ -73,13 +73,10 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/numba/_version.py
     '';
-    hash = "sha256-qkljZWvd+1mwPm4okQBW8w0qCTQnEigM6QkZHN2iwyk=";
+    hash = "sha256-xQFJSO9kcRwyNx/G/ALQXZWE6+4wL1Dz+5kIDXK5Eow=";
   };
 
-  patches = [
-    ./numpy2.5.patch
-  ]
-  ++ lib.optionals cudaSupport [
+  patches = lib.optionals cudaSupport [
     # Hardcode the paths of the NVIDIA libraries which numba looks up at runtime, instead of
     # relying on its discovery heuristics (conda environment, `CUDA_HOME`, `/usr/local/cuda`, ...)
     (replaceVars ./nvidia-libs-paths.patch {
@@ -91,18 +88,6 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail \
-        'max_numpy_run_version = "2.5"' \
-        'max_numpy_run_version = "2.6"'
-
-    substituteInPlace numba/__init__.py \
-      --replace-fail \
-        "(2, 4)" \
-        "(2, 6)"
-  '';
-
   build-system = [
     setuptools
     numpy
@@ -115,10 +100,6 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
 
-  pythonRelaxDeps = [
-    "numpy"
-  ];
-
   dependencies = [
     numpy
     llvmlite
diff --git a/pkgs/development/python-modules/numba/numpy2.5.patch b/pkgs/development/python-modules/numba/numpy2.5.patch
deleted file mode 100644
index 7cc84679ced9..000000000000
--- a/pkgs/development/python-modules/numba/numpy2.5.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/numba/np/arrayobj.py b/numba/np/arrayobj.py
-index ae81627ec..dd69a2a45 100644
---- a/numba/np/arrayobj.py
-+++ b/numba/np/arrayobj.py
-@@ -6639,7 +6639,7 @@ def impl_np_vstack(tup):
-         return impl
- 
- 
--if numpy_version >= (2, 0):
-+if (2, 0) <= numpy_version < (2, 5):
-     overload(np.row_stack)(impl_np_vstack)
- 
- 
-diff --git a/numba/tests/test_dyn_array.py b/numba/tests/test_dyn_array.py
-index 99328052c..dfbf57589 100644
---- a/numba/tests/test_dyn_array.py
-+++ b/numba/tests/test_dyn_array.py
-@@ -36,7 +36,7 @@ def np_vstack(a, b, c):
-     return np.vstack((a, b, c))
- 
- def np_row_stack(a, b, c):
--    return np.row_stack((a, b, c))
-+    return np.vstack((a, b, c))
- 
- def np_dstack(a, b, c):
-     return np.dstack((a, b, c))
