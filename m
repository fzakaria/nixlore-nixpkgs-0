From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] cudaPackages_13_0.libcublas: 13.1.1.3 -> 13.1.2.11
Date: Fri, 30 Oct 2026 20:00:26 +0000
Message-ID: <581112.patch.5041e9350577@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/5041e9350577a7cbcf939bd8b959a8b2bdf3499b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuBLAS 13.1.2 is a standalone patch release for CUDA 13.0 Update 3,
which ships cuBLAS 13.1.1.3. It fixes GEMMs with beta != 0 that could
produce incorrect results under concurrent load on Hopper and Blackwell,
incorrect results and deadlocks in fixed-point emulation, and an integer
overflow in emulated complex FP64 matrix multiplication.

Changelog: https://docs.nvidia.com/cuda/cublas-patch-release-notes/

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cublas/redistrib_13.1.2.json    | 30 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |  8 ++---
 2 files changed, 34 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.1.2.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.1.2.json b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.1.2.json
new file mode 100644
index 000000000000..277935794d9d
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.1.2.json
@@ -0,0 +1,30 @@
+{
+    "release_date": "2026-10-29",
+    "release_label": "13.1.2",
+    "release_product": "cublas",
+    "libcublas": {
+        "name": "CUDA cuBLAS",
+        "license": "cuBLAS library",
+        "license_path": "libcublas/LICENSE.txt",
+        "version": "13.1.2.11",
+        "linux-x86_64": {
+            "cuda13": {
+                "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.1.2.11_cuda13-archive.tar.xz",
+                "sha256": "e6b5492382a6ceceb9f305791f60a5fb3b00d860574954375ecf228a04aa15e0",
+                "md5": "977959e44254cfb41a582badd35cfe83",
+                "size": "838913380"
+            }
+        },
+        "cuda_variant": [
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda13": {
+                "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.1.2.11_cuda13-archive.tar.xz",
+                "sha256": "5a6adaf7215e1d02f498cd358c082ed842841a2e041f049fbf5af7794a42fa97",
+                "md5": "d31010ed33b6137dabc6376347f27697",
+                "size": "1083886332"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 1586ddc0ba2b..52f819a4bdd9 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -37,10 +37,9 @@ let
   #   with its CUDA release (same major and minor version); evaluation fails otherwise, so drop or update the pin when
   #   updating CUDA. libcublas uses it on every platform with a build: standalone releases have no linux-aarch64
   #   (pre-Thor Jetson) builds, so those use CUDA's. As of writing:
-  #   - CUDA 12.8 (cuBLAS 12.8.5.5), 12.9 (12.9.2.10), 13.2 (13.4.1.3), 13.3 (13.6.0.2), and 13.4 (13.8.0.4): standalone
-  #     12.8.5.7, 12.9.3.13, 13.4.2.4, 13.6.2.16, and 13.8.2.12.
-  #   - CUDA 12.6, 13.0, and 13.1: no newer standalone release (13.1.1.2 is older than CUDA's 13.1.1.3; 13.2.2.2 is the
-  #     same as CUDA 13.1's).
+  #   - CUDA 12.8 (cuBLAS 12.8.5.5), 12.9 (12.9.2.10), 13.0 (13.1.1.3), 13.2 (13.4.1.3), 13.3 (13.6.0.2), and 13.4
+  #     (13.8.0.4): standalone 12.8.5.7, 12.9.3.13, 13.1.2.11, 13.4.2.4, 13.6.2.16, and 13.8.2.12.
+  #   - CUDA 12.6 and 13.1: no newer standalone release (13.2.2.2 is the same as CUDA 13.1's).
   # - cublasdx (MathDx): 25.06.1 is the last release for CUDA 12, and 26.x requires CUDA 13.
   # - cudnn:
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
@@ -126,6 +125,7 @@ let
   };
 
   cudaPackages_13_0 = mkCudaPackages {
+    cublas = "13.1.2";
     cublasdx = "26.06.1";
     cublasmp = "0.10.0";
     cuda = "13.0.3";
