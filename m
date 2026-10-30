From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] cudaPackages.libcudss: 0.8.0 -> 1.0.0
Date: Fri, 30 Oct 2026 20:00:30 +0000
Message-ID: <581112.patch.d032cc431367@nixpkgs.nixlore.dev>
In-Reply-To: <581112@nixpkgs.nixlore.dev>
References: <581112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581112/commits/d032cc431367f45c8ec71940cd061e0e76efb9f7
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.0.0 contains breaking changes (e.g., matrix APIs use cudaDataType_t
again, and the numeric values of CUDSS_R_64F_MP2 and
CUDSS_DATA_TYPE_UNSET changed), and the soname is now libcudss.so.1.

cuDSS now links against NVRTC, which its static library also requires,
so add it as an input and to the static CMake target's link directories.

Changelog: https://docs.nvidia.com/cuda/cudss/release_notes.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cudss/redistrib_0.8.0.json      | 65 -------------------
 .../manifests/cudss/redistrib_1.0.0.json      | 65 +++++++++++++++++++
 .../cuda-modules/packages/libcudss.nix        |  8 ++-
 pkgs/top-level/cuda-packages.nix              | 16 ++---
 4 files changed, 79 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.8.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_1.0.0.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.8.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.8.0.json
deleted file mode 100644
index 6476f41256af..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_0.8.0.json
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-    "release_date": "2026-06-01",
-    "release_label": "0.8.0",
-    "release_product": "cudss",
-    "libcudss": {
-        "name": "NVIDIA cuDSS library",
-        "license": "cuDSS library",
-        "license_path": "libcudss/LICENSE.txt",
-        "version": "0.8.0.10",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libcudss/linux-x86_64/libcudss-linux-x86_64-0.8.0.10_cuda12-archive.tar.xz",
-                "sha256": "29716a05c64b28531309afcb7a9dd5044081a43197e72bdd0fbf29e9b4ee4707",
-                "md5": "ffd3f655065615015c22dd595b5fec0c",
-                "size": "174512356"
-            },
-            "cuda13": {
-                "relative_path": "libcudss/linux-x86_64/libcudss-linux-x86_64-0.8.0.10_cuda13-archive.tar.xz",
-                "sha256": "ba18f5fd80dcbbe905d158caac5b3061d848442bb5abd477b5f296b4257a4937",
-                "md5": "2df591d4e9a245bb38d11d211d0f9d90",
-                "size": "157058452"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libcudss/linux-sbsa/libcudss-linux-sbsa-0.8.0.10_cuda12-archive.tar.xz",
-                "sha256": "949426015c986897df7677435b450d2740e8849d16b07cdc13db27ea32ebb18b",
-                "md5": "04295b740a8d64b0945860fb936cf645",
-                "size": "174240460"
-            },
-            "cuda13": {
-                "relative_path": "libcudss/linux-sbsa/libcudss-linux-sbsa-0.8.0.10_cuda13-archive.tar.xz",
-                "sha256": "c5fe7e5796792e10c3c5971bbb169ab3040ba61fe6fc99bdcbc02cf0f1ed9409",
-                "md5": "a700d4bc1317051bc8fdaea3f222e366",
-                "size": "156677968"
-            }
-        },
-        "windows-x86_64": {
-            "cuda12": {
-                "relative_path": "libcudss/windows-x86_64/libcudss-windows-x86_64-0.8.0.10_cuda12-archive.zip",
-                "sha256": "33815263ee6e75596ba65dc609d57c3140e9eeed67ac1673f3763ec9c00e3e8b",
-                "md5": "43acdecd1e82599310301dfd36fdab3b",
-                "size": "106404838"
-            },
-            "cuda13": {
-                "relative_path": "libcudss/windows-x86_64/libcudss-windows-x86_64-0.8.0.10_cuda13-archive.zip",
-                "sha256": "66d085917ba2aba0c61dd0cfde0ae284df9813709f60c4cd215c47f8929eb780",
-                "md5": "fb873f8ef1f0844cf3c4376bd8822c89",
-                "size": "79193209"
-            }
-        },
-        "linux-aarch64": {
-            "cuda12": {
-                "relative_path": "libcudss/linux-aarch64/libcudss-linux-aarch64-0.8.0.10_cuda12-archive.tar.xz",
-                "sha256": "11cf97c8cecf3a651bab1890894c8b8793666a17ad3002104e573efa564af231",
-                "md5": "8b71ec48327ca9ab0f68e21393f43f48",
-                "size": "73784000"
-            }
-        }
-    }
-}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_1.0.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_1.0.0.json
new file mode 100644
index 000000000000..9817213b069f
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cudss/redistrib_1.0.0.json
@@ -0,0 +1,65 @@
+{
+    "release_date": "2026-10-21",
+    "release_label": "1.0.0",
+    "release_product": "cudss",
+    "libcudss": {
+        "name": "NVIDIA cuDSS library",
+        "license": "cuDSS library",
+        "license_path": "libcudss/LICENSE.txt",
+        "version": "1.0.0.35",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-x86_64/libcudss-linux-x86_64-1.0.0.35_cuda12-archive.tar.xz",
+                "sha256": "b8c882c3ebc8b319886f5a06e74311c5eea09846925ba5a19892de4921201746",
+                "md5": "018d6723a244c971b6f269269118791d",
+                "size": "313582040"
+            },
+            "cuda13": {
+                "relative_path": "libcudss/linux-x86_64/libcudss-linux-x86_64-1.0.0.35_cuda13-archive.tar.xz",
+                "sha256": "0a155540d7b90d42105d38886fa630f1ec91d7b05580a28bd1fa04fa16e19ffe",
+                "md5": "b93960ba32e62def4cb4710161be1931",
+                "size": "290916608"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-sbsa/libcudss-linux-sbsa-1.0.0.35_cuda12-archive.tar.xz",
+                "sha256": "01e0008823e2980b197fed1102a1fe85b4bf0eef60bdf516c9052745804619e8",
+                "md5": "c6412fedb7962eba1a552265ae885d70",
+                "size": "315359780"
+            },
+            "cuda13": {
+                "relative_path": "libcudss/linux-sbsa/libcudss-linux-sbsa-1.0.0.35_cuda13-archive.tar.xz",
+                "sha256": "bd40403a984ab25ad7ac96d54d14863645256c7dca449fdf9836309d7b80e308",
+                "md5": "03ffdaddfd2a1dffd62e8ba6aa701cd4",
+                "size": "290154908"
+            }
+        },
+        "windows-x86_64": {
+            "cuda12": {
+                "relative_path": "libcudss/windows-x86_64/libcudss-windows-x86_64-1.0.0.35_cuda12-archive.zip",
+                "sha256": "7d3f5c0bbd80a2b425d5780fadd6002f9fa4207e99829565f458b90b897b01a6",
+                "md5": "e99eaf8392bfec8024fe320cbd4a1746",
+                "size": "215967410"
+            },
+            "cuda13": {
+                "relative_path": "libcudss/windows-x86_64/libcudss-windows-x86_64-1.0.0.35_cuda13-archive.zip",
+                "sha256": "be24e7cde2e061dd66fedddac244775b21d0739845b1b39135133bd519e9040f",
+                "md5": "5b5bcb808b670f2f2e0cae7a1270cf73",
+                "size": "159621307"
+            }
+        },
+        "linux-aarch64": {
+            "cuda12": {
+                "relative_path": "libcudss/linux-aarch64/libcudss-linux-aarch64-1.0.0.35_cuda12-archive.tar.xz",
+                "sha256": "f56b7bb57be9caf6e10f7d3ca2c31fb512f20810a57579237955cfd13be6deaa",
+                "md5": "12d716506f2253f43db1dfcce9c1bdf4",
+                "size": "135670240"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/libcudss.nix b/pkgs/development/cuda-modules/packages/libcudss.nix
index a74d688caffa..5ec494190d92 100644
--- a/pkgs/development/cuda-modules/packages/libcudss.nix
+++ b/pkgs/development/cuda-modules/packages/libcudss.nix
@@ -1,6 +1,7 @@
 {
   backendStdenv,
   buildRedist,
+  cuda_nvrtc,
   lib,
   libcublas,
   mpi,
@@ -18,7 +19,10 @@ buildRedist {
     "static"
   ];
 
+  # NOTE: cuDSS links against NVRTC since 1.0.0:
+  # https://docs.nvidia.com/cuda/cudss/release_notes.html
   buildInputs = [
+    cuda_nvrtc
     libcublas
   ]
   # MPI brings in NCCL dependency by way of UCC/UCX.
@@ -59,9 +63,9 @@ buildRedist {
         'file(REAL_PATH "../../" _cudss_search_prefix BASE_DIRECTORY "''${_cudss_cmake_config_realpath}")' \
         "set(_cudss_search_prefix \"''${!outputDev:?}/lib;''${!outputLib:?}/lib;''${!outputInclude:?}/include\")"
 
-    nixLog "patching $PWD/cudss-static-targets.cmake to fix INTERFACE_LINK_DIRECTORIES for cublas"
+    nixLog "patching $PWD/cudss-static-targets.cmake to fix INTERFACE_LINK_DIRECTORIES for cublas and nvrtc"
     sed -Ei \
-      's|INTERFACE_LINK_DIRECTORIES "/usr/local/cuda.*/lib64"|INTERFACE_LINK_DIRECTORIES "${lib.getLib libcublas}/lib"|g' \
+      's|INTERFACE_LINK_DIRECTORIES "/usr/local/cuda.*/lib64"|INTERFACE_LINK_DIRECTORIES "${lib.getLib libcublas}/lib;${lib.getLib cuda_nvrtc}/lib"|g' \
       "$PWD/cudss-static-targets.cmake"
     if grep -Eq 'INTERFACE_LINK_DIRECTORIES "/usr/local/cuda.*/lib64"' "$PWD/cudss-static-targets.cmake"; then
       nixErrorLog "failed to patch $PWD/cudss-static-targets.cmake"
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 5352ee8e62b3..2b922529f443 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -55,7 +55,7 @@ let
     cublasmp = "0.11.0";
     cuda = "12.6.3";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
-    cudss = "0.8.0";
+    cudss = "1.0.0";
     cuquantum = "26.09.0";
     cusolvermp = "0.9.1";
     cusparselt = "0.6.3";
@@ -80,7 +80,7 @@ let
     cublasmp = "0.11.0";
     cuda = "12.8.2";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
-    cudss = "0.8.0";
+    cudss = "1.0.0";
     cuquantum = "26.09.0";
     cusolvermp = "0.9.1";
     cusparselt = "0.7.1";
@@ -105,7 +105,7 @@ let
     cublasmp = "0.11.0";
     cuda = "12.9.2";
     cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
-    cudss = "0.8.0";
+    cudss = "1.0.0";
     cuquantum = "26.09.0";
     cusolvermp = "0.9.1";
     cusparselt = "0.8.1";
@@ -130,7 +130,7 @@ let
     cublasmp = "0.11.0";
     cuda = "13.0.3";
     cudnn = "9.27.0";
-    cudss = "0.8.0";
+    cudss = "1.0.0";
     cuquantum = "26.09.0";
     cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
@@ -148,7 +148,7 @@ let
     cublasmp = "0.11.0";
     cuda = "13.1.2";
     cudnn = "9.27.0";
-    cudss = "0.8.0";
+    cudss = "1.0.0";
     cuquantum = "26.09.0";
     cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
@@ -167,7 +167,7 @@ let
     cublasmp = "0.11.0";
     cuda = "13.2.2";
     cudnn = "9.27.0";
-    cudss = "0.8.0";
+    cudss = "1.0.0";
     cuquantum = "26.09.0";
     cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
@@ -186,7 +186,7 @@ let
     cublasmp = "0.11.0";
     cuda = "13.3.1";
     cudnn = "9.27.0";
-    cudss = "0.8.0";
+    cudss = "1.0.0";
     cuquantum = "26.09.0";
     cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
@@ -205,7 +205,7 @@ let
     cublasmp = "0.11.0";
     cuda = "13.4.3";
     cudnn = "9.27.0";
-    cudss = "0.8.0";
+    cudss = "1.0.0";
     cuquantum = "26.09.0";
     cusolvermp = "0.9.1";
     cusparselt = "0.10.0";
