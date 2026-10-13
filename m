From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.tensorrt: 11.3.0 -> 11.4.0
Date: Tue, 13 Oct 2026 16:34:43 +0000
Message-ID: <573654.patch.ac4fe12ea614@nixpkgs.nixlore.dev>
In-Reply-To: <573654@nixpkgs.nixlore.dev>
References: <573654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573654/commits/ac4fe12ea614d539003b8eba3e9b4d96567273ca
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TensorRT 11.4.0.106 ships the same Linux archives as 11.3.0: linux-x86_64 for CUDA 12.9 and 13.4, and linux-sbsa for
CUDA 13.4. Unlike 11.3.0's, the linux-sbsa archive's libnvdla_compiler.so no longer links against the L4T-only
libnvos.so; no remaining TensorRT 11 release needs it (11.1.0 doesn't ship libnvdla_compiler.so), so drop libnvos.so
from autoPatchelfIgnoreMissingDeps. Jetson devices and linux-sbsa with CUDA 12 stay on TensorRT 10.x and 11.1.0.

The 11.4 release has no sample data, so tensorrt-samples keeps using the 11.0 data.

Remove the now-unused 11.3.0 manifest.

Changelog: https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes-11/11.4.0.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/tensorrt/redistrib_11.3.0.json  | 36 -------------------
 .../manifests/tensorrt/redistrib_11.4.0.json  | 36 +++++++++++++++++++
 .../packages/tensorrt-samples/package.nix     |  4 +++
 .../packages/tensorrt-samples/passthru.nix    |  3 +-
 .../cuda-modules/packages/tensorrt.nix        | 10 ++----
 pkgs/top-level/cuda-packages.nix              | 16 ++++-----
 6 files changed, 52 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.3.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.4.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.3.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.3.0.json
deleted file mode 100644
index cc7b020dfc67..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.3.0.json
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-    "release_date": "2026-09-22",
-    "release_label": "11.3.0",
-    "release_product": "tensorrt",
-    "tensorrt": {
-        "name": "NVIDIA TensorRT",
-        "license": "TensorRT",
-        "version": "11.3.0.99",
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda13": {
-                "md5": "a523847064f8fa43e08cc94341d38b83",
-                "relative_path": "tensorrt/11.3.0/tars/TensorRT-Enterprise-11.3.0.99-Linux-aarch64-cuda-13.4-Release-external.tar.zst",
-                "sha256": "27a2f2f81b0ee637be5a3e4eb0895a16a286afcd691da15d001a2da41495028a",
-                "size": "2541388642"
-            }
-        },
-        "linux-x86_64": {
-            "cuda12": {
-                "md5": "340512337b405a794065311df3a71879",
-                "relative_path": "tensorrt/11.3.0/tars/TensorRT-Enterprise-11.3.0.99-Linux-x86_64-cuda-12.9-Release-external.tar.zst",
-                "sha256": "69df36d25030bc59793fb0994b749fa01cdc3179471cccaf9f9791b276a22b67",
-                "size": "3526438942"
-            },
-            "cuda13": {
-                "md5": "cf1e93ccaa7a9b6cb79e2f5e4456b31a",
-                "relative_path": "tensorrt/11.3.0/tars/TensorRT-Enterprise-11.3.0.99-Linux-x86_64-cuda-13.4-Release-external.tar.zst",
-                "sha256": "c383126a0e51e5962afac9caf97149a3c1908bf6b4e0ccc781a6eb6d984bf0c6",
-                "size": "3721239763"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.4.0.json b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.4.0.json
new file mode 100644
index 000000000000..ee7069dcde7a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/redistrib_11.4.0.json
@@ -0,0 +1,36 @@
+{
+    "release_date": "2026-10-09",
+    "release_label": "11.4.0",
+    "release_product": "tensorrt",
+    "tensorrt": {
+        "name": "NVIDIA TensorRT",
+        "license": "TensorRT",
+        "version": "11.4.0.106",
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "md5": "3efe9e2b481ec80f4fb88843d712ba9b",
+                "relative_path": "tensorrt/11.4.0/tars/TensorRT-Enterprise-11.4.0.106-Linux-aarch64-cuda-13.4-Release-external.tar.zst",
+                "sha256": "00c1b478555df9830bdc72a950b4d8b482715e691ac3627e66b66f7b6a712077",
+                "size": "2548754965"
+            }
+        },
+        "linux-x86_64": {
+            "cuda12": {
+                "md5": "f89f3e6f61b5bee4add9db00dc65a774",
+                "relative_path": "tensorrt/11.4.0/tars/TensorRT-Enterprise-11.4.0.106-Linux-x86_64-cuda-12.9-Release-external.tar.zst",
+                "sha256": "6588d211dec2f254b1fc78cce581aadcf4ff29ecbbee770e16085ace93b57a60",
+                "size": "3527796143"
+            },
+            "cuda13": {
+                "md5": "eadb6e821c3c1cdf8b29258419be8376",
+                "relative_path": "tensorrt/11.4.0/tars/TensorRT-Enterprise-11.4.0.106-Linux-x86_64-cuda-13.4-Release-external.tar.zst",
+                "sha256": "c67c87674cbe7b2337d1c30cb16d48686ab79ecb11bf08cb764b71f4f2bb711b",
+                "size": "3725547403"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
index 247492ece54c..8acf63f40acf 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
@@ -135,6 +135,10 @@ backendStdenv.mkDerivation (finalAttrs: {
         tag = "v11.3";
         hash = "sha256-U52/Pyd+94taV+yhfxseUdyY5lLwOcxBPIwDatjr6gs=";
       };
+      "11.4.0" = {
+        tag = "v11.4";
+        hash = "sha256-zSV5taL+LmPWNkY4ZKX2wQvJi+Ogo0lrElLTN48BDxc=";
+      };
     }
   );
 
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index 878f1f9713eb..73fda1a7a9b7 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -37,7 +37,8 @@ in
           "10.16.1" = sample-data_10_14_1; # Release 10.16 is missing sample data
           "11.0.0" = sample-data_11_0_0;
           "11.1.0" = sample-data_11_0_0;
-          "11.3.0" = sample-data_11_0_0; # Releases 11.1 through 11.3 are missing sample data
+          "11.3.0" = sample-data_11_0_0;
+          "11.4.0" = sample-data_11_0_0; # Releases 11.1 through 11.4 are missing sample data
         }
     );
 
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 560a2ca68d4b..0ffb50e6aeaa 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -105,12 +105,6 @@ buildRedist (
       ]
       ++ optionals (tensorrtAtLeast "10.13.3") [
         "libcuda.so.1"
-      ]
-      # Some linux-sbsa releases of TensorRT 11 (e.g., 11.3.0, but not 11.1.0) ship libnvdla_compiler.so, which links
-      # against the L4T driver library libnvos.so. No other library in the release has a DT_NEEDED on it, and TensorRT
-      # 10.7 was the last release to support DLA.
-      ++ optionals (hostRedistSystem == "linux-sbsa" && tensorrtAtLeast "11.0.0") [
-        "libnvos.so"
       ];
 
     # Create a symlink for the Onnx header files in include/onnx
@@ -191,8 +185,8 @@ buildRedist (
     '';
 
     # NOTE: Like cuDNN, NVIDIA offers forward compatibility within a major releases of CUDA.
-    # NOTE: The support matrix lists only CUDA 13.4 for the linux-sbsa release of 11.3.0 (built with CUDA 13.4), while
-    # stating that it is compatible with CUDA 13.x; we have tested it with CUDA 13.0 and 13.4.
+    # NOTE: The support matrix lists only CUDA 13.4 Update 1 for the linux-sbsa release of 11.4.0 (built with CUDA 13.4
+    # Update 1), while stating that its packages require CUDA 13.x; we have tested it with CUDA 13.0 and 13.4.
     # NOTE: The support matrix lists only CUDA 13.2 Update 1 for the linux-sbsa and JetPack release of 10.16.1, which
     # supports Jetson Orin (8.7) and Thor (11.0).
     # NOTE: The support matrix lists CUDA 13.3 for the linux-sbsa release of 11.1.0 (built with CUDA 13.3) and CUDA 13.2
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 70a88ff5c547..f106043bc24a 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -62,7 +62,7 @@ let
       else if hostPlatform.isAarch64 then
         "10.13.0"
       else
-        "11.3.0";
+        "11.4.0";
   };
 
   cudaPackages_12_8 = mkCudaPackages {
@@ -85,7 +85,7 @@ let
       else if hostPlatform.isAarch64 then
         "10.13.0"
       else
-        "11.3.0";
+        "11.4.0";
   };
 
   cudaPackages_12_9 = mkCudaPackages {
@@ -108,7 +108,7 @@ let
       else if hostPlatform.isAarch64 then
         "10.13.0"
       else
-        "11.3.0";
+        "11.4.0";
   };
 
   cudaPackages_13_0 = mkCudaPackages {
@@ -125,7 +125,7 @@ let
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
-    tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.3.0";
+    tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
   };
 
   cudaPackages_13_1 = mkCudaPackages {
@@ -142,7 +142,7 @@ let
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
-    tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.3.0";
+    tensorrt = if hasJetsonCudaCapability then "10.16.1" else "11.4.0";
   };
 
   cudaPackages_13_2 = mkCudaPackages {
@@ -159,7 +159,7 @@ let
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
-    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.3.0";
+    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
 
   cudaPackages_13_3 = mkCudaPackages {
@@ -176,7 +176,7 @@ let
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
-    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.3.0";
+    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
 
   cudaPackages_13_4 = mkCudaPackages {
@@ -193,7 +193,7 @@ let
     nvjpeg2000 = "0.11.0";
     nvpl = "26.5";
     nvtiff = "0.8.0";
-    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.3.0";
+    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.4.0";
   };
 in
 {
