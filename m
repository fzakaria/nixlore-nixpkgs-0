From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfp: propagate openmp
Date: Tue, 25 Nov 2025 08:59:05 +0000
Message-ID: <464852.patch.009409fc5efe@nixpkgs.nixlore.dev>
In-Reply-To: <464852@nixpkgs.nixlore.dev>
References: <464852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464852/commits/009409fc5efed2ccdab1849edc7883761122b070
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adios2/package.nix |  6 +-----
 pkgs/by-name/zf/zfp/package.nix    | 11 ++++++++++-
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
index f5d73d9695b3..ffec3ff21f42 100644
--- a/pkgs/by-name/ad/adios2/package.nix
+++ b/pkgs/by-name/ad/adios2/package.nix
@@ -105,11 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform ucx) ucx
   ++ lib.optional (stdenv.hostPlatform.isLoongArch64) libffi
-  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform zfp) zfp
-  # openmp required by zfp
-  ++ lib.optional (
-    lib.meta.availableOn stdenv.hostPlatform zfp && stdenv.cc.isClang
-  ) llvmPackages.openmp;
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform zfp) zfp;
 
   propagatedBuildInputs =
     lib.optional mpiSupport mpi
diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index a4aee973dd84..fffc9ccd8db1 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -8,6 +8,7 @@
   python3Packages,
   stdenv,
   config,
+  testers,
   enableCfp ? true,
   enableCuda ? config.cudaSupport,
   enableFortran ? builtins.elem stdenv.hostPlatform.system gfortran.meta.platforms,
@@ -38,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optional enableCuda cudatoolkit
     ++ lib.optional enableFortran gfortran
-    ++ lib.optional enableOpenMP llvmPackages.openmp
     ++ lib.optionals enablePython (
       with python3Packages;
       [
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     );
 
+  propagatedBuildInputs = lib.optional (enableOpenMP && stdenv.cc.isClang) llvmPackages.openmp;
+
   # compile CUDA code for all extant GPUs so the binary will work with any GPU
   # and driver combination. to be ultimately solved upstream:
   # https://github.com/LLNL/zfp/issues/178
@@ -69,6 +71,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.tests = {
+    cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "zfp" ];
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     homepage = "https://computing.llnl.gov/projects/zfp";
     description = "Library for random-access compression of floating-point arrays";
