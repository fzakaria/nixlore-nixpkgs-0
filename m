From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] koboldcpp: use explicit ROCm library paths
Date: Fri, 27 Nov 2026 21:00:45 +0000
Message-ID: <594339.patch.7e88c45036be@nixpkgs.nixlore.dev>
In-Reply-To: <594339@nixpkgs.nixlore.dev>
References: <594339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594339/commits/7e88c45036befd6056e63142822d3cd8a33155a8
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 50 +++++++++------------------
 1 file changed, 16 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index bc6437f220c8..0b4db4d3afd5 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  buildEnv,
   buildPackages,
   cacert,
   cloudflared,
@@ -65,35 +64,12 @@ let
     # list need not be sorted, then convert it to a Makefile flag value
     toString (10 * lib.foldl' lib.max 0 cudaArchitectures);
 
-  libraryPathWrapperArgs = lib.optionals (rocmSupport && stdenv.hostPlatform.isLinux) [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    "${rocmPath}/lib"
-    "--set-default"
-    "HIP_PATH"
-    "${rocmPath}"
-    "--set-default"
-    "ROCM_PATH"
-    "${rocmPath}"
-  ];
-
-  # The Makefile expects a single ROCM_PATH that provides hipconfig, hipcc,
-  # amdhip64, hipblas, and rocblas. clr ships hipconfig plus the HIP/LLVM
-  # compiler, but hipconfig is wrapped with ROCM_PATH=clr so `hipconfig -C`
-  # never emits hipblas/rocblas/hipblas-common include flags
-  rocmBuildInputs = with rocmPackages; [
-    clr
+  rocmBlasInputs = with rocmPackages; [
     hipblas
     hipblas-common
     rocblas
   ];
 
-  rocmPath = buildEnv {
-    name = "rocm-path";
-    paths = rocmBuildInputs;
-  };
-
   runtimePath = [
     cloudflared
     curl
@@ -115,8 +91,7 @@ let
     "--set-default"
     "SSL_CERT_FILE"
     "${cacert}/etc/ssl/certs/ca-bundle.crt"
-  ]
-  ++ libraryPathWrapperArgs;
+  ];
 
   libraries = [
     "koboldcpp_default"
@@ -259,7 +234,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       cudaPackages.cuda_cudart
       cudaPackages.cccl
     ]
-    ++ lib.optionals rocmSupport rocmBuildInputs
+    ++ lib.optionals rocmSupport ([ rocmPackages.clr ] ++ rocmBlasInputs)
     ++ lib.optionals vulkanSupport [
       vulkan-loader
     ];
@@ -268,9 +243,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   env =
     lib.optionalAttrs rocmSupport {
-      # Keep this as an environment variable so the Makefile can append
-      # its required HIP defines and hipconfig flags
-      HIPFLAGS = "-I${rocmPath}/include";
+      # hipconfig in clr provides HIP's own includes, not the BLAS headers
+      HIPFLAGS = lib.concatMapStringsSep " " (pkg: "-I${lib.getDev pkg}/include") rocmBlasInputs;
     }
     // lib.optionalAttrs vulkanSupport {
       # The shader generator prefers bundled glslc-linux when this is set
@@ -287,9 +261,17 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals rocmSupport [
       "LLAMA_HIPBLAS=1"
-      "ROCM_PATH=${rocmPath}"
-      "HCC=${rocmPath}/bin/hipcc"
-      "HCXX=${rocmPath}/bin/hipcc"
+      "ROCM_PATH=${rocmPackages.clr}"
+      "ROCM_LIB_PATH=${
+        lib.concatMapStringsSep " " (pkg: "${lib.getLib pkg}/lib") (
+          with rocmPackages;
+          [
+            clr
+            hipblas
+            rocblas
+          ]
+        )
+      }"
       "GPU_TARGETS=${builtins.concatStringsSep " " rocmGpuTargets}"
     ]
     ++ lib.optionals vulkanSupport [
