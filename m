From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidocr-onnxruntime: fix aarch64-linux build
Date: Tue, 04 Nov 2025 13:01:41 +0000
Message-ID: <458460.patch.f301524ac830@nixpkgs.nixlore.dev>
In-Reply-To: <458460@nixpkgs.nixlore.dev>
References: <458460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458460/commits/f301524ac830a425eed1546639864a65467511ba
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix                    | 7 ++++++-
 .../python-modules/rapidocr-onnxruntime/default.nix        | 3 ---
 pkgs/development/python-modules/rapidocr/default.nix       | 3 ---
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index dcbea042fe7d..f424ea614871 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -80,6 +80,10 @@ let
   };
 
   isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
+  # aarch64 builders lack /sys/devices/system/cpu, triggering
+  # https://github.com/microsoft/onnxruntime/issues/10038
+  # See https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2167713362
+  enableCpuInfo = !(effectiveStdenv.hostPlatform.isLinux && effectiveStdenv.hostPlatform.isAarch64);
 in
 effectiveStdenv.mkDerivation rec {
   pname = "onnxruntime";
@@ -132,7 +136,7 @@ effectiveStdenv.mkDerivation rec {
     microsoft-gsl
     zlib
   ]
-  ++ lib.optionals (lib.meta.availableOn effectiveStdenv.hostPlatform cpuinfo) [
+  ++ lib.optionals (enableCpuInfo && lib.meta.availableOn effectiveStdenv.hostPlatform cpuinfo) [
     cpuinfo
   ]
   ++ lib.optionals pythonSupport (
@@ -205,6 +209,7 @@ effectiveStdenv.mkDerivation rec {
     (lib.cmakeFeature "ONNX_CUSTOM_PROTOC_EXECUTABLE" (lib.getExe protobuf))
     (lib.cmakeBool "onnxruntime_BUILD_SHARED_LIB" true)
     (lib.cmakeBool "onnxruntime_BUILD_UNIT_TESTS" doCheck)
+    (lib.cmakeBool "onnxruntime_ENABLE_CPUINFO" enableCpuInfo)
     (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" withFullProtobuf)
     (lib.cmakeBool "onnxruntime_USE_CUDA" cudaSupport)
     (lib.cmakeBool "onnxruntime_USE_NCCL" (cudaSupport && ncclSupport))
diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
index 6e369d6dcc97..6e4f3efadadb 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
@@ -120,9 +120,6 @@ buildPythonPackage {
   passthru.skipBulkUpdate = true;
 
   meta = {
-    # This seems to be related to https://github.com/microsoft/onnxruntime/issues/10038
-    # Also some related issue: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2167713362
-    badPlatforms = [ "aarch64-linux" ];
     changelog = "https://github.com/RapidAI/RapidOCR/releases/tag/${src.tag}";
     description = "Cross platform OCR Library based on OnnxRuntime";
     homepage = "https://github.com/RapidAI/RapidOCR";
diff --git a/pkgs/development/python-modules/rapidocr/default.nix b/pkgs/development/python-modules/rapidocr/default.nix
index 5734de8c8bc6..e70f956e6809 100644
--- a/pkgs/development/python-modules/rapidocr/default.nix
+++ b/pkgs/development/python-modules/rapidocr/default.nix
@@ -110,9 +110,6 @@ buildPythonPackage {
   doCheck = false;
 
   meta = {
-    # This seems to be related to https://github.com/microsoft/onnxruntime/issues/10038
-    # Also some related issue: https://github.com/NixOS/nixpkgs/pull/319053#issuecomment-2167713362
-    badPlatforms = [ "aarch64-linux" ];
     changelog = "https://github.com/RapidAI/RapidOCR/releases/tag/${src.tag}";
     description = "Cross platform OCR Library based on OnnxRuntime";
     homepage = "https://github.com/RapidAI/RapidOCR";
