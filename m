From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/35] cudaPackages.libcublasmp: 0.8.1 -> 0.10.0
Date: Sun, 04 Oct 2026 14:24:33 +0000
Message-ID: <570160.patch.b433f6280aad@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/b433f6280aad95396b55decbafd69409081b9905
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuBLASMp has not depended on NVSHMEM since 0.8.0, so it is no longer an input.

Changelog: https://docs.nvidia.com/cuda/cublasmp/release_notes/index.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manifests/cublasmp/redistrib_0.10.0.json  | 43 +++++++++++++++++++
 .../manifests/cublasmp/redistrib_0.8.1.json   | 43 -------------------
 .../cuda-modules/packages/libcublasmp.nix     |  4 +-
 pkgs/top-level/cuda-packages.nix              | 16 +++----
 4 files changed, 53 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.10.0.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.8.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.10.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.10.0.json
new file mode 100644
index 000000000000..ca68d4d8c068
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.10.0.json
@@ -0,0 +1,43 @@
+{
+    "release_date": "2026-07-13",
+    "release_label": "0.10.0",
+    "release_product": "cublasmp",
+    "libcublasmp": {
+        "name": "NVIDIA cuBLASMp library",
+        "license": "cuBLASMp library",
+        "license_path": "libcublasmp/LICENSE.txt",
+        "version": "0.10.0.3695",
+        "linux-x86_64": {
+            "cuda12": {
+                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.10.0.3695_cuda12-archive.tar.xz",
+                "sha256": "70489226490bae6a86a9d3fd0a9c68a79c5db0c1d8ea1e569b59fc4450c2a5e7",
+                "md5": "e63c1127b9574bde2d31583b338ad059",
+                "size": "17457588"
+            },
+            "cuda13": {
+                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.10.0.3695_cuda13-archive.tar.xz",
+                "sha256": "0c5012ce562a495ce9c38c5eb72e77e49fce56303b8e844de1e137e143279760",
+                "md5": "bb8fea09ae7296c6cb8dc74e030bb69e",
+                "size": "9620452"
+            }
+        },
+        "cuda_variant": [
+            "12",
+            "13"
+        ],
+        "linux-sbsa": {
+            "cuda12": {
+                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.10.0.3695_cuda12-archive.tar.xz",
+                "sha256": "b9450bc5c5991663c7babd6c4d4dac8d5e7036b65ec122cdd89e3c94dd3fe1bd",
+                "md5": "6460ca5f29cdd97fc29acaf33267b923",
+                "size": "17308836"
+            },
+            "cuda13": {
+                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.10.0.3695_cuda13-archive.tar.xz",
+                "sha256": "795112489580b9f8cb615a67ed1d3d9248941910e06574898d5b15ff14d33167",
+                "md5": "270d7fe6e34b73bc6658ab6226951474",
+                "size": "9486832"
+            }
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.8.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.8.1.json
deleted file mode 100644
index df7df3c2799c..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cublasmp/redistrib_0.8.1.json
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-    "release_date": "2026-03-24",
-    "release_label": "0.8.1",
-    "release_product": "cublasmp",
-    "libcublasmp": {
-        "name": "NVIDIA cuBLASMp library",
-        "license": "cuBLASMp library",
-        "license_path": "libcublasmp/LICENSE.txt",
-        "version": "0.8.1.2360",
-        "linux-x86_64": {
-            "cuda12": {
-                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.8.1.2360_cuda12-archive.tar.xz",
-                "sha256": "25bb1de955d4fb45e25d1adc192c1f872c8a4664e10fa73129d819d0fc310889",
-                "md5": "5e6ef2be18d5b2688e2fcf6341e18450",
-                "size": "12398480"
-            },
-            "cuda13": {
-                "relative_path": "libcublasmp/linux-x86_64/libcublasmp-linux-x86_64-0.8.1.2360_cuda13-archive.tar.xz",
-                "sha256": "e13bca48bca81bd5f6e932d89f1b88e2545beb7d4284814b2b430581183df7ee",
-                "md5": "5b334ad87c5c0ae2a675bf4719a551ce",
-                "size": "6131620"
-            }
-        },
-        "cuda_variant": [
-            "12",
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda12": {
-                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.8.1.2360_cuda12-archive.tar.xz",
-                "sha256": "fe9237eaea88aa45d0eccbe0eead419d71fa6c6206dcbd3fe1e929d571bc7fb9",
-                "md5": "bdc0e29dff8e04c6dae79aac404df0db",
-                "size": "12395780"
-            },
-            "cuda13": {
-                "relative_path": "libcublasmp/linux-sbsa/libcublasmp-linux-sbsa-0.8.1.2360_cuda13-archive.tar.xz",
-                "sha256": "971b4f0e24de7171347b57204c91d204263d2d179d0048a93042aaebcea68f81",
-                "md5": "22a62ca1ca9d86823608f284bc307a1d",
-                "size": "6050756"
-            }
-        }
-    }
-}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/packages/libcublasmp.nix b/pkgs/development/cuda-modules/packages/libcublasmp.nix
index aae9bbea43f5..6e51b76cd48c 100644
--- a/pkgs/development/cuda-modules/packages/libcublasmp.nix
+++ b/pkgs/development/cuda-modules/packages/libcublasmp.nix
@@ -2,7 +2,6 @@
   lib,
   buildRedist,
   libcublas,
-  libnvshmem,
   nccl,
 }:
 buildRedist {
@@ -18,9 +17,10 @@ buildRedist {
 
   # TODO: Looks like the minimum supported capability is 7.0 as of the latest:
   # https://docs.nvidia.com/cuda/cublasmp/getting_started/index.html
+  # NOTE: cuBLASMp has not depended on NVSHMEM since 0.8.0:
+  # https://docs.nvidia.com/cuda/cublasmp/release_notes/index.html
   buildInputs = [
     libcublas
-    libnvshmem
     nccl
   ];
 
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 01ce6a1876f7..c95080530416 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -28,7 +28,7 @@ let
       inherit (cudaPackages_12_6.backendStdenv) hasJetsonCudaCapability hostPlatform;
     in
     mkCudaPackages {
-      cublasmp = "0.8.1";
+      cublasmp = "0.10.0";
       cuda = "12.6.3";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
@@ -55,7 +55,7 @@ let
       inherit (cudaPackages_12_8.backendStdenv) hasJetsonCudaCapability hostPlatform;
     in
     mkCudaPackages {
-      cublasmp = "0.8.1";
+      cublasmp = "0.10.0";
       cuda = "12.8.2";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
@@ -82,7 +82,7 @@ let
       inherit (cudaPackages_12_9.backendStdenv) hasJetsonCudaCapability hostPlatform;
     in
     mkCudaPackages {
-      cublasmp = "0.8.1";
+      cublasmp = "0.10.0";
       cuda = "12.9.2";
       cudnn = if hasJetsonCudaCapability then "9.20.0" else "9.27.0";
       cudss = "0.6.0";
@@ -112,7 +112,7 @@ let
       inherit (cudaPackages_13_0.backendStdenv) requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
-      cublasmp = "0.8.1";
+      cublasmp = "0.10.0";
       cuda = "13.0.3";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
@@ -135,7 +135,7 @@ let
       inherit (cudaPackages_13_1.backendStdenv) requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
-      cublasmp = "0.8.1";
+      cublasmp = "0.10.0";
       cuda = "13.1.2";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
@@ -158,7 +158,7 @@ let
       inherit (cudaPackages_13_2.backendStdenv) requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
-      cublasmp = "0.8.1";
+      cublasmp = "0.10.0";
       cuda = "13.2.2";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
@@ -181,7 +181,7 @@ let
       inherit (cudaPackages_13_3.backendStdenv) requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
-      cublasmp = "0.8.1";
+      cublasmp = "0.10.0";
       cuda = "13.3.1";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
@@ -204,7 +204,7 @@ let
       inherit (cudaPackages_13_4.backendStdenv) requestedJetsonCudaCapabilities;
     in
     mkCudaPackages {
-      cublasmp = "0.8.1";
+      cublasmp = "0.10.0";
       cuda = "13.4.2";
       cudnn =
         if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "9.13.0" else "9.27.0";
