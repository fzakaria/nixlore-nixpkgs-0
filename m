From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] cudaPackages_13.cudnn: use 9.27.0 for Jetson Orin
Date: Sun, 04 Oct 2026 14:25:04 +0000
Message-ID: <570160.patch.28ae377aa9ad@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/28ae377aa9addfe866d91279d4f78d34a2dd974e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jetson Orin uses linux-sbsa with CUDA 13, so the pre-Thor (linux-aarch64)
9.13.0 pin no longer applies.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/cudnn/README.md           |   3 +-
 .../manifests/cudnn/redistrib_9.13.0.json     | 121 ------------------
 pkgs/top-level/cuda-packages.nix              |  21 ++-
 3 files changed, 10 insertions(+), 135 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.13.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
index c091150e9c5f..fb091d04b78f 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/README.md
@@ -8,4 +8,5 @@ Requirements: <https://docs.nvidia.com/deeplearning/cudnn/backend/v9.8.0/referen
 8.9.5 is the latest release from the 8.x series that supports Jetson.
 
 9.20.0 is the latest release that supports linux-aarch64 (pre-Thor Jetson) with CUDA 12.
-9.14.0 is the latest release that supports linux-aarch64 (pre-Thor Jetson) with CUDA 13.
+9.14.0 is the latest release with a linux-aarch64 (pre-Thor Jetson) build for CUDA 13, but NVIDIA provides no CUDA 13
+toolkit for linux-aarch64; Jetson Orin uses linux-sbsa from CUDA 13.2.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.13.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.13.0.json
deleted file mode 100644
index 15367f5a3fa6..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cudnn/redistrib_9.13.0.json
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-    "release_date": "2025-09-04",
-    "release_label": "9.13.0",
-    "release_product": "cudnn",
-    "cudnn": {
-        "name": "NVIDIA CUDA Deep Neural Network library",
-        "license": "cudnn",
-        "license_path": "cudnn/LICENSE.txt",
-        "version": "9.13.0.50",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.13.0.50_cuda12-archive.tar.xz",
-                "sha256": "28c5c59316464434eb7bafe75fc36285160c28d559a50056ded13394955d1f7d",
-                "md5": "55633b6a710506c4e4d704aef42a5fdd",
-                "size": "873944756"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/linux-x86_64/cudnn-linux-x86_64-9.13.0.50_cuda13-archive.tar.xz",
-                "sha256": "02f47d9456773c80d97ed245efd9eb22bb985dcfdb74559213536035291e7a01",
-                "md5": "ff33c2783f44d10874f93d32d13764ab",
-                "size": "641302680"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.13.0.50_cuda12-archive.tar.xz",
-                "sha256": "28f3f86aa102870c5d6804bca1bb1a0dcc1df69d0235c0a4120ae0aa6d14ffc7",
-                "md5": "9bd5d15c46ccc94e7191e47446f22e62",
-                "size": "873177712"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/linux-sbsa/cudnn-linux-sbsa-9.13.0.50_cuda13-archive.tar.xz",
-                "sha256": "78931057322ab87b72b0a988462568412edfed5bdef1eaf717961351b53cb3d0",
-                "md5": "aadbfef24b136ce2385170c19213c4fa",
-                "size": "766735516"
-            }
-        },
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.13.0.50_cuda12-archive.zip",
-                "sha256": "827e294e13e352586a5bcf5b2188025fe5cba590df69b8010e97dd30b9a0266f",
-                "md5": "e08c945fd8f570e6779ce9cb216bcf20",
-                "size": "621840857"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/windows-x86_64/cudnn-windows-x86_64-9.13.0.50_cuda13-archive.zip",
-                "sha256": "6314aa4ca21e727bc012fecf2bf7192276ac7b648e1f709f52947496d70808dd",
-                "md5": "d5fa2f7d1596bc6bbabb6888f9139fd4",
-                "size": "337906764"
-            }
-        },
-        "linux-aarch64": {
-            "cuda12": {
-                "relative_path": "cudnn/linux-aarch64/cudnn-linux-aarch64-9.13.0.50_cuda12-archive.tar.xz",
-                "sha256": "c4b47fe8b1f936aa5cbc312f2d0707990fe5f55693fb5640c7141d301aa7db4c",
-                "md5": "4a00c0ae53ad6fdb761d7ab56993863c",
-                "size": "940699120"
-            },
-            "cuda13": {
-                "relative_path": "cudnn/linux-aarch64/cudnn-linux-aarch64-9.13.0.50_cuda13-archive.tar.xz",
-                "sha256": "f18ee7d3fd7b1d136602eb2f5d5d59abe5445db384ad308d22fbeeee11ef151e",
-                "md5": "365f06153492370374e5e7b20d4646eb",
-                "size": "690215112"
-            }
-        }
-    },
-    "cudnn_jit": {
-        "name": "NVIDIA CUDA Deep Neural Network Graph JIT library",
-        "license": "cudnn",
-        "license_path": "cudnn_jit/LICENSE.txt",
-        "version": "9.13.0.50",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.13.0.50_cuda12-archive.tar.xz",
-                "sha256": "eb22533f125e4315de501112e2d0f0c001ba50b8f872f2bf7a12d545f609cb59",
-                "md5": "07023563efe85b7aab07b2982e541872",
-                "size": "13417344"
-            },
-            "cuda13": {
-                "relative_path": "cudnn_jit/linux-x86_64/cudnn_jit-linux-x86_64-9.13.0.50_cuda13-archive.tar.xz",
-                "sha256": "cd76ea09574f3a1c07728c15fc794dbeed181b57b25e02768c5918b0353e658d",
-                "md5": "e9cc3e0e19d4c88158ef48193905b94b",
-                "size": "12722420"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.13.0.50_cuda12-archive.tar.xz",
-                "sha256": "f8c91dca056c0128f0ed15296de4b9fcf1cd503241cec02f6e4b3e2965e1be9e",
-                "md5": "adf011a7b7bcbd0c9be0abd546a49e22",
-                "size": "13047884"
-            },
-            "cuda13": {
-                "relative_path": "cudnn_jit/linux-sbsa/cudnn_jit-linux-sbsa-9.13.0.50_cuda13-archive.tar.xz",
-                "sha256": "d5ce2fb281457eddf6319e517a797d009a4f5db55a565a753f0ba53e541163b2",
-                "md5": "d61024f0d19e5bcdad3e969c79f21d62",
-                "size": "12812136"
-            }
-        }
-    },
-    "cudnn_samples": {
-        "name": "NVIDIA cuDNN samples",
-        "license": "cudnn",
-        "license_path": "cudnn_samples/LICENSE.txt",
-        "version": "9.13.0.50",
-        "source": {
-            "relative_path": "cudnn_samples/source/cudnn_samples-source-9.13.0.50-archive.tar.xz",
-            "sha256": "34dd694b6a1de34fca31a89b0b41f1f5edbf2dddb5822dda193332be6a2f508d",
-            "md5": "2750b23e2e468d8f5ff0b429d1e60d32",
-            "size": "1666920"
-        }
-    }
-}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index dc0031c85d4d..6ca5d267fe3a 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -21,9 +21,9 @@ let
   #   - TensorRT 11.x has no linux-sbsa build for CUDA 12 and dropped JetPack support with 11.2, so Jetson devices
   #     remain on TensorRT 10.x.
   # - cudnn:
-  #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 13 after 9.14.0 and for CUDA 12 after 9.20.0,
-  #     so we keep 9.20.0 for Jetson with CUDA 12, 9.13.0 for pre-Thor Jetson with CUDA 13, and use the latest
-  #     release everywhere else.
+  #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
+  #     CUDA 12, and use the latest release everywhere else.
+  #   - Jetson Orin is supported with CUDA 13 only from CUDA 13.2, when it moved to linux-sbsa.
   # - cusparselt:
   #   - 0.7.0 requires CUDA 12.8 or newer, so we keep 0.6.3 for CUDA 12.6.
   #   - 0.8.x supports CUDA 12.9 and newer, so we keep 0.7.1 for CUDA 12.8.
@@ -120,8 +120,7 @@ let
     mkCudaPackages {
       cublasmp = "0.10.0";
       cuda = "13.0.3";
-      cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
+      cudnn = "9.27.0";
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
@@ -148,8 +147,7 @@ let
     mkCudaPackages {
       cublasmp = "0.10.0";
       cuda = "13.1.2";
-      cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
+      cudnn = "9.27.0";
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
@@ -176,8 +174,7 @@ let
     mkCudaPackages {
       cublasmp = "0.10.0";
       cuda = "13.2.2";
-      cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
+      cudnn = "9.27.0";
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
@@ -204,8 +201,7 @@ let
     mkCudaPackages {
       cublasmp = "0.10.0";
       cuda = "13.3.1";
-      cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
+      cudnn = "9.27.0";
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
@@ -232,8 +228,7 @@ let
     mkCudaPackages {
       cublasmp = "0.10.0";
       cuda = "13.4.2";
-      cudnn =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
+      cudnn = "9.27.0";
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
