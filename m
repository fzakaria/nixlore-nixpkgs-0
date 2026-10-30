From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] cudaPackages_13_3.libcublas: 13.6.2.16 -> 13.6.3.23
Date: Fri, 30 Oct 2026 20:00:28 +0000
Message-ID: <581112.patch.758b4d9ba2d0@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/758b4d9ba2d0d753077c5eb3e602ed88975becd2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuBLAS 13.6.3 is a standalone patch release for CUDA 13.3 Update 1. It
fixes GEMMs with beta != 0 that could produce incorrect results under
concurrent load on Blackwell, incorrect results and deadlocks in
fixed-point emulation, and split-K matmuls that could return incorrect
output.

Changelog: https://docs.nvidia.com/cuda/cublas-patch-release-notes/

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cublas/redistrib_13.6.2.json    | 30 -------------------
 .../manifests/cublas/redistrib_13.6.3.json    | 30 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  4 +--
 3 files changed, 32 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.6.2.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.6.3.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.6.2.json b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.6.2.json
deleted file mode 100644
index 0f2188244cb0..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.6.2.json
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-    "release_date": "2026-09-08",
-    "release_label": "13.6.2",
-    "release_product": "cublas",
-    "libcublas": {
-        "name": "CUDA cuBLAS",
-        "license": "cuBLAS library",
-        "license_path": "libcublas/LICENSE.txt",
-        "version": "13.6.2.16",
-        "linux-x86_64": {
-            "cuda13": {
-                "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.6.2.16_cuda13-archive.tar.xz",
-                "sha256": "ba1b298674da2c1c850fcc0722108a100ad5f5dacfbcaf4b58d0633b5a4c66c6",
-                "md5": "9463efbb3fed6416fb77fa8a3f20834d",
-                "size": "817853184"
-            }
-        },
-        "cuda_variant": [
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda13": {
-                "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.6.2.16_cuda13-archive.tar.xz",
-                "sha256": "950f5d4ce75c26ff34b3c9d4157b30ab3fd4b06018d139c2868f8226b287dfdc",
-                "md5": "964a4400bd977017937409488e255b45",
-                "size": "1031550256"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.6.3.json b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.6.3.json
new file mode 100644
index 000000000000..43f0c4d7a73f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.6.3.json
@@ -0,0 +1,30 @@
+{
+    "release_date": "2026-10-27",
+    "release_label": "13.6.3",
+    "release_product": "cublas",
+    "libcublas": {
+        "name": "CUDA cuBLAS",
+        "license": "cuBLAS library",
+        "license_path": "libcublas/LICENSE.txt",
+        "version": "13.6.3.23",
+        "linux-x86_64": {
+            "cuda13": {
+                "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.6.3.23_cuda13-archive.tar.xz",
+                "sha256": "b2310a211a8aed0a26155d4d80f73d6e400e0ab5239c23b475a002a0d7b28581",
+                "md5": "f6c5e3fea3471cf3f6984f5a2ff82a57",
+                "size": "817648972"
+            }
+        },
+        "cuda_variant": [
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.6.3.23_cuda13-archive.tar.xz",
+                "sha256": "6500159d03fba57e5f8e0c2771fb613e7702f0f74583917f7eb4c50498a72ee6",
+                "md5": "a287494e1435e0b89e26b22daae40798",
+                "size": "1032025240"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 821859694329..8f03d107b6c1 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -38,7 +38,7 @@ let
   #   updating CUDA. libcublas uses it on every platform with a build: standalone releases have no linux-aarch64
   #   (pre-Thor Jetson) builds, so those use CUDA's. As of writing:
   #   - CUDA 12.8 (cuBLAS 12.8.5.5), 12.9 (12.9.2.10), 13.0 (13.1.1.3), 13.2 (13.4.1.3), 13.3 (13.6.0.2), and 13.4
-  #     (13.8.0.4): standalone 12.8.5.7, 12.9.3.13, 13.1.2.11, 13.4.3.11, 13.6.2.16, and 13.8.2.12.
+  #     (13.8.0.4): standalone 12.8.5.7, 12.9.3.13, 13.1.2.11, 13.4.3.11, 13.6.3.23, and 13.8.2.12.
   #   - CUDA 12.6 and 13.1: no newer standalone release (13.2.2.2 is the same as CUDA 13.1's).
   # - cublasdx (MathDx): 25.06.1 is the last release for CUDA 12, and 26.x requires CUDA 13.
   # - cudnn:
@@ -181,7 +181,7 @@ let
   };
 
   cudaPackages_13_3 = mkCudaPackages {
-    cublas = "13.6.2";
+    cublas = "13.6.3";
     cublasdx = "26.06.1";
     cublasmp = "0.10.0";
     cuda = "13.3.1";
