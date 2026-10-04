From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/35] cudaPackages_12_8.libcusparse_lt: 0.8.1 -> 0.7.1
Date: Sun, 04 Oct 2026 14:24:57 +0000
Message-ID: <570160.patch.bf0a0eaf5c80@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/bf0a0eaf5c80556c07b056c5c201f5d90ff545c3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuSPARSELt 0.8.x supports CUDA 12.9 and newer; assert the CUDA versions
each release supports and fix the changelog link.

cuSPARSELt dlopens NVRTC from 0.7 rather than 0.8, so add NVRTC to the
runpath from 0.7. Remove the dead handling of a nonexistent 1.4.x release.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../_cuda/manifests/cusparselt/README.md      |  2 +-
 .../manifests/cusparselt/redistrib_0.7.1.json | 35 +++++++++++++++++
 .../cuda-modules/packages/libcusparse_lt.nix  | 38 +++++++++++++++----
 pkgs/top-level/cuda-packages.nix              |  5 ++-
 4 files changed, 70 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.7.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/README.md b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/README.md
index cdc4fac1373a..c3f6b7794bbd 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/README.md
@@ -6,4 +6,4 @@ Requirements: <https://docs.nvidia.com/cuda/cusparselt/getting_started.html#prer
 
 NOTE: 0.7.1 only supports CUDA 12.8 and later.
 
-NOTE: 0.8.x is the last series with CUDA 12 builds; 0.9.0 and later only support CUDA 13.
+NOTE: 0.8.x supports CUDA 12.9 and newer and is the last series with CUDA 12 builds; 0.9.0 and later only support CUDA 13.
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.7.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.7.1.json
new file mode 100644
index 000000000000..b9609bd4532a
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cusparselt/redistrib_0.7.1.json
@@ -0,0 +1,35 @@
+{
+    "release_date": "2025-02-25",
+    "release_label": "0.7.1",
+    "release_product": "cusparselt",
+    "libcusparse_lt": {
+        "name": "NVIDIA cuSPARSELt",
+        "license": "cuSPARSELt",
+        "license_path": "libcusparse_lt/LICENSE.txt",
+        "version": "0.7.1.0",
+        "linux-x86_64": {
+            "relative_path": "libcusparse_lt/linux-x86_64/libcusparse_lt-linux-x86_64-0.7.1.0-archive.tar.xz",
+            "sha256": "a0d885837887c73e466a31b4e86aaae2b7d0cc9c5de0d40921dbe2a15dbd6a88",
+            "md5": "b2e5f3c9b9d69e1e0b55b16de33fdc6e",
+            "size": "353151840"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcusparse_lt/linux-sbsa/libcusparse_lt-linux-sbsa-0.7.1.0-archive.tar.xz",
+            "sha256": "4a131d0a54728e53ba536b50bb65380603456f1656e7df8ee52e285618a0b57c",
+            "md5": "612a712c7da6e801ee773687e99af87e",
+            "size": "352406784"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcusparse_lt/windows-x86_64/libcusparse_lt-windows-x86_64-0.7.1.0-archive.zip",
+            "sha256": "004bcb1b700c24ca8d60a8ddd2124640f61138a6c29914d2afaa0bfa0d0e3cf2",
+            "md5": "a1d8df8dc8ff4b3bd0e859f992f8f392",
+            "size": "268594665"
+        },
+        "linux-aarch64": {
+            "relative_path": "libcusparse_lt/linux-aarch64/libcusparse_lt-linux-aarch64-0.7.1.0-archive.tar.xz",
+            "sha256": "d3b0a660fd552e0bd9a4491b15299d968674833483d5f164cfea35e70646136c",
+            "md5": "54e3f3b28c94118991ce54ec38f531fb",
+            "size": "5494380"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
index 36c0f454822a..6be04a4603d3 100644
--- a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
+++ b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
@@ -1,8 +1,9 @@
 {
   _cuda,
   buildRedist,
-  cuda_cudart,
   cuda_nvrtc,
+  cudaAtLeast,
+  cudaMajorMinorVersion,
   lib,
 }:
 buildRedist (finalAttrs: {
@@ -17,15 +18,38 @@ buildRedist (finalAttrs: {
     "static"
   ];
 
-  # libcusparseLt dlopens NVRTC (the CASK kernel compiler) from 0.8.
-  appendRunpaths = lib.optionals (lib.versionAtLeast finalAttrs.version "0.8") [
+  # libcusparseLt dlopens NVRTC (the CASK kernel compiler) from 0.7.
+  appendRunpaths = lib.optionals (lib.versionAtLeast finalAttrs.version "0.7") [
     "${lib.getLib cuda_nvrtc}/lib" # libnvrtc.so.%s
   ];
 
   # NOTE: libcusparseLt does not reference libcublas at all, so it is deliberately not an input.
-  buildInputs =
-    # For some reason, the 1.4.x release of cusparselt requires the cudart library.
-    lib.optionals (lib.hasPrefix "1.4" finalAttrs.version) [ (lib.getLib cuda_cudart) ];
+
+  # NOTE: cuSPARSELt documents a minimum supported CUDA compute capability of 8.0:
+  # https://docs.nvidia.com/cuda/cusparselt/getting_started.html#prerequisites
+  # We do not assert on this, as it would make cuSPARSELt unavailable with the default CUDA capabilities (which include
+  # 7.5); consumers built for older capabilities still work, but cannot use cuSPARSELt on those devices.
+
+  # NOTE: From 0.9.0, cuSPARSELt only provides builds for CUDA 13.
+  # https://docs.nvidia.com/cuda/cusparselt/release_notes.html
+  platformAssertions =
+    let
+      cusparseltAtLeast = lib.versionAtLeast finalAttrs.version;
+    in
+    [
+      {
+        message =
+          "cuSPARSELt releases since 0.7.0 (found ${finalAttrs.version})"
+          + " support CUDA 12.8 and newer (found ${cudaMajorMinorVersion})";
+        assertion = cusparseltAtLeast "0.7" -> cudaAtLeast "12.8";
+      }
+      {
+        message =
+          "cuSPARSELt releases since 0.8.0 (found ${finalAttrs.version})"
+          + " support CUDA 12.9 and newer (found ${cudaMajorMinorVersion})";
+        assertion = cusparseltAtLeast "0.8" -> cudaAtLeast "12.9";
+      }
+    ];
 
   meta = {
     description = "High-performance CUDA library dedicated to general matrix-matrix operations in which at least one operand is a structured sparse matrix with 50% sparsity ratio";
@@ -34,7 +58,7 @@ buildRedist (finalAttrs: {
       least one operand is a structured sparse matrix with 50% sparsity ratio.
     '';
     homepage = "https://developer.nvidia.com/cusparselt-downloads";
-    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
+    changelog = "https://docs.nvidia.com/cuda/cusparselt/release_notes.html";
 
     maintainers = [ lib.maintainers.sepiabrown ];
     license = lib.licenses.nvidiaCusparse_lt;
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 127968a08934..dc0031c85d4d 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -26,7 +26,8 @@ let
   #     release everywhere else.
   # - cusparselt:
   #   - 0.7.0 requires CUDA 12.8 or newer, so we keep 0.6.3 for CUDA 12.6.
-  #   - NVIDIA dropped CUDA 12 support with 0.9.0, so we keep 0.8.1 for CUDA 12.8 and 12.9.
+  #   - 0.8.x supports CUDA 12.9 and newer, so we keep 0.7.1 for CUDA 12.8.
+  #   - NVIDIA dropped CUDA 12 support with 0.9.0, so we keep 0.8.1 for CUDA 12.9.
 
   cudaPackages_12_6 =
     let
@@ -66,7 +67,7 @@ let
       cudss = "0.8.0";
       cuquantum = "26.09.0";
       cusolvermp = "0.9.1";
-      cusparselt = "0.8.1";
+      cusparselt = "0.7.1";
       cutensor = "2.8.1";
       nppplus = "0.10.0";
       nvcomp = "5.3.0";
