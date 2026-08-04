From: "Jacob Freeman" <jacob@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.tensorrt: 10.14.1 -> 10.16.1
Date: Tue, 04 Aug 2026 17:20:28 +0000
Message-ID: <549221.patch.9045d5396e5c@nixpkgs.nixlore.dev>
In-Reply-To: <549221@nixpkgs.nixlore.dev>
References: <549221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549221/commits/9045d5396e5cfffca88b0cfeb33b365e2b40e34d
X-GitHub-Login: freeman94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../packages/tensorrt-samples/passthru.nix         |  4 ++--
 .../python-modules/tensorrt/default.nix            | 13 +++++++++----
 pkgs/top-level/cuda-packages.nix                   | 14 +++++++-------
 3 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index 8b2eea89ebd1..58c7d7c44ede 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -17,8 +17,8 @@ in
       # Releases prior to 10.14.1 don't have any sample data available to them, so just use the 10.14.1 release's
       # sample data.
       sample-data_10_14_1 = {
-        url = "https://github.com/NVIDIA/TensorRT/releases/download/v10.14/tensorrt_sample_data_20251106.zip";
-        hash = "sha256-IA1pH8idtk/7FD1Tf0hKtyP7A5SW/2ugezyBRluG8yk=";
+        url = "https://github.com/NVIDIA/TensorRT/releases/download/v10.14/tensorrt_sample_data_20260128.zip";
+        hash = "sha256-KSUKJsBaOSRHJKDp5SUzmfHNWlcEP1TwTgXja3nhVKI=";
       };
     in
     fetchzip (
diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
index 4f5a2d22f4f9..abb67a63a48b 100644
--- a/pkgs/development/python-modules/tensorrt/default.nix
+++ b/pkgs/development/python-modules/tensorrt/default.nix
@@ -1,10 +1,11 @@
 {
-  autoPatchelfHook,
-  buildPythonPackage,
-  cudaPackages,
   lib,
-  python,
   stdenv,
+  cudaPackages,
+  buildPythonPackage,
+  pythonAtLeast,
+  python,
+  autoPatchelfHook,
 }:
 let
   inherit (cudaPackages.tensorrt)
@@ -23,6 +24,9 @@ buildPythonPackage {
 
   inherit version;
 
+  # cudaPackages.tensorrt.src does not contain the wheel for python>=3.14.
+  disabled = pythonAtLeast "3.14";
+
   src =
     let
       # https://peps.python.org/pep-0427/#file-name-convention
@@ -34,6 +38,7 @@ buildPythonPackage {
     src + "/python/${distribution}-${version}-${pythonTag}-${abiTag}-${platformTag}.whl";
 
   format = "wheel";
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     autoPatchelfHook
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index e8ba07abea45..9b2664e494e6 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -46,7 +46,7 @@ let
         else if hostPlatform.isAarch64 then
           "10.13.0"
         else
-          "10.14.1";
+          "10.16.1";
     };
 
   cudaPackages_12_8 =
@@ -73,7 +73,7 @@ let
         else if hostPlatform.isAarch64 then
           "10.13.0"
         else
-          "10.14.1";
+          "10.16.1";
     };
 
   cudaPackages_12_9 =
@@ -100,7 +100,7 @@ let
         else if hostPlatform.isAarch64 then
           "10.13.0"
         else
-          "10.14.1";
+          "10.16.1";
     };
 
   # NOTE: Thor is supported from CUDA 13.0, so our check needs to capture whether pre-Thor devices were selected.
@@ -126,7 +126,7 @@ let
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.14.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
 
   cudaPackages_13_1 =
@@ -149,7 +149,7 @@ let
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.14.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
 
   cudaPackages_13_2 =
@@ -172,7 +172,7 @@ let
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.14.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
 
   cudaPackages_13_3 =
@@ -195,7 +195,7 @@ let
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.14.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
 in
 {
