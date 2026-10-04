From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/35] cudaPackages.libcusolvermp: 0.8.0 -> 0.9.1
Date: Sun, 04 Oct 2026 14:24:34 +0000
Message-ID: <570160.patch.76e98052f68b@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/76e98052f68b31a48fc5722bd2c92cafeb941658
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuSOLVERMp links against cuBLASMp from 0.9.0 and requires cuBLASMp 0.9.1 or newer.

Changelog: https://docs.nvidia.com/cuda/cusolvermp/release_notes/index.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/cusolvermp/README.md      |  2 +
 .../manifests/cusolvermp/redistrib_0.8.0.json | 43 -------------------
 .../manifests/cusolvermp/redistrib_0.9.1.json | 43 +++++++++++++++++++
 .../cuda-modules/packages/libcusolvermp.nix   |  3 ++
 pkgs/top-level/cuda-packages.nix              | 16 +++----
 5 files changed, 56 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.8.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.9.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/README.md
index a142f245fe06..38341a121bb4 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/README.md
@@ -3,3 +3,5 @@
 Link: <https://developer.download.nvidia.com/compute/cusolvermp/redist/>
 
 Requirements: <https://docs.nvidia.com/cuda/cusolvermp/getting_started/index.html#hardware-and-software-requirements>
+
+NOTE: 0.9.0 and later link against cuBLASMp and require cuBLASMp 0.9.1 or newer.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.8.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.8.0.json
deleted file mode 100644
index a818a170b2b1..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.8.0.json
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-    "release_date": "2026-04-13",
-    "release_label": "0.8.0",
-    "release_product": "cusolvermp",
-    "libcusolvermp": {
-        "name": "NVIDIA libcusolvermp library",
-        "license": "libcusolvermp library",
-        "license_path": "libcusolvermp/LICENSE.txt",
-        "version": "0.8.0.3126",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.8.0.3126_cuda12-archive.tar.xz",
-                "sha256": "3215039d5e5ab2a2c47b53e15f0dbc2341bd757a747e5400a049008a3dd65883",
-                "md5": "abb3954160ce2318afbd7dc2fb4fd6fb",
-                "size": "10575328"
-            },
-            "cuda13": {
-                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.8.0.3126_cuda13-archive.tar.xz",
-                "sha256": "9cc471e19cd1593bc5dd95dca3cd0b444c1bb206293550f15e3b3a202d3441f5",
-                "md5": "d9935bc5ad617078a57f80aadd30215b",
-                "size": "10829960"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.8.0.3126_cuda12-archive.tar.xz",
-                "sha256": "e84a24fd6448e97a1d8574bda190aa623c24bddb088f5aab1ab7aecda6297e3f",
-                "md5": "09659b0cac2a50e5cdf541563da65ace",
-                "size": "9736672"
-            },
-            "cuda13": {
-                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.8.0.3126_cuda13-archive.tar.xz",
-                "sha256": "100fa8918b609bf1beb194526a45994b56dde662659dfbc98e183df97be1217f",
-                "md5": "625bc54b050c68c02dd28bff68bfb252",
-                "size": "10690004"
-            }
-        }
-    }
-}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.9.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.9.1.json
new file mode 100644
index 000000000000..8e14a5a0f0ea
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusolvermp/redistrib_0.9.1.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2026-08-11",
+    "release_label": "0.9.1",
+    "release_product": "cusolvermp",
+    "libcusolvermp": {
+        "name": "NVIDIA libcusolvermp library",
+        "license": "libcusolvermp library",
+        "license_path": "libcusolvermp/LICENSE.txt",
+        "version": "0.9.1.9318",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.9.1.9318_cuda12-archive.tar.xz",
+                "sha256": "aacb2a901ea5987aba8ccc77525dedbec7704319c8de407895efd4e351b219aa",
+                "md5": "4b42f4c86b011ccb641b89f27fa1ab47",
+                "size": "9524224"
+            },
+            "cuda13": {
+                "relative_path": "libcusolvermp/linux-x86_64/libcusolvermp-linux-x86_64-0.9.1.9318_cuda13-archive.tar.xz",
+                "sha256": "e07c06389b760d9f516c1418dfb03569c1c4b2545f72ffd94321f126666ddda9",
+                "md5": "29ede1e1da71612099293e7b8b6d3223",
+                "size": "9998440"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.9.1.9318_cuda12-archive.tar.xz",
+                "sha256": "f1456c2995949523b1746be8e1e094ed6fd4ff833985e721a33c8b46de672b4a",
+                "md5": "d4a480cc1ad6b90993561918dbab5e0b",
+                "size": "10158972"
+            },
+            "cuda13": {
+                "relative_path": "libcusolvermp/linux-sbsa/libcusolvermp-linux-sbsa-0.9.1.9318_cuda13-archive.tar.xz",
+                "sha256": "d25ff1dfbb667d039cc4a2d98641923339e8e95866f36847d11e347978ec08c3",
+                "md5": "b2636bb55325b2259ab40795a92203f3",
+                "size": "10513436"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/libcusolvermp.nix b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
index 8ece258a3ba1..b35aa88a71ae 100644
--- a/pkgs/development/cuda-modules/packages/libcusolvermp.nix
+++ b/pkgs/development/cuda-modules/packages/libcusolvermp.nix
@@ -3,6 +3,7 @@
   buildRedist,
   cuda_cudart,
   libcublas,
+  libcublasmp,
   libcusolver,
   nccl,
 }:
@@ -20,6 +21,8 @@ buildRedist {
   buildInputs = [
     cuda_cudart
     libcublas
+    # cuSOLVERMp links against cuBLASMp from 0.9.0.
+    libcublasmp
     libcusolver
     nccl
   ];
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index c95080530416..2fd0c471f734 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -33,7 +33,7 @@ let
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.8.0";
+      cusolvermp = "0.9.1";
       cusparselt = "0.6.3";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -60,7 +60,7 @@ let
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.8.0";
+      cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -87,7 +87,7 @@ let
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.8.0";
+      cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -118,7 +118,7 @@ let
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.8.0";
+      cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -141,7 +141,7 @@ let
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.8.0";
+      cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -164,7 +164,7 @@ let
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.8.0";
+      cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -187,7 +187,7 @@ let
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.8.0";
+      cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
@@ -210,7 +210,7 @@ let
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
       cudss = "0.6.0";
       cuquantum = "25.09.0";
-      cusolvermp = "0.8.0";
+      cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
       cutensor = "2.3.1";
       nppplus = "0.10.0";
