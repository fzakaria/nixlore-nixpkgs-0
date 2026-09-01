From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvapich: add rocm and cuda support
Date: Tue, 01 Sep 2026 13:53:58 +0000
Message-ID: <558805.patch.2ba77e1f3c7e@nixpkgs.nixlore.dev>
In-Reply-To: <558805@nixpkgs.nixlore.dev>
References: <558805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558805/commits/2ba77e1f3c7e41c16c7a9616d6f1e3be007e69e7
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvapich/package.nix | 40 ++++++++++++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mv/mvapich/package.nix b/pkgs/by-name/mv/mvapich/package.nix
index be7e3a61085a..cd180edb0808 100644
--- a/pkgs/by-name/mv/mvapich/package.nix
+++ b/pkgs/by-name/mv/mvapich/package.nix
@@ -15,10 +15,18 @@
   zlib,
   makeWrapper,
   python3,
+  config,
+  autoAddDriverRunpath,
   # InfiniBand dependencies
   ucx,
   # OmniPath dependencies
   libfabric,
+  # CUDA support
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
+  # ROCm support
+  rocmSupport ? config.rocmSupport,
+  rocmPackages,
   # Compile with slurm as a process manager
   useSlurm ? false,
   # Network backend for MVAPICH2
@@ -29,6 +37,7 @@ assert builtins.elem network [
   "ucx"
   "ofi"
 ];
+assert cudaSupport -> !rocmSupport;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvapich";
@@ -52,6 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     gfortran
     python3
     removeReferencesTo
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+    autoAddDriverRunpath
   ];
 
   buildInputs = [
@@ -68,7 +81,17 @@ stdenv.mkDerivation (finalAttrs: {
     rdma-core
     libfabric
   ]
-  ++ lib.optional useSlurm slurm;
+  ++ lib.optional useSlurm slurm
+  ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
+  ++ lib.optionals rocmSupport (
+    with rocmPackages;
+    [
+      rocm-core
+      rocm-runtime
+      rocm-device-libs
+      clr
+    ]
+  );
 
   configureFlags = [
     "--with-pm=hydra"
@@ -83,8 +106,19 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (network == "ofi") [
     "--with-device=ch4:ofi"
+  ]
+  ++ lib.optionals cudaSupport [
+    "--with-cuda=${lib.getBin cudaPackages.cuda_nvcc}"
+    "--with-cuda-include=${lib.getDev cudaPackages.cuda_cudart}/include"
+    "--with-cuda-lib=${lib.getLib cudaPackages.cuda_cudart}/lib"
+  ]
+  ++ lib.optionals rocmSupport [
+    "--with-hip=${rocmPackages.clr}"
   ];
 
+  # Fake libcuda.so (the real one is deployed impurely)
+  env.LDFLAGS = lib.optionalString cudaSupport "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs";
+
   doCheck = false; # requires bindir/bin/mpicc before install is run
 
   postInstall = ''
@@ -116,6 +150,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru = {
+    inherit cudaSupport rocmSupport;
+  };
+
   meta = {
     description = "MPI-3.1 implementation optimized for Infiband and OmniPath transport";
     homepage = "https://mvapich.cse.ohio-state.edu";
