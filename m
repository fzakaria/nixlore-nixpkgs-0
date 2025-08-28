From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/99] python3Packages.cupy: fixup
Date: Thu, 28 Aug 2025 00:24:03 +0000
Message-ID: <437723.patch.c6015a146b3b@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/c6015a146b3bd48069de6a528868498ca0295098
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/packages/cudnn_8_9.nix       | 14 ------
 .../python-modules/cupy/default.nix           | 49 +++++++++----------
 pkgs/top-level/all-packages.nix               | 10 +++-
 pkgs/top-level/cuda-packages.nix              |  2 -
 pkgs/top-level/python-packages.nix            | 20 +++++---
 5 files changed, 45 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/packages/cudnn_8_9.nix

diff --git a/pkgs/development/cuda-modules/packages/cudnn_8_9.nix b/pkgs/development/cuda-modules/packages/cudnn_8_9.nix
deleted file mode 100644
index 069af8a426d3..000000000000
--- a/pkgs/development/cuda-modules/packages/cudnn_8_9.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  _cuda,
-  backendStdenv,
-  cudnn,
-}:
-let
-  version = if backendStdenv.hasJetsonCudaCapability then "8.9.5" else "8.9.7";
-in
-# TODO(@connorbaker): Support for old versions of CUDNN should be removed.
-cudnn.overrideAttrs (prevAttrs: {
-  passthru = prevAttrs.passthru // {
-    release = _cuda.manifests.cudnn.${version}.cudnn;
-  };
-})
diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index a9451ade1d63..507e54f74e1a 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -21,34 +21,31 @@ let
 
   # some packages are not available on all platforms
   cuda_nvprof = shouldUsePkg (cudaPackages.nvprof or null);
-  cutensor = shouldUsePkg (cudaPackages.cutensor or null);
+  libcutensor = shouldUsePkg (cudaPackages.libcutensor or null);
   nccl = shouldUsePkg (cudaPackages.nccl or null);
 
-  outpaths = with cudaPackages; [
-    cuda_cccl # <nv/target>
-    cuda_cudart
-    cuda_nvcc # <crt/host_defines.h>
-    cuda_nvprof
-    cuda_nvrtc
-    cuda_nvtx
-    cuda_profiler_api
-    libcublas
-    libcufft
-    libcurand
-    libcusolver
-    libcusparse
-    libcusparse_lt
-  ];
+  outpaths = lib.filter (outpath: outpath != null) (
+    with cudaPackages;
+    [
+      cuda_cccl # <nv/target>
+      cuda_cudart
+      cuda_nvcc # <crt/host_defines.h>
+      cuda_nvprof
+      cuda_nvrtc
+      cuda_nvtx
+      cuda_profiler_api
+      libcublas
+      libcufft
+      libcurand
+      libcusolver
+      libcusparse
+      libcusparse_lt
+    ]
+  );
   cudatoolkit-joined = symlinkJoin {
     name = "cudatoolkit-joined-${cudaPackages.cudaMajorMinorVersion}";
     paths =
-      outpaths
-      ++ lib.concatMap (f: lib.map f outpaths) [
-        lib.getLib
-        lib.getDev
-        (lib.getOutput "static")
-        (lib.getOutput "stubs")
-      ];
+      outpaths ++ lib.concatMap (outpath: lib.map (output: outpath.${output}) outpath.outputs) outpaths;
   };
 in
 buildPythonPackage rec {
@@ -84,17 +81,17 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     addDriverRunpath
-    cudaPackages.cuda_nvcc
+    cudatoolkit-joined
   ];
 
   buildInputs = [
     cudatoolkit-joined
     cudnn
-    cutensor
+    libcutensor
     nccl
   ];
 
-  NVCC = "${lib.getExe cudaPackages.cuda_nvcc}"; # FIXME: splicing/buildPackages
+  # NVCC = "${lib.getExe cudaPackages.cuda_nvcc}"; # FIXME: splicing/buildPackages
   CUDA_PATH = "${cudatoolkit-joined}";
 
   dependencies = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac293591cbb3..93304d8cd0ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2557,7 +2557,15 @@ with pkgs;
   # Top-level fix-point used in `cudaPackages`' internals
   _cuda = import ../development/cuda-modules/_cuda;
 
-  inherit (callPackages ./cuda-packages.nix { })
+  inherit
+    (import ./cuda-packages.nix {
+      inherit
+        _cuda
+        callPackage
+        config
+        lib
+        ;
+    })
     cudaPackages_12_6
     cudaPackages_12_8
     cudaPackages_12_9
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index b89cfe1670c0..933dcc49ae30 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -3,8 +3,6 @@
   callPackage,
   config,
   lib,
-  pkgs,
-  stdenv,
 }:
 let
   # NOTE: Because manifests are used to add redistributables to the package set,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2a77471386..81ccecc90f3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3192,13 +3192,19 @@ self: super: with self; {
   cucumber-tag-expressions = callPackage ../development/python-modules/cucumber-tag-expressions { };
 
   cupy = callPackage ../development/python-modules/cupy {
-    cudaPackages = pkgs.cudaPackages.overrideScope (
-      cu-fi: _: {
-        # CuDNN 9 is not supported:
-        # https://github.com/cupy/cupy/issues/8215
-        cudnn = cu-fi.cudnn_8_9;
-      }
-    );
+    cudaPackages =
+      # CuDNN 9 is not supported:
+      # https://github.com/cupy/cupy/issues/8215
+      # NOTE: cupy 14 will drop support for cuDNN entirely.
+      # https://github.com/cupy/cupy/pull/9326
+      let
+        version = if pkgs.cudaPackages.backendStdenv.hasJetsonCudaCapability then "8.9.5" else "8.9.7";
+      in
+      pkgs.cudaPackages.override (prevArgs: {
+        manifests = prevArgs.manifests // {
+          cudnn = pkgs._cuda.manifests.cudnn.${version};
+        };
+      });
   };
 
   curated-tokenizers = callPackage ../development/python-modules/curated-tokenizers { };
