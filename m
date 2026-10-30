From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] cudaPackages_12_9.libcublas: 12.9.2.10 -> 12.9.3.13
Date: Fri, 30 Oct 2026 20:00:25 +0000
Message-ID: <581112.patch.8f275dcc3251@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/8f275dcc3251c5ca5bf575f88191b6e33eedde8f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuBLAS 12.9.3 is a standalone patch release for CUDA 12.9 Update 2,
which ships cuBLAS 12.9.2.10. It fixes GEMMs with beta != 0 that could
produce incorrect results under concurrent load on Hopper and Blackwell,
and split-K matmuls that could return incorrect output.

Changelog: https://docs.nvidia.com/cuda/cublas-patch-release-notes/

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cublas/redistrib_12.9.3.json    | 30 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  9 +++---
 2 files changed, 35 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_12.9.3.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_12.9.3.json b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_12.9.3.json
new file mode 100644
index 000000000000..668c2cc6cf39
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_12.9.3.json
@@ -0,0 +1,30 @@
+{
+    "release_date": "2026-10-29",
+    "release_label": "12.9.3",
+    "release_product": "cublas",
+    "libcublas": {
+        "name": "CUDA cuBLAS",
+        "license": "cuBLAS library",
+        "license_path": "libcublas/LICENSE.txt",
+        "version": "12.9.3.13",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-12.9.3.13_cuda12-archive.tar.xz",
+                "sha256": "4f36e3d1725e8d95a1e5dc2f52d311eecf32b33fb71ac1ec3bd895c4f7f5efe4",
+                "md5": "de11475821a309ebc1ce50540ae28dd5",
+                "size": "941492616"
+            }
+        },
+        "cuda_variant": [
+            "12"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-12.9.3.13_cuda12-archive.tar.xz",
+                "sha256": "b624095abf8d3e317682d2c190c62f65a866a56d0ae7446cd651475182233956",
+                "md5": "f5353b13834b1f7a815f66e0c3e03342",
+                "size": "942332760"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 4ce124770aab..1586ddc0ba2b 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -37,10 +37,10 @@ let
   #   with its CUDA release (same major and minor version); evaluation fails otherwise, so drop or update the pin when
   #   updating CUDA. libcublas uses it on every platform with a build: standalone releases have no linux-aarch64
   #   (pre-Thor Jetson) builds, so those use CUDA's. As of writing:
-  #   - CUDA 12.8 (cuBLAS 12.8.5.5), 13.2 (13.4.1.3), 13.3 (13.6.0.2), and 13.4 (13.8.0.4): standalone 12.8.5.7,
-  #     13.4.2.4, 13.6.2.16, and 13.8.2.12.
-  #   - CUDA 12.6, 12.9, 13.0, and 13.1: no newer standalone release (12.9.2.7 and 13.1.1.2 are older than CUDA's
-  #     12.9.2.10 and 13.1.1.3; 13.2.2.2 is the same as CUDA 13.1's).
+  #   - CUDA 12.8 (cuBLAS 12.8.5.5), 12.9 (12.9.2.10), 13.2 (13.4.1.3), 13.3 (13.6.0.2), and 13.4 (13.8.0.4): standalone
+  #     12.8.5.7, 12.9.3.13, 13.4.2.4, 13.6.2.16, and 13.8.2.12.
+  #   - CUDA 12.6, 13.0, and 13.1: no newer standalone release (13.1.1.2 is older than CUDA's 13.1.1.3; 13.2.2.2 is the
+  #     same as CUDA 13.1's).
   # - cublasdx (MathDx): 25.06.1 is the last release for CUDA 12, and 26.x requires CUDA 13.
   # - cudnn:
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
@@ -101,6 +101,7 @@ let
   };
 
   cudaPackages_12_9 = mkCudaPackages {
+    cublas = "12.9.3";
     cublasdx = "25.06.1";
     cublasmp = "0.10.0";
     cuda = "12.9.2";
