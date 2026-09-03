From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numba: 0.66.0 -> 0.67.0
Date: Thu, 03 Sep 2026 01:30:01 +0000
Message-ID: <559349.patch.b93d340f1121@nixpkgs.nixlore.dev>
In-Reply-To: <559349@nixpkgs.nixlore.dev>
References: <559349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559349/commits/b93d340f1121efa14321a886cbe7716866c1f4d5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/numba/default.nix          | 18 +++----------
 .../python-modules/numba/numpy2.5.patch       | 26 -------------------
 2 files changed, 3 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/numba/numpy2.5.patch

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index dbf3255e8e66..ef8f4b92bf27 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -42,7 +42,7 @@ let
   cudatoolkit = cudaPackages.cuda_nvcc;
 in
 buildPythonPackage (finalAttrs: {
-  version = "0.66.0";
+  version = "0.67.0";
   pname = "numba";
   pyproject = true;
 
@@ -58,13 +58,10 @@ buildPythonPackage (finalAttrs: {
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
     (replaceVars ./cuda_path.patch {
       cuda_toolkit_path = cudatoolkit;
       cuda_toolkit_lib_path = lib.getLib cudatoolkit;
@@ -76,11 +73,6 @@ buildPythonPackage (finalAttrs: {
       --replace-fail \
         "dldir = [" \
         "dldir = [ '${addDriverRunpath.driverLink}/lib', "
-
-    substituteInPlace setup.py \
-      --replace-fail 'max_numpy_run_version = "2.5"' 'max_numpy_run_version = "2.6"'
-    substituteInPlace numba/__init__.py \
-      --replace-fail "(2, 4)" "(2, 6)"
   '';
 
   build-system = [
@@ -95,10 +87,6 @@ buildPythonPackage (finalAttrs: {
 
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
