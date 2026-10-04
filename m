From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] cudaPackages.libcudss: 0.6.0 -> 0.8.0
Date: Sun, 04 Oct 2026 14:24:35 +0000
Message-ID: <570160.patch.57ee711bfc15@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/57ee711bfc154c2cb096139852751b4b73a7de1e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.7.0 added CUDA 13 builds; 0.8.0 contains breaking API changes (e.g., cudssDataType_t replaces cudaDataType_t).

Changelog: https://docs.nvidia.com/cuda/cudss/release_notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cudss/redistrib_0.6.0.json      | 46 -------------
 .../manifests/cudss/redistrib_0.8.0.json      | 65 +++++++++++++++++++
 pkgs/top-level/cuda-packages.nix              | 16 ++---
 3 files changed, 73 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.6.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.8.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.6.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.6.0.json
deleted file mode 100644
index 778d938e3db7..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.6.0.json
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-    "release_date": "2025-06-16",
-    "release_label": "0.6.0",
-    "release_product": "cudss",
-    "libcudss": {
-        "name": "NVIDIA cuDSS library",
-        "license": "cuDSS library",
-        "license_path": "libcudss/LICENSE.txt",
-        "version": "0.6.0.5",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libcudss/linux-x86_64/libcudss-linux-x86_64-0.6.0.5_cuda12-archive.tar.xz",
-                "sha256": "159ce1d4e3e4bba13b0bd15cf943e44b869c53b7a94f9bac980768c927f02e75",
-                "md5": "4ac17f5b35a4ecc550c4d7c479a5c5b5",
-                "size": "68957176"
-            }
-        },
-        "cuda_variant": [
-            "12"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libcudss/linux-sbsa/libcudss-linux-sbsa-0.6.0.5_cuda12-archive.tar.xz",
-                "sha256": "b56cd0841c543bb81b2665063967f56cf3a3a22a445ddf1642c7f765f2059b42",
-                "md5": "490582492aceea286eb6d961d1a55beb",
-                "size": "68786208"
-            }
-        },
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "libcudss/windows-x86_64/libcudss-windows-x86_64-0.6.0.5_cuda12-archive.zip",
-                "sha256": "45319317d9f67fecc9af7e5cf162cb46111f5d35b06871c147fa8f030d7cecc5",
-                "md5": "c1036a4cbadc7b201e08acaac13fcac6",
-                "size": "50807624"
-            }
-        },
-        "linux-aarch64": {
-            "cuda12": {
-                "relative_path": "libcudss/linux-aarch64/libcudss-linux-aarch64-0.6.0.5_cuda12-archive.tar.xz",
-                "sha256": "e6f5d5122d735f9dbfd42c9eaba067a557a5613ee4a6001806935de11aff4b09",
-                "md5": "34fd4b0843da02ebaa76f5711e1b63de",
-                "size": "32347256"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.8.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.8.0.json
new file mode 100644
index 000000000000..6476f41256af
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.8.0.json
@@ -0,0 +1,65 @@
+{
+    "release_date": "2026-06-01",
+    "release_label": "0.8.0",
+    "release_product": "cudss",
+    "libcudss": {
+        "name": "NVIDIA cuDSS library",
+        "license": "cuDSS library",
+        "license_path": "libcudss/LICENSE.txt",
+        "version": "0.8.0.10",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-x86_64/libcudss-linux-x86_64-0.8.0.10_cuda12-archive.tar.xz",
+                "sha256": "29716a05c64b28531309afcb7a9dd5044081a43197e72bdd0fbf29e9b4ee4707",
+                "md5": "ffd3f655065615015c22dd595b5fec0c",
+                "size": "174512356"
+            },
+            "cuda13": {
+                "relative_path": "libcudss/linux-x86_64/libcudss-linux-x86_64-0.8.0.10_cuda13-archive.tar.xz",
+                "sha256": "ba18f5fd80dcbbe905d158caac5b3061d848442bb5abd477b5f296b4257a4937",
+                "md5": "2df591d4e9a245bb38d11d211d0f9d90",
+                "size": "157058452"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-sbsa/libcudss-linux-sbsa-0.8.0.10_cuda12-archive.tar.xz",
+                "sha256": "949426015c986897df7677435b450d2740e8849d16b07cdc13db27ea32ebb18b",
+                "md5": "04295b740a8d64b0945860fb936cf645",
+                "size": "174240460"
+            },
+            "cuda13": {
+                "relative_path": "libcudss/linux-sbsa/libcudss-linux-sbsa-0.8.0.10_cuda13-archive.tar.xz",
+                "sha256": "c5fe7e5796792e10c3c5971bbb169ab3040ba61fe6fc99bdcbc02cf0f1ed9409",
+                "md5": "a700d4bc1317051bc8fdaea3f222e366",
+                "size": "156677968"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libcudss/windows-x86_64/libcudss-windows-x86_64-0.8.0.10_cuda12-archive.zip",
+                "sha256": "33815263ee6e75596ba65dc609d57c3140e9eeed67ac1673f3763ec9c00e3e8b",
+                "md5": "43acdecd1e82599310301dfd36fdab3b",
+                "size": "106404838"
+            },
+            "cuda13": {
+                "relative_path": "libcudss/windows-x86_64/libcudss-windows-x86_64-0.8.0.10_cuda13-archive.zip",
+                "sha256": "66d085917ba2aba0c61dd0cfde0ae284df9813709f60c4cd215c47f8929eb780",
+                "md5": "fb873f8ef1f0844cf3c4376bd8822c89",
+                "size": "79193209"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-aarch64/libcudss-linux-aarch64-0.8.0.10_cuda12-archive.tar.xz",
+                "sha256": "11cf97c8cecf3a651bab1890894c8b8793666a17ad3002104e573efa564af231",
+                "md5": "8b71ec48327ca9ab0f68e21393f43f48",
+                "size": "73784000"
+            }
+        }
+    }
+}
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 2fd0c471f734..ce5030932215 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -31,7 +31,7 @@ let
       cublasmp = "0.10.0";
       cuda = "12.6.3";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
-      cudss = "0.6.0";
+      cudss = "0.8.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.6.3";
@@ -58,7 +58,7 @@ let
       cublasmp = "0.10.0";
       cuda = "12.8.2";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
-      cudss = "0.6.0";
+      cudss = "0.8.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
@@ -85,7 +85,7 @@ let
       cublasmp = "0.10.0";
       cuda = "12.9.2";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
-      cudss = "0.6.0";
+      cudss = "0.8.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
@@ -116,7 +116,7 @@ let
       cuda = "13.0.3";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
-      cudss = "0.6.0";
+      cudss = "0.8.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
@@ -139,7 +139,7 @@ let
       cuda = "13.1.2";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
-      cudss = "0.6.0";
+      cudss = "0.8.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
@@ -162,7 +162,7 @@ let
       cuda = "13.2.2";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
-      cudss = "0.6.0";
+      cudss = "0.8.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
@@ -185,7 +185,7 @@ let
       cuda = "13.3.1";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
-      cudss = "0.6.0";
+      cudss = "0.8.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
@@ -208,7 +208,7 @@ let
       cuda = "13.4.2";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
-      cudss = "0.6.0";
+      cudss = "0.8.0";
       cuquantum = "25.09.0";
       cusolvermp = "0.9.1";
       cusparselt = "0.8.1";
