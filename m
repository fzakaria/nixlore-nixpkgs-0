From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] cudaPackages_13_2.libcublas: 13.4.2.4 -> 13.4.3.11
Date: Fri, 30 Oct 2026 20:00:27 +0000
Message-ID: <581112.patch.ecf968949177@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/ecf968949177e65fafee152bda6fa72b28bdf2dc
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuBLAS 13.4.3 is a standalone patch release for CUDA 13.2 Update 2. It
fixes GEMMs with beta != 0 that could produce incorrect results under
concurrent load on Blackwell, incorrect results and deadlocks in
fixed-point emulation, and split-K matmuls that could return incorrect
output.

Changelog: https://docs.nvidia.com/cuda/cublas-patch-release-notes/

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cublas/redistrib_13.4.2.json    | 30 -------------------
 .../manifests/cublas/redistrib_13.4.3.json    | 30 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  4 +--
 3 files changed, 32 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.4.2.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.4.3.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.4.2.json b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.4.2.json
deleted file mode 100644
index a9349389debf..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.4.2.json
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-    "release_date": "2026-09-14",
-    "release_label": "13.4.2",
-    "release_product": "cublas",
-    "libcublas": {
-        "name": "CUDA cuBLAS",
-        "license": "cuBLAS library",
-        "license_path": "libcublas/LICENSE.txt",
-        "version": "13.4.2.4",
-        "linux-x86_64": {
-            "cuda13": {
-                "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.4.2.4_cuda13-archive.tar.xz",
-                "sha256": "3c5a8468991b97630fe29bd04f9a781f69aef4f376d4cbfe90217b0203edf287",
-                "md5": "e60a359a526db09e63e9ea6617093f47",
-                "size": "807967936"
-            }
-        },
-        "cuda_variant": [
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda13": {
-                "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.4.2.4_cuda13-archive.tar.xz",
-                "sha256": "1dba1433fc7a7aee714e0ebf4e1737a175a6341225b7352da07c15419ebefe8e",
-                "md5": "3229659314ae6d7b0c48cfd1d3f7015f",
-                "size": "1021627464"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.4.3.json b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.4.3.json
new file mode 100644
index 000000000000..3e6a7d95cd90
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.4.3.json
@@ -0,0 +1,30 @@
+{
+    "release_date": "2026-10-27",
+    "release_label": "13.4.3",
+    "release_product": "cublas",
+    "libcublas": {
+        "name": "CUDA cuBLAS",
+        "license": "cuBLAS library",
+        "license_path": "libcublas/LICENSE.txt",
+        "version": "13.4.3.11",
+        "linux-x86_64": {
+            "cuda13": {
+                "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.4.3.11_cuda13-archive.tar.xz",
+                "sha256": "89de8ba68badcb995cd18cb9247f3ed179a6f7f6739b7cdbd90ae4d7f7202c57",
+                "md5": "38d2e0d91eb51484813c26ba5aae6919",
+                "size": "807792224"
+            }
+        },
+        "cuda_variant": [
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.4.3.11_cuda13-archive.tar.xz",
+                "sha256": "4715853897c98e5c0a1ecdeabaa6740258e1c32e6571542daf400ceeaf5f823e",
+                "md5": "7aab559b98ffe3103d09803239d51b87",
+                "size": "1021805964"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 52f819a4bdd9..821859694329 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -38,7 +38,7 @@ let
   #   updating CUDA. libcublas uses it on every platform with a build: standalone releases have no linux-aarch64
   #   (pre-Thor Jetson) builds, so those use CUDA's. As of writing:
   #   - CUDA 12.8 (cuBLAS 12.8.5.5), 12.9 (12.9.2.10), 13.0 (13.1.1.3), 13.2 (13.4.1.3), 13.3 (13.6.0.2), and 13.4
-  #     (13.8.0.4): standalone 12.8.5.7, 12.9.3.13, 13.1.2.11, 13.4.2.4, 13.6.2.16, and 13.8.2.12.
+  #     (13.8.0.4): standalone 12.8.5.7, 12.9.3.13, 13.1.2.11, 13.4.3.11, 13.6.2.16, and 13.8.2.12.
   #   - CUDA 12.6 and 13.1: no newer standalone release (13.2.2.2 is the same as CUDA 13.1's).
   # - cublasdx (MathDx): 25.06.1 is the last release for CUDA 12, and 26.x requires CUDA 13.
   # - cudnn:
@@ -162,7 +162,7 @@ let
   };
 
   cudaPackages_13_2 = mkCudaPackages {
-    cublas = "13.4.2";
+    cublas = "13.4.3";
     cublasdx = "26.06.1";
     cublasmp = "0.10.0";
     cuda = "13.2.2";
