From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] cudaPackages.tensorrt: 10.16.1 -> 11.3.0
Date: Sun, 04 Oct 2026 14:24:44 +0000
Message-ID: <570160.patch.3d2634b2c7ed@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/3d2634b2c7eda6532e0ef548b16c65390483fa69
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TensorRT 11.3.0 is used everywhere it is available. It has no linux-sbsa build for CUDA 12 and dropped JetPack
support with 11.2.1, so Jetson devices and linux-sbsa with CUDA 12 remain on TensorRT 10.x.

The linux-sbsa build is built against CUDA 13.4 but works with CUDA 13.0 as well.

Packaging changes:
- The linux-sbsa release ships libnvdla_compiler.so, which depends on the L4T driver library libnvos.so.
- From 11.2.1, TensorRT ships CMake package configuration files; move them to lib/cmake so find_package locates
  them, rewrite them to use absolute paths to our outputs, and drop the import checks for the Windows libraries we
  remove.

Remove the unused 10.14.1 and 11.0.0 manifests.

Changelog: https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/tensorrt/README.md        |  4 ++
 .../manifests/tensorrt/redistrib_10.14.1.json | 36 -------------
 .../manifests/tensorrt/redistrib_11.0.0.json  | 37 -------------
 .../manifests/tensorrt/redistrib_11.3.0.json  | 36 +++++++++++++
 .../cuda-modules/packages/tensorrt.nix        | 32 +++++++++++
 pkgs/top-level/cuda-packages.nix              | 53 ++++++++++++++-----
 6 files changed, 112 insertions(+), 86 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.14.1.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.0.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.3.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
index 4710f1ff0a39..df64351c4b18 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
@@ -28,3 +28,7 @@ main: storePath: /nix/store/l2hq83ihj3bcm4z836cz2dw3ilkhwrpy-TensorRT-10.2.0.19.
 ```
 
 I set the `release_date` to the date of the corresponding release on their GitHub: <https://github.com/NVIDIA/TensorRT/releases>.
+
+TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2, so Jetson devices remain on
+TensorRT 10.x. The 11.x Linux SBSA tarballs are not listed in the GitHub README, but follow the same naming convention as
+the x86_64 tarballs, with `aarch64` in place of `x86_64` (e.g., `Linux-aarch64-cuda-13.4`).
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.14.1.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.14.1.json
deleted file mode 100644
index ed82ea2a666b..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_10.14.1.json
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-    "release_date": "2025-11-04",
-    "release_label": "10.14.1",
-    "release_product": "tensorrt",
-    "tensorrt": {
-        "name": "NVIDIA TensorRT",
-        "license": "TensorRT",
-        "version": "10.14.1.48",
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-             "cuda13": {
-                "md5": "f31d534daa41f517c8c5db8e0478119f",
-                "relative_path": "tensorrt/10.14.1/tars/TensorRT-10.14.1.48.Linux.aarch64-gnu.cuda-13.0.tar.gz",
-                "sha256": "3d3e438b49196a9b9ed5c5bc37ec24be9aa74d67d41db0f8fa54b4894aad748a",
-                "size": "5554126761"
-            }
-        },
-        "linux-x86_64": {
-            "cuda12": {
-                "md5": "d21dd1cb62518f81173150f7bda77311",
-                "relative_path": "tensorrt/10.14.1/tars/TensorRT-10.14.1.48.Linux.x86_64-gnu.cuda-12.9.tar.gz",
-                "sha256": "0daa7d5929c78edfbe86b474064d0f82d2064c475cc6be747c5101f1ccc37105",
-                "size": "7905642926"
-            },
-            "cuda13": {
-                "md5": "8ef547b7811197572294494551478214",
-                "relative_path": "tensorrt/10.14.1/tars/TensorRT-10.14.1.48.Linux.x86_64-gnu.cuda-13.0.tar.gz",
-                "sha256": "c74af67db57f1a0d7e66bb01ab93f1ecda5facac491ca76e680d832f1e035ce6",
-                "size": "7004299092"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.0.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.0.0.json
deleted file mode 100644
index baedba40c156..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.0.0.json
+++ /dev/null
@@ -1,37 +0,0 @@
-
-{
-    "release_date": "2026-05-26",
-    "release_label": "11.0.0",
-    "release_product": "tensorrt",
-    "tensorrt": {
-        "name": "NVIDIA TensorRT",
-        "license": "TensorRT",
-        "version": "11.0.0.114",
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-         "cuda13": {
-            "md5": "2e7da5837d01e2241417807c9b5a4c94",
-            "relative_path": "tensorrt/11.0.0/tars/TensorRT-Enterprise-11.0.0.114-Linux-aarch64-cuda-13.2-Release-external.tar.zst",
-            "sha256": "64dc3c9668f84f9765856aaa3a58d60e8eaca583d16027cce581b53ff11bf9da",
-            "size": "2488916774"
-          }
-        },
-        "linux-x86_64": {
-          "cuda12": {
-            "md5": "81645a39fd79679a4409c1030218f0e0",
-            "relative_path": "tensorrt/11.0.0/tars/TensorRT-Enterprise-11.0.0.114-Linux-x86_64-cuda-12.9-Release-external.tar.zst",
-            "sha256": "dc31c95dcadff91f57205ca82e0623f01912c0419d8b3154f5285ca4b76fbdac",
-            "size": "3454651633"
-          },
-          "cuda13": {
-            "md5": "7c82fb6cb93fad01dba05f9be3314f0d",
-            "relative_path": "tensorrt/11.0.0/tars/TensorRT-Enterprise-11.0.0.114-Linux-x86_64-cuda-13.2-Release-external.tar.zst",
-            "sha256": "ba9ce9c39da5b202bf1a3653002d66fa94e9dbfe5678a1f9fb4d931e6ba5c657",
-            "size": "3649471156"
-          }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.3.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.3.0.json
new file mode 100644
index 000000000000..cc7b020dfc67
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.3.0.json
@@ -0,0 +1,36 @@
+{
+    "release_date": "2026-09-22",
+    "release_label": "11.3.0",
+    "release_product": "tensorrt",
+    "tensorrt": {
+        "name": "NVIDIA TensorRT",
+        "license": "TensorRT",
+        "version": "11.3.0.99",
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "md5": "a523847064f8fa43e08cc94341d38b83",
+                "relative_path": "tensorrt/11.3.0/tars/TensorRT-Enterprise-11.3.0.99-Linux-aarch64-cuda-13.4-Release-external.tar.zst",
+                "sha256": "27a2f2f81b0ee637be5a3e4eb0895a16a286afcd691da15d001a2da41495028a",
+                "size": "2541388642"
+            }
+        },
+        "linux-x86_64": {
+            "cuda12": {
+                "md5": "340512337b405a794065311df3a71879",
+                "relative_path": "tensorrt/11.3.0/tars/TensorRT-Enterprise-11.3.0.99-Linux-x86_64-cuda-12.9-Release-external.tar.zst",
+                "sha256": "69df36d25030bc59793fb0994b749fa01cdc3179471cccaf9f9791b276a22b67",
+                "size": "3526438942"
+            },
+            "cuda13": {
+                "md5": "cf1e93ccaa7a9b6cb79e2f5e4456b31a",
+                "relative_path": "tensorrt/11.3.0/tars/TensorRT-Enterprise-11.3.0.99-Linux-x86_64-cuda-13.4-Release-external.tar.zst",
+                "sha256": "c383126a0e51e5962afac9caf97149a3c1908bf6b4e0ccc781a6eb6d984bf0c6",
+                "size": "3721239763"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index e1a3256083c1..53e50c86a76f 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -105,6 +105,12 @@ buildRedist (
       ]
       ++ optionals (tensorrtAtLeast "10.13.3") [
         "libcuda.so.1"
+      ]
+      # Some linux-sbsa releases of TensorRT 11 (e.g., 11.3.0, but not 11.1.0) ship libnvdla_compiler.so, which links
+      # against the L4T driver library libnvos.so. No other library in the release has a DT_NEEDED on it, and TensorRT
+      # 10.7 was the last release to support DLA.
+      ++ optionals (hostRedistSystem == "linux-sbsa" && tensorrtAtLeast "11.0.0") [
+        "libnvos.so"
       ];
 
     # Create a symlink for the Onnx header files in include/onnx
@@ -156,6 +162,32 @@ buildRedist (
       patchelf \
         "''${!outputBin:?}/bin/trtexec" \
         --add-needed libnvinfer_plugin.so.${majorVersion}
+    ''
+    # From 11.2.1, TensorRT ships CMake package configuration files in a top-level cmake directory, which
+    # find_package does not search on Unix, and which locate everything relative to the root of the archive.
+    + optionalString (tensorrtAtLeast "11.2.1") ''
+      nixLog "moving CMake package configuration files to ''${!outputDev:?}/lib/cmake/TensorRT-Enterprise"
+      mkdir -p "''${!outputDev:?}/lib/cmake"
+      mv --verbose "''${!outputDev:?}/cmake" "''${!outputDev:?}/lib/cmake/TensorRT-Enterprise"
+
+      nixLog "patching CMake package configuration files to use absolute paths to outputs"
+      for cmakeFile in "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-EnterpriseTargets*.cmake; do
+        substituteInPlace "$cmakeFile" \
+          --replace-quiet '${"$"}{_IMPORT_PREFIX}/bin' "''${!outputBin:?}/bin" \
+          --replace-quiet '${"$"}{_IMPORT_PREFIX}/include' "''${!outputInclude:?}/include" \
+          --replace-quiet '${"$"}{_IMPORT_PREFIX}/lib' "''${!outputLib:?}/lib"
+        if grep -q '${"$"}{_IMPORT_PREFIX}/' "$cmakeFile"; then
+          nixErrorLog "failed to patch all uses of _IMPORT_PREFIX in $cmakeFile"
+          exit 1
+        fi
+      done
+      unset -v cmakeFile
+    ''
+    # We remove the Windows libraries in postInstall; drop the checks CMake performs to ensure they exist.
+    + optionalString (tensorrtAtLeast "11.2.1") ''
+      nixLog "removing CMake import checks for Windows libraries"
+      sed -i '/_cmake_import_check_.*TRT::[A-Za-z_]*_win_/d' \
+        "''${!outputDev:?}"/lib/cmake/TensorRT-Enterprise/TensorRT-EnterpriseTargets-*.cmake
     '';
 
     # NOTE: Like cuDNN, NVIDIA offers forward compatibility within a major releases of CUDA.
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 032e919ab5d8..127968a08934 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -18,6 +18,8 @@ let
   #   - linux-sbsa (post-Orin Jetson and ARM) comes in second; NVIDIA dropped support for CUDA 12 with 10.13.2 (there is no
   #     10.13.1), so we use 10.13.0 for all CUDA 12 releases.
   #   - linux-aarch64 (pre-Thor Jetson) is historically least supported; we use the latest release available.
+  #   - TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2, so Jetson devices
+  #     remain on TensorRT 10.x.
   # - cudnn:
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 13 after 9.14.0 and for CUDA 12 after 9.20.0,
   #     so we keep 9.20.0 for Jetson with CUDA 12, 9.13.0 for pre-Thor Jetson with CUDA 13, and use the latest
@@ -50,7 +52,7 @@ let
         else if hostPlatform.isAarch64 then
           "10.13.0"
         else
-          "10.16.1";
+          "11.3.0";
     };
 
   cudaPackages_12_8 =
@@ -77,7 +79,7 @@ let
         else if hostPlatform.isAarch64 then
           "10.13.0"
         else
-          "10.16.1";
+          "11.3.0";
     };
 
   cudaPackages_12_9 =
@@ -104,7 +106,7 @@ let
         else if hostPlatform.isAarch64 then
           "10.13.0"
         else
-          "10.16.1";
+          "11.3.0";
     };
 
   # NOTE: Thor is supported from CUDA 13.0, so our check needs to capture whether pre-Thor devices were selected.
@@ -112,7 +114,7 @@ let
 
   cudaPackages_13_0 =
     let
-      inherit (cudaPackages_13_0.backendStdenv) requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_0.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -130,12 +132,17 @@ let
       nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
+          "10.7.0"
+        else if hasJetsonCudaCapability then
+          "10.16.1"
+        else
+          "11.3.0";
     };
 
   cudaPackages_13_1 =
     let
-      inherit (cudaPackages_13_1.backendStdenv) requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_1.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -153,12 +160,17 @@ let
       nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
+          "10.7.0"
+        else if hasJetsonCudaCapability then
+          "10.16.1"
+        else
+          "11.3.0";
     };
 
   cudaPackages_13_2 =
     let
-      inherit (cudaPackages_13_2.backendStdenv) requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_2.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -176,12 +188,17 @@ let
       nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
+          "10.7.0"
+        else if hasJetsonCudaCapability then
+          "10.16.1"
+        else
+          "11.3.0";
     };
 
   cudaPackages_13_3 =
     let
-      inherit (cudaPackages_13_3.backendStdenv) requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_3.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -199,12 +216,17 @@ let
       nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
+          "10.7.0"
+        else if hasJetsonCudaCapability then
+          "10.16.1"
+        else
+          "11.3.0";
     };
 
   cudaPackages_13_4 =
     let
-      inherit (cudaPackages_13_4.backendStdenv) requestedJetsonCudaCapabilities;
+      inherit (cudaPackages_13_4.backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
       cublasmp = "0.10.0";
@@ -222,7 +244,12 @@ let
       nvpl = "26.5";
       nvtiff = "0.8.0";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then
+          "10.7.0"
+        else if hasJetsonCudaCapability then
+          "10.16.1"
+        else
+          "11.3.0";
     };
 in
 {
