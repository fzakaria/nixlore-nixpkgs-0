From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exllamav2: cleanup, fix
Date: Thu, 04 Jun 2026 15:38:08 +0000
Message-ID: <528006.patch.f8c0d135542a@nixpkgs.nixlore.dev>
In-Reply-To: <528006@nixpkgs.nixlore.dev>
References: <528006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528006/commits/f8c0d135542a871cbf17b00d4807f1b7cb24c48a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/exllamav2/default.nix      | 41 ++++++++++---------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/exllamav2/default.nix b/pkgs/development/python-modules/exllamav2/default.nix
index 2014fb621c26..fd8304708569 100644
--- a/pkgs/development/python-modules/exllamav2/default.nix
+++ b/pkgs/development/python-modules/exllamav2/default.nix
@@ -1,16 +1,18 @@
 {
-  fetchFromGitHub,
   lib,
-  cudaPackages,
   buildPythonPackage,
-  nix-update-script,
+  fetchFromGitHub,
 
+  # build-system
   setuptools,
+  torch,
 
-  pybind11,
+  cudaPackages,
 
-  which,
+  # nativeBuildInputs
+  pybind11,
 
+  # dependencies
   fastparquet,
   flash-attn,
   ninja,
@@ -22,13 +24,13 @@
   rich,
   safetensors,
   tokenizers,
-  torch,
   websockets,
 }:
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "exllamav2";
   version = "0.3.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "turboderp-org";
@@ -39,17 +41,27 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
   build-system = [
     setuptools
+    torch
   ];
 
+  nativeBuildInputs = [
+    ninja
+  ];
+
+  preConfigure = ''
+    export MAX_JOBS="$NIX_BUILD_CORES"
+    export NVCC_THREADS=2
+  '';
+
   buildInputs = [
     pybind11
   ]
   ++ lib.optionals torch.cudaSupport [
-    cudaPackages.libcusparse # cusparse.h
+    cudaPackages.cuda_cudart # cuda_runtime.h
     cudaPackages.libcublas # cublas_v2.h
-    cudaPackages.libcusolver # cusolverDn.h
     cudaPackages.libcurand # curand_kernel.h
-    cudaPackages.cuda_cudart # cuda_runtime.h
+    cudaPackages.libcusolver # cusolverDn.h
+    cudaPackages.libcusparse # cusparse.h
   ];
 
   env = lib.optionalAttrs torch.cudaSupport {
@@ -57,15 +69,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
   };
 
-  nativeBuildInputs = [
-    ninja
-    which
-  ];
-
-  pythonRelaxDeps = [
-    "numpy" # Wants numpy 1.26.4
-  ];
-
   dependencies = [
     fastparquet
     flash-attn
@@ -87,8 +90,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   # Tests require GPU hardware and external model files
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     homepage = "https://github.com/turboderp-org/exllamav2";
     description = "Inference library for running LLMs locally on modern consumer-class GPUs";
