From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cudaPackages.cudnn-frontend: 1.16.0 -> 1.24.0
Date: Mon, 01 Jun 2026 11:15:38 +0000
Message-ID: <526703.patch.f0bd32ed521c@nixpkgs.nixlore.dev>
In-Reply-To: <526703@nixpkgs.nixlore.dev>
References: <526703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526703/commits/f0bd32ed521c1ba4a51c8364619b13073f7110ea
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../packages/cudnn-frontend/package.nix       | 74 +++++++++----------
 1 file changed, 35 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index 2f29c1beab9e..9d83da7d9808 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -1,9 +1,7 @@
 {
-  autoAddDriverRunpath,
   backendStdenv,
   catch2_3,
   cmake,
-  cuda_cccl,
   cuda_cudart,
   cuda_nvcc,
   cuda_nvrtc,
@@ -13,19 +11,19 @@
   gitUpdater,
   lib,
   libcublas,
-  ninja,
   nlohmann_json,
+
+  withSamples ? true,
+  withTests ? true,
 }:
 let
   inherit (lib) licenses maintainers teams;
   inherit (lib.lists) optionals;
   inherit (lib.strings)
     cmakeBool
-    cmakeFeature
     optionalString
     ;
 in
-# TODO(@connorbaker): This should be a hybrid C++/Python package.
 backendStdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,13 +32,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "cudnn-frontend";
-  version = "1.16.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+8aBl9dKd2Uz50XoOr91NRyJ4OGJtzfDNNNYGQJ9b94=";
+    hash = "sha256-I6el8e6Jo1l/S5eqxWiH2KksNxw4hJ+av5qj/yqJjI8=";
   };
 
   # nlohmann_json should be the only vendored dependency.
@@ -59,37 +57,32 @@ backendStdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
   ]
-  ++ optionals finalAttrs.doCheck [
+  ++ optionals withSamples [
     "legacy_samples"
     "samples"
+  ]
+  ++ optionals withTests [
     "tests"
   ];
 
   nativeBuildInputs = [
-    autoAddDriverRunpath # Needed for samples because it links against CUDA::cuda_driver
     cmake
     cuda_nvcc
-    ninja
   ];
 
   buildInputs = [
-    cuda_cccl
     cuda_cudart
+  ]
+  ++ optionals (withSamples || withTests) [
+    catch2_3
+    cuda_nvrtc
+    cudnn
+    libcublas
   ];
 
   cmakeFlags = [
-    (cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
-    (cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
-    (cmakeBool "CUDNN_FRONTEND_BUILD_SAMPLES" finalAttrs.doCheck)
-    (cmakeBool "CUDNN_FRONTEND_BUILD_TESTS" finalAttrs.doCheck)
-    (cmakeBool "CUDNN_FRONTEND_BUILD_PYTHON_BINDINGS" false)
-  ];
-
-  checkInputs = [
-    cudnn
-    cuda_nvrtc
-    catch2_3
-    libcublas
+    (cmakeBool "CUDNN_FRONTEND_BUILD_SAMPLES" withSamples)
+    (cmakeBool "CUDNN_FRONTEND_BUILD_TESTS" withTests)
   ];
 
   enableParallelBuilding = true;
@@ -98,20 +91,21 @@ backendStdenv.mkDerivation (finalAttrs: {
     nlohmann_json
   ];
 
-  # TODO(@connorbaker): I'm using this incorrectly to build the executables which would allow us to test functionality,
-  # rather than to indicate the checkPhase will actually run.
-  doCheck = true;
-
-  postInstall = optionalString finalAttrs.doCheck ''
-    moveToOutput "bin/legacy_samples" "$legacy_samples"
-    moveToOutput "bin/samples" "$samples"
-    moveToOutput "bin/tests" "$tests"
-    if [[ -e "$out/bin" ]]
-    then
-      nixErrorLog "The bin directory in \$out should no longer exist."
-      exit 1
-    fi
-  '';
+  postInstall =
+    optionalString withSamples ''
+      moveToOutput "bin/legacy_samples" "$legacy_samples"
+      moveToOutput "bin/samples" "$samples"
+    ''
+    + optionalString withTests ''
+      moveToOutput "bin/tests" "$tests"
+    ''
+    + ''
+      if [[ -e "$out/bin" ]]
+      then
+        nixErrorLog "The bin directory in \$out should no longer exist."
+        exit 1
+      fi
+    '';
 
   passthru.updateScript = gitUpdater {
     inherit (finalAttrs) pname version;
@@ -119,11 +113,13 @@ backendStdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "A c++ wrapper for the cudnn backend API";
+    description = "Python and C++ Graph API with SOTA attention (SDPA / Flash Attention), MoE grouped GEMM fusions, and FP8/MXFP8 kernels for Hopper and Blackwell GPUs";
     homepage = "https://github.com/NVIDIA/cudnn-frontend";
+    downloadPage = "https://github.com/NVIDIA/cudnn-frontend/releases";
+    changelog = "https://github.com/NVIDIA/cudnn-frontend/releases/tag/${finalAttrs.src.tag}";
     license = licenses.mit;
     # Supports cuDNN 8.5.0 and newer:
-    # https://github.com/NVIDIA/cudnn-frontend/blob/11b51e9c5ad6cc71cd66cb873e34bc922d97d547/README.md?plain=1#L32
+    # https://github.com/NVIDIA/cudnn-frontend/blob/v1.24.0/README.md?plain=1#L83
     platforms = [
       "aarch64-linux"
       "x86_64-linux"
