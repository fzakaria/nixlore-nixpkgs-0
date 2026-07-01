From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] koboldcpp-rocm: init at 1.124
Date: Wed, 01 Jul 2026 09:26:33 +0000
Message-ID: <537338.patch.d656a2ea6d25@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338/commits/d656a2ea6d2573e5be49b9519b9d9db31a7c8651
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp-rocm/package.nix |  7 ++
 pkgs/by-name/ko/koboldcpp/package.nix      | 85 +++++++++++++++++++---
 2 files changed, 81 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ko/koboldcpp-rocm/package.nix

diff --git a/pkgs/by-name/ko/koboldcpp-rocm/package.nix b/pkgs/by-name/ko/koboldcpp-rocm/package.nix
new file mode 100644
index 000000000000..4c1fbb837739
--- /dev/null
+++ b/pkgs/by-name/ko/koboldcpp-rocm/package.nix
@@ -0,0 +1,7 @@
+{ koboldcpp }:
+
+koboldcpp.override {
+  cublasSupport = false;
+  rocmSupport = true;
+  vulkanSupport = false;
+}
diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 8d2ee3f9b878..d19281b71ae9 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  buildEnv,
   fetchFromGitHub,
   stdenv,
   makeWrapper,
@@ -15,6 +16,10 @@
 
   cublasSupport ? config.cudaSupport,
 
+  rocmSupport ? config.rocmSupport,
+  rocmPackages ? { },
+  rocmGpuTargets ? rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets or [ ],
+
   vulkanSupport ? false,
   vulkan-loader,
   shaderc,
@@ -22,6 +27,10 @@
   nix-update-script,
 }:
 
+assert lib.assertMsg (!(cublasSupport && rocmSupport)) ''
+  koboldcpp: CUDA (cublasSupport) and ROCm (rocmSupport) are mutually exclusive
+'';
+
 let
   version = "1.124";
 
@@ -40,13 +49,43 @@ let
     in
     "${cudaMaxCapability}0";
 
-  libraryPathWrapperArgs = lib.optionals (cublasSupport && stdenv.hostPlatform.isLinux) [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [ addDriverRunpath.driverLink ])
+  libraryPathWrapperArgs =
+    lib.optionals (cublasSupport && stdenv.hostPlatform.isLinux) [
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      (lib.makeLibraryPath [ addDriverRunpath.driverLink ])
+    ]
+    ++ lib.optionals (rocmSupport && stdenv.hostPlatform.isLinux) [
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      "${rocmPath}/lib"
+      "--set-default"
+      "HIP_PATH"
+      "${rocmPath}"
+      "--set-default"
+      "ROCM_PATH"
+      "${rocmPath}"
+    ];
+
+  # The Makefile expects a single ROCM_PATH that provides hipconfig,
+  # hipcc, amdhip64, hipblas, and rocblas. clr ships hipconfig plus the
+  # HIP/LLVM compiler, but hipconfig is wrapped with ROCM_PATH=clr so
+  # `hipconfig -C` never emits hipblas/rocblas/hipblas-common include
+  # flags
+  rocmBuildInputs = with rocmPackages; [
+    clr
+    hipblas
+    hipblas-common
+    rocblas
   ];
 
+  rocmPath = buildEnv {
+    name = "rocm-path";
+    paths = rocmBuildInputs;
+  };
+
   runtimePath = [ tk ];
 
   makeWrapperArgs = [
@@ -67,13 +106,20 @@ let
     "koboldcpp_noavx2"
   ]
   ++ lib.optionals cublasSupport [ "koboldcpp_cublas" ]
+  ++ lib.optionals rocmSupport [ "koboldcpp_hipblas" ]
   ++ lib.optionals vulkanSupport [ "koboldcpp_vulkan" ]
   ++ lib.optionals (vulkanSupport && stdenv.hostPlatform.isx86) [
     "koboldcpp_vulkan_failsafe"
     "koboldcpp_vulkan_noavx2"
   ];
 
-  effectiveStdenv = if cublasSupport then cudaPackages.backendStdenv else stdenv;
+  effectiveStdenv =
+    if cublasSupport then
+      cudaPackages.backendStdenv
+    else if rocmSupport then
+      rocmPackages.stdenv
+    else
+      stdenv;
 
   metalFailsafe = stdenv.mkDerivation {
     pname = "koboldcpp-macos-failsafe";
@@ -115,6 +161,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     autoAddDriverRunpath
     cudaPackages.cuda_nvcc
   ]
+  ++ lib.optionals rocmSupport [ rocmPackages.clr ]
   ++ lib.optionals vulkanSupport [ shaderc ];
 
   pythonInputs = builtins.attrValues { inherit (python3Packages) tkinter customtkinter packaging; };
@@ -128,16 +175,23 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cudaPackages.cuda_cudart
     cudaPackages.cccl
   ]
+  ++ lib.optionals rocmSupport rocmBuildInputs
   ++ lib.optionals vulkanSupport [
     vulkan-loader
   ];
 
   pythonPath = finalAttrs.pythonInputs;
 
-  env = lib.optionalAttrs vulkanSupport {
-    # The shader generator prefers bundled glslc-linux when this is set
-    LLAMA_USE_BUNDLED_GLSLC = "";
-  };
+  env =
+    lib.optionalAttrs rocmSupport {
+      # Keep this as an environment variable so the Makefile can append
+      # its required HIP defines and hipconfig flags
+      HIPFLAGS = "-I${rocmPath}/include";
+    }
+    // lib.optionalAttrs vulkanSupport {
+      # The shader generator prefers bundled glslc-linux when this is set
+      LLAMA_USE_BUNDLED_GLSLC = "";
+    };
 
   makeFlags = [
     "LLAMA_PORTABLE=1"
@@ -148,6 +202,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "CUBLASLD_FLAGS=-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs -lcuda -lcublas -lcudart -lcublasLt -lpthread -ldl -lrt"
     "NVCCFLAGS=--forward-unknown-to-host-compiler -use_fast_math -extended-lambda -Wno-deprecated-gpu-targets -DKCPP_LIMIT_CUDA_MAX_ARCH=${cudaMaxArch} ${cudaPackages.flags.gencodeString}"
   ]
+  ++ lib.optionals rocmSupport [
+    "LLAMA_HIPBLAS=1"
+    "ROCM_PATH=${rocmPath}"
+    "HCC=${rocmPath}/bin/hipcc"
+    "HCXX=${rocmPath}/bin/hipcc"
+    "GPU_TARGETS=${builtins.concatStringsSep " " rocmGpuTargets}"
+  ]
   ++ lib.optionals vulkanSupport [
     "LLAMA_VULKAN=1"
     "LLAMA_USE_BUNDLED_GLSLC="
@@ -185,6 +246,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       ${lib.escapeShellArgs makeWrapperArgs}
   '';
 
+  requiredSystemFeatures = lib.optionals rocmSupport [ "big-parallel" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -202,7 +265,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       _4evy
     ];
     platforms = if metalSupport then lib.platforms.darwin else lib.platforms.unix;
-    badPlatforms = lib.optionals cublasSupport lib.platforms.darwin;
+    badPlatforms = lib.optionals (cublasSupport || rocmSupport) lib.platforms.darwin;
     broken = metalSupport && !effectiveStdenv.hostPlatform.isDarwin;
   };
 })
