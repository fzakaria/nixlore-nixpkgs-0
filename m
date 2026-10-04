From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] cudaPackages.tensorrt: add 11.1.0 and use it for Jetson with CUDA 13.2 and newer
Date: Sun, 04 Oct 2026 14:25:05 +0000
Message-ID: <570160.patch.b227c7566a6d@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/b227c7566a6dda104462f10d9223fcbca74acdd0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TensorRT 11.1.0 is the latest release which supports Jetson Orin and Thor
(JetPack 7.2 with CUDA 13.2 and newer); JetPack support was dropped with
11.2.1.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/tensorrt/README.md        |  9 ++-
 .../manifests/tensorrt/redistrib_11.1.0.json  | 21 +++++++
 .../packages/tensorrt-samples/package.nix     |  4 ++
 .../packages/tensorrt-samples/passthru.nix    |  1 +
 .../cuda-modules/packages/tensorrt.nix        |  2 +
 pkgs/top-level/cuda-packages.nix              | 62 +++++--------------
 6 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.1.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
index df64351c4b18..d9019a1d49ff 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
@@ -29,6 +29,9 @@ main: storePath: /nix/store/l2hq83ihj3bcm4z836cz2dw3ilkhwrpy-TensorRT-10.2.0.19.
 
 I set the `release_date` to the date of the corresponding release on their GitHub: <https://github.com/NVIDIA/TensorRT/releases>.
 
-TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2, so Jetson devices remain on
-TensorRT 10.x. The 11.x Linux SBSA tarballs are not listed in the GitHub README, but follow the same naming convention as
-the x86_64 tarballs, with `aarch64` in place of `x86_64` (e.g., `Linux-aarch64-cuda-13.4`).
+TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2.1. 11.1.0 is the latest release
+which supports Jetson Orin and Thor (with CUDA 13.2 Update 1 and later); NVIDIA provides only a linux-sbsa build made
+with CUDA 13.3 for it, which the support matrix lists for both Linux SBSA (CUDA 13.3) and JetPack (CUDA 13.2).
+
+The 11.x Linux SBSA tarballs are not listed in the GitHub README, but follow the same naming convention as the x86_64
+tarballs, with `aarch64` in place of `x86_64` (e.g., `Linux-aarch64-cuda-13.4`).
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.1.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.1.0.json
new file mode 100644
index 000000000000..cef8e2d0841b
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.1.0.json
@@ -0,0 +1,21 @@
+{
+    "release_date": "2026-06-24",
+    "release_label": "11.1.0",
+    "release_product": "tensorrt",
+    "tensorrt": {
+        "name": "NVIDIA TensorRT",
+        "license": "TensorRT",
+        "version": "11.1.0.106",
+        "cuda_variant": [
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "md5": "4e5ac7771db0e4f880790e6fa9c747b2",
+                "relative_path": "tensorrt/11.1.0/tars/TensorRT-Enterprise-11.1.0.106-Linux-aarch64-cuda-13.3-Release-external.tar.zst",
+                "sha256": "8c9ebf783a23126c9fba9b9cc45321ac2a105abfb969421a1badbc6500d14592",
+                "size": "2495920692"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
index 99cae6bd7036..247492ece54c 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
@@ -127,6 +127,10 @@ backendStdenv.mkDerivation (finalAttrs: {
         tag = "v11.0";
         hash = "sha256-xbGMxCSDTixR0fOoOABWyEVE4S9x031L3i5KQwPu24Y=";
       };
+      "11.1.0" = {
+        tag = "v11.1";
+        hash = "sha256-b+vpN/LTTbE1N/qQ/+1u78YmaVf6vvbg1XtFjQJkwTs=";
+      };
       "11.3.0" = {
         tag = "v11.3";
         hash = "sha256-U52/Pyd+94taV+yhfxseUdyY5lLwOcxBPIwDatjr6gs=";
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index 3cde92f8b2a2..878f1f9713eb 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -36,6 +36,7 @@ in
           "10.14.1" = sample-data_10_14_1;
           "10.16.1" = sample-data_10_14_1; # Release 10.16 is missing sample data
           "11.0.0" = sample-data_11_0_0;
+          "11.1.0" = sample-data_11_0_0;
           "11.3.0" = sample-data_11_0_0; # Releases 11.1 through 11.3 are missing sample data
         }
     );
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index ee9083cacc43..560a2ca68d4b 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -195,6 +195,8 @@ buildRedist (
     # stating that it is compatible with CUDA 13.x; we have tested it with CUDA 13.0 and 13.4.
     # NOTE: The support matrix lists only CUDA 13.2 Update 1 for the linux-sbsa and JetPack release of 10.16.1, which
     # supports Jetson Orin (8.7) and Thor (11.0).
+    # NOTE: The support matrix lists CUDA 13.3 for the linux-sbsa release of 11.1.0 (built with CUDA 13.3) and CUDA 13.2
+    # for its JetPack release, which uses the same archive and supports Jetson Orin (8.7) and Thor (11.0).
     # https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/support-matrix.html
     platformAssertions = [
       {
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 6ca5d267fe3a..0875dfee524d 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -15,11 +15,12 @@ let
   # The manifests are largely the same except for:
   # - TensorRT:
   #   - linux-x86_64 is generally the best supported and can use the latest release
-  #   - linux-sbsa (post-Orin Jetson and ARM) comes in second; NVIDIA dropped support for CUDA 12 with 10.13.2 (there is no
-  #     10.13.1), so we use 10.13.0 for all CUDA 12 releases.
+  #   - linux-sbsa (server ARM, Jetson Thor, and Jetson Orin from CUDA 13.2) comes in second; NVIDIA dropped support for
+  #     CUDA 12 with 10.13.2 (there is no 10.13.1), so we use 10.13.0 for all CUDA 12 releases.
   #   - linux-aarch64 (pre-Thor Jetson) is historically least supported; we use the latest release available.
-  #   - TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2, so Jetson devices
-  #     remain on TensorRT 10.x.
+  #   - TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2.1, so Jetson devices use
+  #     TensorRT 10.x with CUDA 12 and CUDA 13.0 and 13.1, and TensorRT 11.1.0 (which supports Orin and Thor with
+  #     CUDA 13.2 and later) with CUDA 13.2 and later.
   # - cudnn:
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
   #     CUDA 12, and use the latest release everywhere else.
@@ -110,12 +111,9 @@ let
           "11.3.0";
     };
 
-  # NOTE: Thor is supported from CUDA 13.0, so our check needs to capture whether pre-Thor devices were selected.
-  hasPreThorJetsonCudaCapability = lib.any (lib.flip lib.versionOlder "10.1");
-
   cudaPackages_13_0 =
     let
-      inherit (cudaPackages_13_0.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_0.backendStdenv) hasJetsonCudaCapability;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -131,18 +129,12 @@ let
       nvjpeg2000 = "0.11.0";
       nvpl = "26.5";
       nvtiff = "0.8.0";
-      tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
-          "10.7.0"
-        else if hasJetsonCudaCapability then
-          "10.16.1"
-        else
-          "11.3.0";
+      tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.3.0";
     };
 
   cudaPackages_13_1 =
     let
-      inherit (cudaPackages_13_1.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_1.backendStdenv) hasJetsonCudaCapability;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -158,18 +150,12 @@ let
       nvjpeg2000 = "0.11.0";
       nvpl = "26.5";
       nvtiff = "0.8.0";
-      tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
-          "10.7.0"
-        else if hasJetsonCudaCapability then
-          "10.16.1"
-        else
-          "11.3.0";
+      tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.3.0";
     };
 
   cudaPackages_13_2 =
     let
-      inherit (cudaPackages_13_2.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_2.backendStdenv) hasJetsonCudaCapability;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -185,18 +171,12 @@ let
       nvjpeg2000 = "0.11.0";
       nvpl = "26.5";
       nvtiff = "0.8.0";
-      tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
-          "10.7.0"
-        else if hasJetsonCudaCapability then
-          "10.16.1"
-        else
-          "11.3.0";
+      tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.3.0";
     };
 
   cudaPackages_13_3 =
     let
-      inherit (cudaPackages_13_3.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_3.backendStdenv) hasJetsonCudaCapability;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -212,18 +192,12 @@ let
       nvjpeg2000 = "0.11.0";
       nvpl = "26.5";
       nvtiff = "0.8.0";
-      tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
-          "10.7.0"
-        else if hasJetsonCudaCapability then
-          "10.16.1"
-        else
-          "11.3.0";
+      tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.3.0";
     };
 
   cudaPackages_13_4 =
     let
-      inherit (cudaPackages_13_4.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_4.backendStdenv) hasJetsonCudaCapability;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -239,13 +213,7 @@ let
       nvjpeg2000 = "0.11.0";
       nvpl = "26.5";
       nvtiff = "0.8.0";
-      tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
-          "10.7.0"
-        else if hasJetsonCudaCapability then
-          "10.16.1"
-        else
-          "11.3.0";
+      tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.3.0";
     };
 in
 {
