From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] lightgbm: 4.6.0 -> 4.7.0
Date: Fri, 23 Oct 2026 07:23:42 +0000
Message-ID: <577695.patch.97b87077ad13@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/97b87077ad13fc485135752b650feae82598b759
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python package now needs narwhals, and if building with cuda
support, nccl.
We can use the same sources if moving pyproject.toml and README.rst to
the root.

Their cmake/modules/FindNCCL.cmake doesn't use pkg-config unfortunately,
so we manually need to set BUILD_WITH_SHARED_NCCL to true and NCCL_ROOT
to get the discovery to work.
---
 pkgs/by-name/li/lightgbm/package.nix          | 19 ++++++++++++++---
 .../python-modules/lightgbm/default.nix       | 21 ++++++++++++-------
 2 files changed, 29 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/lightgbm/package.nix b/pkgs/by-name/li/lightgbm/package.nix
index 3e3da206aab8..0d942378288b 100644
--- a/pkgs/by-name/li/lightgbm/package.nix
+++ b/pkgs/by-name/li/lightgbm/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   #   in \
   #   rWrapper.override{ packages = [ lgbm ]; }"
   pname = lib.optionalString rLibrary "r-" + "lightgbm";
-  version = "4.6.0";
+  version = "4.7.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "lightgbm";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-vq/TlM87i1GNq0Rpy0OTulT9LF+uvi4PhOUz7ZNeceA=";
+    hash = "sha256-2SEt+7jrDa0/7Dg6WmnXHDaBYp4cUG4bM4Y+BINEcfE=";
   };
 
   patches = [
@@ -114,7 +114,16 @@ stdenv.mkDerivation (finalAttrs: {
     pandoc
   ];
 
-  buildInputs = [ gtest ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
+  buildInputs = [
+    gtest
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
+    cudaPackages.nccl
+  ];
 
   propagatedBuildInputs = lib.optionals rLibrary [
     rPackages.data_table
@@ -135,6 +144,10 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeFeature "CMAKE_CUDA_STANDARD" "14")
       (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
       (lib.cmakeBool "CMAKE_CUDA_RESOLVE_DEVICE_SYMBOLS" true)
+
+      # needed to find nccl
+      (lib.cmakeBool "BUILD_WITH_SHARED_NCCL" true)
+      (lib.cmakeFeature "NCCL_ROOT" "${lib.getLib cudaPackages.nccl}")
     ]
     ++ lib.optionals openclSupport [
       (lib.cmakeBool "USE_GPU" true)
diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index 57e90a429249..cac358823843 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -4,7 +4,6 @@
   stdenv,
   pkgs,
   buildPythonPackage,
-  fetchPypi,
 
   # build-system
   scikit-build-core,
@@ -23,6 +22,7 @@
   opencl-headers,
 
   # dependencies
+  narwhals,
   numpy,
   scipy,
 
@@ -50,13 +50,15 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     pname
     version
     patches
+    src
     ;
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-yxxZcg61aTicC6dNFPUjUbVzr0ifIwAyocnzFPi6t/4=";
-  };
+  # These need to be in the root for the build to work.
+  # The tarballs on PyPi are structured the same.
+  postUnpack = ''
+    mv source/python-package/{pyproject.toml,README.rst} source/
+  '';
 
   build-system = [
     scikit-build-core
@@ -83,9 +85,11 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
       cudaPackages.cuda_cudart
+      cudaPackages.nccl
     ];
 
   dependencies = [
+    narwhals
     numpy
     scipy
   ];
@@ -100,6 +104,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   ++ lib.optionals cudaSupport [
     # build fails otherwise
     (lib.cmakeFeature "CMAKE_CUDA_STANDARD" "14")
+
+    # needed to find nccl
+    (lib.cmakeBool "BUILD_WITH_SHARED_NCCL" true)
+    (lib.cmakeFeature "NCCL_ROOT" "${lib.getLib cudaPackages.nccl}")
   ];
 
   optional-dependencies = {
@@ -118,9 +126,6 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     scikit-learn = [ scikit-learn ];
   };
 
-  # No python tests
-  doCheck = false;
-
   pythonImportsCheck = [ "lightgbm" ];
 
   meta = {
