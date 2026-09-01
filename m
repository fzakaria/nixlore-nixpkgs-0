From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: add rocm support
Date: Tue, 01 Sep 2026 13:51:55 +0000
Message-ID: <558804.patch.9ecb8c7e6d61@nixpkgs.nixlore.dev>
In-Reply-To: <558804@nixpkgs.nixlore.dev>
References: <558804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558804/commits/9ecb8c7e6d61b9e81e212609b4b29455126c638a
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmpi/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
index 287fc4667dad..66f58919896c 100644
--- a/pkgs/by-name/op/openmpi/package.nix
+++ b/pkgs/by-name/op/openmpi/package.nix
@@ -24,6 +24,9 @@
   # Enable CUDA support
   cudaSupport ? config.cudaSupport,
   cudaPackages,
+  # Enable ROCm support
+  rocmSupport ? config.rocmSupport,
+  rocmPackages,
   # Enable the Sun Grid Engine bindings
   enableSGE ? false,
   # Pass PATH/LD_LIBRARY_PATH to point to current mpirun by default
@@ -38,6 +41,8 @@
   avxOptions ? { },
 }:
 
+assert cudaSupport -> !rocmSupport;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmpi";
   version = "5.0.10";
@@ -94,6 +99,15 @@ stdenv.mkDerivation (finalAttrs: {
     ucc
   ]
   ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
+  ++ lib.optionals rocmSupport (
+    with rocmPackages;
+    [
+      rocm-core
+      rocm-runtime
+      rocm-device-libs
+      clr
+    ]
+  )
   ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isFreeBSD) [ rdma-core ]
   # needed for internal pmix
   ++ lib.optionals (!stdenv.hostPlatform.isLinux) [ python3 ]
@@ -129,11 +143,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeatureAs cudaSupport "cuda" (lib.getOutput "include" cudaPackages.cuda_cudart))
     (lib.withFeatureAs cudaSupport "cuda-libdir" "${lib.getLib cudaPackages.cuda_cudart}/lib")
     (lib.enableFeature cudaSupport "dlopen")
+    (lib.withFeatureAs rocmSupport "rocm" rocmPackages.clr)
     (lib.withFeatureAs fabricSupport "psm2" (lib.getDev libpsm2))
     (lib.withFeatureAs fabricSupport "ofi" (lib.getDev libfabric))
     # The flag --without-ofi-libdir is not supported from some reason, so we
     # don't use lib.withFeatureAs
   ]
+  ++ lib.optionals rocmSupport [ "--with-rocm-libdir=${lib.getLib rocmPackages.clr}/lib" ]
   ++ lib.optionals fabricSupport [ "--with-ofi-libdir=${lib.getLib libfabric}/lib" ];
 
   enableParallelBuilding = true;
@@ -265,7 +281,7 @@ stdenv.mkDerivation (finalAttrs: {
       avx2 = stdenv.hostPlatform.avx2Support;
       avx512 = stdenv.hostPlatform.avx512Support;
     };
-    inherit cudaSupport;
+    inherit cudaSupport rocmSupport;
     cudatoolkit = cudaPackages.cudatoolkit; # For backward compatibility only
   };
 
