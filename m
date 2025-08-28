From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 97/99] cudaPackages: prefer autoPatchelfIgnoreMissingDeps to extraAutoPatchelfLibs
Date: Thu, 28 Aug 2025 00:24:57 +0000
Message-ID: <437723.patch.218fe975b3b3@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/218fe975b3b36e992acc38e7431801dd0e2b1572
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/README.md                |  6 ++++++
 pkgs/development/cuda-modules/packages/cuda_compat.nix |  2 +-
 pkgs/development/cuda-modules/packages/cuda_nvprof.nix |  7 ++-----
 pkgs/development/cuda-modules/packages/cuquantum.nix   |  7 ++-----
 pkgs/development/cuda-modules/packages/libcublasmp.nix |  7 ++-----
 pkgs/development/cuda-modules/packages/libcudla.nix    |  2 +-
 pkgs/development/cuda-modules/packages/libcufile.nix   |  7 ++-----
 .../cuda-modules/packages/nsight_compute.nix           |  2 +-
 .../cuda-modules/packages/nsight_systems.nix           | 10 +++-------
 pkgs/development/cuda-modules/packages/tensorrt.nix    |  2 +-
 10 files changed, 21 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/cuda-modules/README.md b/pkgs/development/cuda-modules/README.md
index a826d48ca2f2..8b1b1856cb3f 100644
--- a/pkgs/development/cuda-modules/README.md
+++ b/pkgs/development/cuda-modules/README.md
@@ -46,6 +46,12 @@ not straightforward to include. These packages are:
 - `cudnn`:
   - `cudnn_samples`: requires FreeImage, which is abandoned and not packaged.
 
+> [!NOTE]
+>
+> When packaging redistributables, prefer `autoPatchelfIgnoreMissingDeps` to providing
+> paths to stubs with `extraAutoPatchelfLibs`; the stubs are meant to be used for
+> projects where linking against libraries available only at runtime is unavoidable.
+
 ### CUDA Compatibility
 
 [CUDA Compatibility](https://docs.nvidia.com/deploy/cuda-compatibility/),
diff --git a/pkgs/development/cuda-modules/packages/cuda_compat.nix b/pkgs/development/cuda-modules/packages/cuda_compat.nix
index 0a2f5e0e7cd7..09f04f143322 100644
--- a/pkgs/development/cuda-modules/packages/cuda_compat.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_compat.nix
@@ -8,9 +8,9 @@ buildRedist {
   outputs = [ "out" ];
 
   autoPatchelfIgnoreMissingDeps = [
+    "libnvdla_runtime.so"
     "libnvrm_gpu.so"
     "libnvrm_mem.so"
-    "libnvdla_runtime.so"
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/cuda_nvprof.nix b/pkgs/development/cuda-modules/packages/cuda_nvprof.nix
index 202dfc389d34..2b8f1bbd379c 100644
--- a/pkgs/development/cuda-modules/packages/cuda_nvprof.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_nvprof.nix
@@ -1,8 +1,6 @@
 {
   buildRedist,
-  cuda_cudart,
   cuda_cupti,
-  lib,
 }:
 buildRedist {
   redistName = "cuda";
@@ -17,12 +15,11 @@ buildRedist {
   ];
 
   buildInputs = [
-    (lib.getOutput "stubs" cuda_cudart)
     cuda_cupti
   ];
 
-  extraAutoPatchelfLibs = [
-    "${lib.getOutput "stubs" cuda_cudart}/lib/stubs"
+  autoPatchelfIgnoreMissingDeps = [
+    "libcuda.so.1"
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index 8f3c0a30d893..b9fed9c551c0 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -1,8 +1,6 @@
 {
   buildRedist,
   cuda_cudart,
-  cuda_nvml_dev,
-  lib,
   libcublas,
   libcurand,
   libcusolver,
@@ -22,15 +20,14 @@ buildRedist {
 
   buildInputs = [
     cuda_cudart
-    (lib.getOutput "stubs" cuda_nvml_dev) # for libnvidia-ml.so
     libcublas
     libcurand
     libcusolver
     libcutensor
   ];
 
-  extraAutoPatchelfLibs = [
-    "${lib.getOutput "stubs" cuda_nvml_dev}/lib/stubs"
+  autoPatchelfIgnoreMissingDeps = [
+    "libnvidia-ml.so.1"
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/libcublasmp.nix b/pkgs/development/cuda-modules/packages/libcublasmp.nix
index 8c0b7a5482f9..cd77b6dcb56a 100644
--- a/pkgs/development/cuda-modules/packages/libcublasmp.nix
+++ b/pkgs/development/cuda-modules/packages/libcublasmp.nix
@@ -1,8 +1,6 @@
 {
   _cuda,
   buildRedist,
-  cuda_cudart,
-  lib,
   libcublas,
   libnvshmem,
   nccl,
@@ -21,14 +19,13 @@ buildRedist {
   # TODO: Looks like the minimum supported capability is 7.0 as of the latest:
   # https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html
   buildInputs = [
-    (lib.getOutput "stubs" cuda_cudart)
     libcublas
     libnvshmem
     nccl
   ];
 
-  extraAutoPatchelfLibs = [
-    "${lib.getOutput "stubs" cuda_cudart}/lib/stubs"
+  autoPatchelfIgnoreMissingDeps = [
+    "libcuda.so.1"
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/libcudla.nix b/pkgs/development/cuda-modules/packages/libcudla.nix
index 0c9f2da5492e..fc82b278786a 100644
--- a/pkgs/development/cuda-modules/packages/libcudla.nix
+++ b/pkgs/development/cuda-modules/packages/libcudla.nix
@@ -15,7 +15,7 @@ buildRedist {
     "stubs"
   ];
 
-  autoPatchelfIgnoreMissingDeps = lib.optionals backendStdenv.hasJetsonCudaCapability [
+  autoPatchelfIgnoreMissingDeps = [
     "libnvcudla.so"
   ];
 
diff --git a/pkgs/development/cuda-modules/packages/libcufile.nix b/pkgs/development/cuda-modules/packages/libcufile.nix
index 1d5fba212bec..c68303395213 100644
--- a/pkgs/development/cuda-modules/packages/libcufile.nix
+++ b/pkgs/development/cuda-modules/packages/libcufile.nix
@@ -1,7 +1,5 @@
 {
   buildRedist,
-  cuda_cudart,
-  lib,
   numactl,
   rdma-core,
 }:
@@ -20,13 +18,12 @@ buildRedist {
   allowFHSReferences = true;
 
   buildInputs = [
-    (lib.getOutput "stubs" cuda_cudart)
     numactl
     rdma-core
   ];
 
-  extraAutoPatchelfLibs = [
-    "${lib.getOutput "stubs" cuda_cudart}/lib/stubs"
+  autoPatchelfIgnoreMissingDeps = [
+    "libcuda.so.1"
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
index a172866713be..6173decdff4d 100644
--- a/pkgs/development/cuda-modules/packages/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_compute.nix
@@ -85,8 +85,8 @@ buildRedist {
   '';
 
   autoPatchelfIgnoreMissingDeps = [
-    "libnvidia-ml.so.1"
     "libcuda.so.1"
+    "libnvidia-ml.so.1"
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index d12cc2c7b3b2..1bf7392494ed 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -2,8 +2,6 @@
   backendStdenv,
   boost178,
   buildRedist,
-  cuda_cudart,
-  cuda_nvml_dev,
   e2fsprogs,
   gst_all_1,
   lib,
@@ -97,8 +95,6 @@ buildRedist {
     qt6.qtwebengine
     qt6.qtwayland
     boost178
-    (lib.getOutput "stubs" cuda_cudart)
-    (lib.getOutput "stubs" cuda_nvml_dev)
     e2fsprogs
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
@@ -132,9 +128,9 @@ buildRedist {
     patchelf --replace-needed libtiff.so.5 libtiff.so "''${!outputBin}/${hostDir}/Plugins/imageformats/libqtiff.so"
   '';
 
-  extraAutoPatchelfLibs = [
-    "${lib.getOutput "stubs" cuda_cudart}/lib/stubs"
-    "${lib.getOutput "stubs" cuda_nvml_dev}/lib/stubs"
+  autoPatchelfIgnoreMissingDeps = [
+    "libcuda.so.1"
+    "libnvidia-ml.so.1"
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 0a1192090e90..377d8d19ee2f 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -87,7 +87,7 @@ buildRedist (
         fi
       '';
 
-    autoPatchelfIgnoreMissingDeps = optionals hasJetsonCudaCapability [
+    autoPatchelfIgnoreMissingDeps = optionals libcudla.meta.available [
       "libnvdla_compiler.so"
     ];
 
