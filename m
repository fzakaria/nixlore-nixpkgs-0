From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] cudaPackages: keep cuSOLVERMp 0.9.1 for cuTensorNet
Date: Thu, 19 Nov 2026 18:17:11 +0000
Message-ID: <590547.patch.c60200c1d58e@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/c60200c1d58eaab14dc6005dcdf6cf7104dd4a0d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../cuda-modules/packages/cuquantum.nix       | 12 +----------
 .../cuda-modules/packages/libcusolvermp.nix   |  2 --
 pkgs/top-level/cuda-packages.nix              | 20 ++++++++++---------
 3 files changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index 488762bd4e1f..960a7d59b6e0 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -1,5 +1,4 @@
 {
-  _cuda,
   backendStdenv,
   buildRedist,
   cuda_cudart,
@@ -16,15 +15,6 @@ buildRedist (
   let
     inherit (backendStdenv) cudaCapabilities;
     cuquantumAtLeast = lib.versionAtLeast finalAttrs.version;
-    # cuTensorNet in cuQuantum 26.11 requires cuSOLVERMp >= 0.9.1 and < 0.10.0 for distributed decompositions.
-    # https://docs.nvidia.com/cuda/cuquantum/26.11.0/getting-started/index.html#dependencies
-    libcusolvermpForCuTensorNet =
-      if lib.versionAtLeast libcusolvermp.version "0.10" then
-        libcusolvermp.override {
-          release = _cuda.manifests.cusolvermp."0.9.1".libcusolvermp;
-        }
-      else
-        libcusolvermp;
   in
   {
     redistName = "cuquantum";
@@ -51,7 +41,7 @@ buildRedist (
     # https://docs.nvidia.com/cuda/cuquantum/latest/getting-started/index.html#dependencies
     appendRunpaths =
       lib.optionals (cuquantumAtLeast "26.09" && libcusolvermp.meta.available) [
-        "${lib.getLib libcusolvermpForCuTensorNet}/lib" # libcusolverMp.so.%s
+        "${lib.getLib libcusolvermp}/lib" # libcusolverMp.so.%s
       ]
       ++ lib.optionals (cuquantumAtLeast "26.09" && nccl.meta.available) [
         "${lib.getLib nccl}/lib" # libnccl.so.%s
diff --git a/pkgs/development/cuda-modules/packages/libcusolvermp.nix b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
index 0d82b85202ec..f8c5ead6da90 100644
--- a/pkgs/development/cuda-modules/packages/libcusolvermp.nix
+++ b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
@@ -10,7 +10,6 @@
   libcublasmp,
   libcusolver,
   nccl,
-  release ? null,
 }:
 buildRedist (
   finalAttrs:
@@ -96,5 +95,4 @@ buildRedist (
       changelog = "https://docs.nvidia.com/cuda/cusolvermp/release_notes";
     };
   }
-  // lib.optionalAttrs (release != null) { inherit release; }
 )
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index b36c68019fa8..6f2aae78fc4b 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -44,6 +44,8 @@ let
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
   #     CUDA 12, and use the latest release everywhere else.
   #   - Jetson Orin is supported with CUDA 13 only from CUDA 13.2, when it moved to linux-sbsa.
+  # - cusolvermp: cuTensorNet 26.11 checks for cuSOLVERMp >= 0.9.1 and < 0.10.0 at runtime. Both versions use
+  #   libcusolverMp.so.0, so use 0.9.1 throughout each package set.
   # - cusparselt:
   #   - 0.7.0 requires CUDA 12.8 or newer, so we keep 0.6.3 for CUDA 12.6.
   #   - 0.8.x supports CUDA 12.9 and newer, so we keep 0.7.1 for CUDA 12.8.
@@ -58,7 +60,7 @@ let
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.6.3";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -83,7 +85,7 @@ let
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.7.1";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -108,7 +110,7 @@ let
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.8.1";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -133,7 +135,7 @@ let
     cudnn = "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -151,7 +153,7 @@ let
     cudnn = "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -170,7 +172,7 @@ let
     cudnn = "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -189,7 +191,7 @@ let
     cudnn = "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -208,7 +210,7 @@ let
     cudnn = "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
@@ -228,7 +230,7 @@ let
     cudnn = "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
-    cusolvermp = "0.10.0";
+    cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
     cutensor = "2.8.1";
     nppplus = "0.10.0";
