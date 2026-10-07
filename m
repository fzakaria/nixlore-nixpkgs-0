From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: move cuda licenses into it
Date: Wed, 07 Oct 2026 15:42:27 +0000
Message-ID: <571372.patch.8ff3723114d6@nixpkgs.nixlore.dev>
In-Reply-To: <571372@nixpkgs.nixlore.dev>
References: <571372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571372/commits/8ff3723114d63b56de7c16683a779e16c8dc2691
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix                     | 40 ++++++++++++++
 .../cuda-modules/_cuda/lib/cuda.nix           |  9 ++-
 .../cuda-modules/_cuda/lib/default.nix        |  3 -
 .../cuda-modules/_cuda/lib/licenses.nix       | 55 -------------------
 .../cuda-modules/packages/cudnn.nix           |  2 +-
 .../cuda-modules/packages/libcublasmp.nix     |  4 +-
 .../cuda-modules/packages/libcusparse_lt.nix  |  2 +-
 .../cuda-modules/packages/libcutensor.nix     |  2 +-
 .../cuda-modules/packages/tensorrt.nix        |  2 +-
 .../python-modules/warp-lang/libmathdx.nix    |  2 +-
 10 files changed, 54 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/lib/licenses.nix

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index e9206d1fe395..8bb82110a372 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1235,6 +1235,46 @@ lib.mapAttrs mkLicense (
       redistributable = true;
     };
 
+    nvidiaCudnn = {
+      shortName = "cuDNN EULA";
+      fullName = "cuDNN SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+      url = "https://docs.nvidia.com/deeplearning/cudnn/backend/latest/reference/eula.html";
+      free = false;
+      redistributable = false;
+    };
+
+    nvidiaCusparse_lt = {
+      shortName = "cuSPARSELt EULA";
+      fullName = "cuSPARSELt SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+      url = "https://docs.nvidia.com/cuda/cusparselt/license.html";
+      free = false;
+      redistributable = false;
+    };
+
+    nvidiaCutensor = {
+      shortName = "cuTENSOR EULA";
+      fullName = "cuTENSOR SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+      url = "https://docs.nvidia.com/cuda/cutensor/latest/license.html";
+      free = false;
+      redistributable = false;
+    };
+
+    nvidiaTensorrt = {
+      shortName = "TensorRT EULA";
+      fullName = "TensorRT SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
+      url = "https://docs.nvidia.com/deeplearning/tensorrt/latest/reference/sla.html";
+      free = false;
+      redistributable = false;
+    };
+
+    nvidiaMath_sdk_sla = {
+      shortName = "NVIDIA Math SDK SLA";
+      fullName = "LICENSE AGREEMENT FOR NVIDIA MATH LIBRARIES SOFTWARE DEVELOPMENT KITS";
+      url = "https://developer.download.nvidia.com/compute/mathdx/License.txt";
+      free = false;
+      redistributable = false;
+    };
+
     obsidian = {
       fullName = "Obsidian End User Agreement";
       url = "https://obsidian.md/eula";
diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index 15667283e282..820ff539dcdc 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -124,8 +124,13 @@
       cudaLicenses = [
         lib.licenses.nvidiaCuda
         lib.licenses.nvidiaCudaRedist
-      ]
-      ++ lib.attrValues _cuda.lib.licenses;
+        lib.licenses.nvidiaCudnn
+        lib.licenses.nvidiaCusparse_lt
+        lib.licenses.nvidiaCutensor
+        lib.licenses.nvidiaTensorrt
+        lib.licenses.nvidiaMath_sdk_sla
+        lib.licenses.nvidiaCudaRedist
+      ];
       cudaLicenseNames = lib.map (license: license.shortName) cudaLicenses;
     in
     package:
diff --git a/pkgs/development/cuda-modules/_cuda/lib/default.nix b/pkgs/development/cuda-modules/_cuda/lib/default.nix
index 3efe83316499..be5bbc68fde9 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/default.nix
@@ -18,9 +18,6 @@
     allowUnfreeCudaPredicate
     ;
 
-  # See ./licenses.nix for documentation.
-  licenses = import ./licenses.nix;
-
   # See ./meta.nix for documentation.
   inherit (import ./meta.nix { inherit _cuda lib; })
     _mkMetaBadPlatforms
diff --git a/pkgs/development/cuda-modules/_cuda/lib/licenses.nix b/pkgs/development/cuda-modules/_cuda/lib/licenses.nix
deleted file mode 100644
index 68b5ec7cc32a..000000000000
--- a/pkgs/development/cuda-modules/_cuda/lib/licenses.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  cudnn = {
-    shortName = "cuDNN EULA";
-    fullName = "cuDNN SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
-    url = "https://docs.nvidia.com/deeplearning/cudnn/backend/latest/reference/eula.html";
-    free = false;
-    redistributable = false;
-  };
-
-  cusparse_lt = {
-    shortName = "cuSPARSELt EULA";
-    fullName = "cuSPARSELt SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
-    url = "https://docs.nvidia.com/cuda/cusparselt/license.html";
-    free = false;
-    redistributable = false;
-  };
-
-  cutensor = {
-    shortName = "cuTENSOR EULA";
-    fullName = "cuTENSOR SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
-    url = "https://docs.nvidia.com/cuda/cutensor/latest/license.html";
-    free = false;
-    redistributable = false;
-  };
-
-  tensorrt = {
-    shortName = "TensorRT EULA";
-    fullName = "TensorRT SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
-    url = "https://docs.nvidia.com/deeplearning/tensorrt/latest/reference/sla.html";
-    free = false;
-    redistributable = false;
-  };
-
-  math_sdk_sla = {
-    shortName = "NVIDIA Math SDK SLA";
-    fullName = "LICENSE AGREEMENT FOR NVIDIA MATH LIBRARIES SOFTWARE DEVELOPMENT KITS";
-    url = "https://developer.download.nvidia.com/compute/mathdx/License.txt";
-    free = false;
-    redistributable = false;
-  };
-
-  # "license": "CUDA Toolkit",
-  # "license": "NVIDIA Driver",
-  # "license": "NVIDIA Proprietary",
-  # "license": "NVIDIA",
-  # "license": "NVIDIA SLA",
-  # "license": "cuDSS library",
-  # "license": "cuQuantum",
-  # "license": "libcusolvermp library",
-  # "license": "NPP PLUS library",
-  # "license": "nvCOMP library",
-  # "license": "nvJPEG 2K",
-  # "license": "NVPL",
-  # "license": "nvTIFF",
-}
diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index 71d44df74c94..317ee9d6a746 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -115,7 +115,7 @@ buildRedist (
       homepage = "https://developer.nvidia.com/cudnn";
       changelog = "https://docs.nvidia.com/deeplearning/cudnn/backend/latest/release-notes.html";
 
-      license = _cuda.lib.licenses.cudnn;
+      license = lib.licenses.nvidiaCudnn;
 
       maintainers = with lib.maintainers; [
         mdaiter
diff --git a/pkgs/development/cuda-modules/packages/libcublasmp.nix b/pkgs/development/cuda-modules/packages/libcublasmp.nix
index cd77b6dcb56a..aae9bbea43f5 100644
--- a/pkgs/development/cuda-modules/packages/libcublasmp.nix
+++ b/pkgs/development/cuda-modules/packages/libcublasmp.nix
@@ -1,5 +1,5 @@
 {
-  _cuda,
+  lib,
   buildRedist,
   libcublas,
   libnvshmem,
@@ -38,6 +38,6 @@ buildRedist {
     '';
     homepage = "https://docs.nvidia.com/cuda/cublasmp";
     changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
-    license = _cuda.lib.licenses.math_sdk_sla;
+    license = lib.licenses.nvidiaMath_sdk_sla;
   };
 }
diff --git a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
index f7a7c0704454..36c0f454822a 100644
--- a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
+++ b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
@@ -37,6 +37,6 @@ buildRedist (finalAttrs: {
     changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
 
     maintainers = [ lib.maintainers.sepiabrown ];
-    license = _cuda.lib.licenses.cusparse_lt;
+    license = lib.licenses.nvidiaCusparse_lt;
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/libcutensor.nix b/pkgs/development/cuda-modules/packages/libcutensor.nix
index 2572748a7df2..5e95f0f1f97d 100644
--- a/pkgs/development/cuda-modules/packages/libcutensor.nix
+++ b/pkgs/development/cuda-modules/packages/libcutensor.nix
@@ -36,6 +36,6 @@ buildRedist (finalAttrs: {
     homepage = "https://developer.nvidia.com/cutensor";
     changelog = "https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html";
 
-    license = _cuda.lib.licenses.cutensor;
+    license = lib.licenses.nvidiaCutensor;
   };
 })
diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 8132098ff3ed..e1a3256083c1 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -200,7 +200,7 @@ buildRedist (
       # the redistributables do. As such, we need to specify downloadPage manually.
       downloadPage = "https://developer.nvidia.com/downloads/compute/machine-learning/tensorrt";
       changelog = "https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes.html#release-notes";
-      license = _cuda.lib.licenses.tensorrt;
+      license = lib.licenses.nvidiaTensorrt;
 
       knownVulnerabilities =
         # https://github.com/NixOS/nixpkgs/issues/522570
diff --git a/pkgs/development/python-modules/warp-lang/libmathdx.nix b/pkgs/development/python-modules/warp-lang/libmathdx.nix
index 1de70997fd66..ff3f06c2c7dc 100644
--- a/pkgs/development/python-modules/warp-lang/libmathdx.nix
+++ b/pkgs/development/python-modules/warp-lang/libmathdx.nix
@@ -74,7 +74,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       # By downloading and using the software, you agree to fully
       # comply with the terms and conditions of the NVIDIA Software
       # License Agreement.
-      _cuda.lib.licenses.math_sdk_sla
+      lib.licenses.nvidiaMath_sdk_sla
 
       # Some of the libmathdx routines were written by or derived
       # from code written by Meta Platforms, Inc. and affiliates and
