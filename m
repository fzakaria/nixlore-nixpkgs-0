From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda-samples: Build cuda-samples 13.0 for CUDA 13
Date: Fri, 07 Nov 2025 21:13:58 +0000
Message-ID: <459573.patch.f147c87570b8@nixpkgs.nixlore.dev>
In-Reply-To: <459573@nixpkgs.nixlore.dev>
References: <459573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459573/commits/f147c87570b87621c7209400287fa7111202d350
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add fixups for the 13.0 release of cuda-samples and build it when
targeting CUDA 13.
---
 .../cuda-modules/packages/cuda-samples.nix    | 33 ++++++++++++++++---
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda-samples.nix b/pkgs/development/cuda-modules/packages/cuda-samples.nix
index e77ca8eda743..ff231c8c8c89 100644
--- a/pkgs/development/cuda-modules/packages/cuda-samples.nix
+++ b/pkgs/development/cuda-modules/packages/cuda-samples.nix
@@ -3,6 +3,7 @@
   _cuda,
   cmake,
   cuda_cccl,
+  cuda_culibos,
   cuda_cudart,
   cuda_nvcc,
   cuda_nvrtc,
@@ -29,7 +30,7 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
   pname = "cuda-samples";
-  version = "12.8";
+  version = if cudaAtLeast "13" then "13.0" else "12.8";
 
   # We should be able to use samples from the latest version of CUDA
   # on most of the CUDA package sets we have.
@@ -38,10 +39,17 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "NVIDIA";
     repo = "cuda-samples";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ba0Fi0v/sQ+1iJ4mslgyIAE+oK5KO0lMoTQCC91vpiA=";
+    hash = lib.getAttr finalAttrs.version {
+      "13.0" = "sha256-bOcAE/OzOI6MWTh+bFZfq1en6Yawu+HI8W+xK+XaCqg=";
+      "12.8" = "sha256-Ba0Fi0v/sQ+1iJ4mslgyIAE+oK5KO0lMoTQCC91vpiA=";
+    };
   };
 
   prePatch =
+    let
+      samplesAtLeast = lib.versionAtLeast finalAttrs.version;
+      samplesOlder = lib.versionOlder finalAttrs.version;
+    in
     # https://github.com/NVIDIA/cuda-samples/issues/333
     ''
       nixLog "removing sample 0_Introduction/UnifiedMemoryStreams which requires OpenMP support for CUDA"
@@ -52,7 +60,7 @@ backendStdenv.mkDerivation (finalAttrs: {
           '# add_subdirectory(UnifiedMemoryStreams)'
     ''
     # This sample tries to use a relative path, which doesn't work for our splayed installation.
-    + ''
+    + lib.optionalString (samplesOlder "13") ''
       nixLog "patching sample 0_Introduction/matrixMul_nvrtc"
       substituteInPlace \
         "$NIX_BUILD_TOP/$sourceRoot/Samples/0_Introduction/matrixMul_nvrtc/CMakeLists.txt" \
@@ -66,6 +74,20 @@ backendStdenv.mkDerivation (finalAttrs: {
           "\''${CUDAToolkit_BIN_DIR}/../include/cuda" \
           "${lib.getOutput "include" cuda_cccl}/include/cuda"
     ''
+    + lib.optionalString (samplesAtLeast "13") ''
+      nixLog "patching sample 0_Introduction/matrixMul_nvrtc"
+      substituteInPlace \
+        "$NIX_BUILD_TOP/$sourceRoot/Samples/0_Introduction/matrixMul_nvrtc/CMakeLists.txt" \
+        --replace-fail \
+          "\''${CUDA_INCLUDE_DIR}/cooperative_groups" \
+          "${lib.getOutput "include" cuda_cudart}/include/cooperative_groups" \
+        --replace-fail \
+          "\''${CUDA_INCLUDE_DIR}/cccl/nv" \
+          "${lib.getOutput "include" cuda_cccl}/include/nv" \
+        --replace-fail \
+          "\''${CUDA_INCLUDE_DIR}/cccl/cuda" \
+          "${lib.getOutput "include" cuda_cccl}/include/cuda"
+    ''
     # These three samples give undefined references, like
     # nvlink error   : Undefined reference to '__cudaCDP2Free' in 'CMakeFiles/cdpBezierTessellation.dir/BezierLineCDP.cu.o'
     # nvlink error   : Undefined reference to '__cudaCDP2Malloc' in 'CMakeFiles/cdpBezierTessellation.dir/BezierLineCDP.cu.o'
@@ -108,7 +130,7 @@ backendStdenv.mkDerivation (finalAttrs: {
           "add_subdirectory(jitLto)" \
           "# add_subdirectory(jitLto)"
     ''
-    + lib.optionalString (cudaAtLeast "12.4") ''
+    + lib.optionalString (samplesOlder "13") ''
       nixLog "patching sample 4_CUDA_Libraries/jitLto to use correct path to libnvJitLink.so"
       substituteInPlace \
         "$NIX_BUILD_TOP/$sourceRoot/Samples/4_CUDA_Libraries/jitLto/CMakeLists.txt" \
@@ -172,7 +194,8 @@ backendStdenv.mkDerivation (finalAttrs: {
     libnpp
     libnvjitlink
     libnvjpeg
-  ];
+  ]
+  ++ lib.optionals (cudaAtLeast "13") [ cuda_culibos ];
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
