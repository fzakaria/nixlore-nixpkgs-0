From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Sun, 15 Mar 2026 08:50:17 +0000
Message-ID: <500021.patch.3e7194c6c8ca@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021/commits/3e7194c6c8ca17da6a6952a7099df1a05c8a59ca
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/aqlprofile/default.nix       |  32 ++--
 pkgs/development/rocm-modules/clr/default.nix |  41 ++---
 pkgs/development/rocm-modules/default.nix     |  12 +-
 .../rocm-modules/fetchRocmMonorepoSource.nix  |  31 ++++
 .../rocm-modules/hip-common/default.nix       |  43 ++---
 .../rocm-modules/hipblas-common/default.nix   |  42 +++--
 .../rocm-modules/hipblas/default.nix          |  42 +++--
 .../rocm-modules/hipblaslt/default.nix        |  49 +++---
 .../rocm-modules/hipcub/default.nix           |  43 ++---
 .../rocm-modules/hipfft/default.nix           |  44 ++---
 .../rocm-modules/hiprand/default.nix          |  43 ++---
 .../rocm-modules/hipsolver/default.nix        |  43 ++---
 .../rocm-modules/hipsparse/default.nix        |  39 +++--
 .../rocm-modules/miopen/default.nix           |  35 ++--
 pkgs/development/rocm-modules/miopen/kdbs.nix |   2 +-
 .../rocm-modules/miopen/update-kdbs.sh        |  60 +++++++
 .../development/rocm-modules/miopen/update.sh |  48 ------
 pkgs/development/rocm-modules/rdc/default.nix |  41 ++---
 .../rocm-modules/rocblas/default.nix          |  44 ++---
 .../rocm-modules/rocfft/default.nix           |  44 ++---
 .../rocm-modules/rocm-core/default.nix        |  38 +++--
 .../rocm-modules/rocm-runtime/default.nix     |  43 ++---
 .../rocm-modules/rocm-smi/default.nix         |  43 ++---
 .../rocm-modules/rocminfo/default.nix         |  43 ++---
 .../rocm-modules/rocprim/default.nix          |  43 ++---
 .../rocprofiler-register/default.nix          |  45 ++---
 .../rocm-modules/rocprofiler/default.nix      |  42 ++---
 .../rocm-modules/rocrand/default.nix          |  43 ++---
 .../rocm-modules/rocsolver/default.nix        |  42 +++--
 .../rocm-modules/rocsparse/default.nix        |  49 +++---
 .../rocm-modules/rocthrust/default.nix        |  43 ++---
 .../rocm-modules/roctracer/default.nix        |  39 +++--
 .../rocm-modules/rocwmma/default.nix          |  43 ++---
 .../rocm-modules/tensile/default.nix          |  40 +++--
 .../rocm-modules/update-rocm-monorepos.sh     | 161 ++++++++++++++++++
 35 files changed, 943 insertions(+), 592 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/fetchRocmMonorepoSource.nix
 create mode 100755 pkgs/development/rocm-modules/miopen/update-kdbs.sh
 delete mode 100755 pkgs/development/rocm-modules/miopen/update.sh
 create mode 100755 pkgs/development/rocm-modules/update-rocm-monorepos.sh

diff --git a/pkgs/development/rocm-modules/aqlprofile/default.nix b/pkgs/development/rocm-modules/aqlprofile/default.nix
index 3b11e86862d5..eb38e3e43053 100644
--- a/pkgs/development/rocm-modules/aqlprofile/default.nix
+++ b/pkgs/development/rocm-modules/aqlprofile/default.nix
@@ -1,21 +1,33 @@
 {
   lib,
   stdenv,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   clr,
   cmake,
-  fetchFromGitHub,
 }:
 
+let
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/aqlprofile";
+    hash = "sha256-Lb4VToGEvFi9UEb89GNzeTFQA4Zm3mx4zYi8EZnrZZ4=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
 stdenv.mkDerivation {
   pname = "aqlprofile";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "aqlprofile";
-    tag = "rocm-7.2.0";
-    hash = "sha256-MAZUHo52gb0aZSFnKugMlXxcDkmMwhy1AFF1RDRgRVk=";
-  };
+  inherit (source) version src sourceRoot;
 
   env.CXXFLAGS = "-DROCP_LD_AQLPROFILE=1";
 
@@ -25,8 +37,8 @@ stdenv.mkDerivation {
   ];
 
   meta = {
+    inherit (source) homepage;
     description = "AQLPROFILE library for AMD HSA runtime API extension support";
-    homepage = "https://github.com/ROCm/aqlprofile/";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/rocm-modules/clr/default.nix b/pkgs/development/rocm-modules/clr/default.nix
index 8592f361199b..26697ae1364e 100644
--- a/pkgs/development/rocm-modules/clr/default.nix
+++ b/pkgs/development/rocm-modules/clr/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
   stdenv,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   callPackage,
-  fetchFromGitHub,
   fetchpatch,
-  rocmUpdateScript,
   makeWrapper,
   cmake,
   perl,
@@ -35,7 +35,22 @@
 }:
 
 let
-  inherit (rocm-core) ROCM_LIBPATCH_VERSION;
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/clr";
+    hash = "sha256-faehhFOvGvXsCWpkvkMhoDBVFwj28y805yHZjB9rTJ8=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
   # HIP_CLANG_PATH or ROCM_PATH/llvm
   # Note: relying on ROCM_PATH/llvm is bad for cross
   hipClang = symlinkJoin {
@@ -70,7 +85,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clr";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -80,13 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "clr";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-zz2O4Qsl1zXMC25L714azsFR2PROAvdpjgKhRolmt1w=";
-  };
-
   nativeBuildInputs = [
     makeWrapper
     cmake
@@ -190,7 +198,7 @@ stdenv.mkDerivation (finalAttrs: {
     export HIP_DEVICE_LIB_PATH="${rocm-device-libs}/amdgcn/bitcode"
     export NIX_CC_USE_RESPONSE_FILE=0
     export HIP_CLANG_PATH="${hipClangPath}"
-    export ROCM_LIBPATCH_VERSION="${ROCM_LIBPATCH_VERSION}"
+    export ROCM_LIBPATCH_VERSION="${rocm-core.ROCM_LIBPATCH_VERSION}"
     export HSA_PATH="${rocm-runtime}"' > $out/nix-support/setup-hook
 
     # Just link rocminfo, it's easier
@@ -255,13 +263,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     inherit hipClangPath;
 
-    updateScript = rocmUpdateScript {
-      name = finalAttrs.pname;
-      inherit (finalAttrs.src) owner;
-      inherit (finalAttrs.src) repo;
-      page = "tags?per_page=4";
-    };
-
     impureTests = {
       # bash $(nix-build -A rocmPackages.clr.impureTests.rocm-smi)
       rocm-smi = callPackage ./test-rocm-smi.nix {
@@ -323,8 +324,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    inherit (source) homepage;
     description = "AMD Common Language Runtime for hipamd, opencl, and rocclr";
-    homepage = "https://github.com/ROCm/clr";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ lovesegfault ];
     teams = [ lib.teams.rocm ];
diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
index c89340f298ba..a4db55b16276 100644
--- a/pkgs/development/rocm-modules/default.nix
+++ b/pkgs/development/rocm-modules/default.nix
@@ -4,7 +4,6 @@
   callPackage,
   newScope,
   symlinkJoin,
-  fetchFromGitHub,
   boost179,
   opencv,
   python3Packages,
@@ -29,6 +28,9 @@ let
 
       rocmUpdateScript = self.callPackage ./update.nix { };
 
+      rocmVersion = "7.2.0";
+      fetchRocmMonorepoSource = self.callPackage ./fetchRocmMonorepoSource.nix { };
+
       ## ROCm ##
       llvm = lib.recurseIntoAttrs (
         callPackage ./llvm/default.nix {
@@ -58,7 +60,10 @@ let
       };
 
       rocm-smi = pyPackages.callPackage ./rocm-smi {
-        inherit (self) rocmUpdateScript;
+        inherit (self)
+          fetchRocmMonorepoSource
+          rocmVersion
+          ;
       };
 
       aqlprofile = self.callPackage ./aqlprofile { };
@@ -128,7 +133,8 @@ let
 
       tensile = pyPackages.callPackage ./tensile {
         inherit (self)
-          rocmUpdateScript
+          fetchRocmMonorepoSource
+          rocmVersion
           clr
           ;
       };
diff --git a/pkgs/development/rocm-modules/fetchRocmMonorepoSource.nix b/pkgs/development/rocm-modules/fetchRocmMonorepoSource.nix
new file mode 100644
index 000000000000..9f9e4d047fc5
--- /dev/null
+++ b/pkgs/development/rocm-modules/fetchRocmMonorepoSource.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  rocmVersion,
+}:
+
+{
+  repo,
+  hash,
+  sourceSubdir,
+  version ? rocmVersion,
+  fetchSubmodules ? false,
+  includeShared ? lib.hasPrefix "projects/" sourceSubdir,
+  postFetch ? null,
+}:
+
+fetchFromGitHub (
+  {
+    owner = "ROCm";
+    inherit
+      fetchSubmodules
+      hash
+      repo
+      ;
+    rev = "rocm-${version}";
+    sparseCheckout = lib.unique ([ sourceSubdir ] ++ lib.optional includeShared "shared");
+  }
+  // lib.optionalAttrs (postFetch != null) {
+    inherit postFetch;
+  }
+)
diff --git a/pkgs/development/rocm-modules/hip-common/default.nix b/pkgs/development/rocm-modules/hip-common/default.nix
index cc9b3a4e71d5..affbaf6b46ec 100644
--- a/pkgs/development/rocm-modules/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/hip-common/default.nix
@@ -1,20 +1,31 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hip-common";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "HIP";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-eQ+jHc6MlZePPIwJQMB8NKiEcE26i83+U21vKgfGFFM=";
+let
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/hip";
+    hash = "sha256-SpGJi4Qc7rDwNJgtjHU48wrRpVW7odbLXydLlrMnZ1U=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
   };
+in
+stdenv.mkDerivation {
+  pname = "hip-common";
+  inherit (source) version src sourceRoot;
 
   dontConfigure = true;
   dontBuild = true;
@@ -28,18 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "C++ Heterogeneous-Compute Interface for Portability";
-    homepage = "https://github.com/ROCm/HIP";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ lovesegfault ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/hipblas-common/default.nix b/pkgs/development/rocm-modules/hipblas-common/default.nix
index c5c2bf902abe..8f4f6fbe7294 100644
--- a/pkgs/development/rocm-modules/hipblas-common/default.nix
+++ b/pkgs/development/rocm-modules/hipblas-common/default.nix
@@ -1,21 +1,32 @@
 {
   lib,
   stdenv,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
-  fetchFromGitHub,
   rocm-cmake,
-  rocmUpdateScript,
 }:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hipblas-common";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "hipBLAS-common";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-oOelDrk7TLe9/17fzaw6CDPL4MGAoITJL90ahHzhaAE=";
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/hipblas-common";
+    hash = "sha256-hZqgZz9sDHXSNFCRZQ242YLZChR82c0KpBx51oflV7o=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
   };
+in
+stdenv.mkDerivation {
+  pname = "hipblas-common";
+  inherit (source) version src sourceRoot;
 
   nativeBuildInputs = [
     cmake
@@ -27,16 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
   meta = {
+    inherit (source) homepage;
     description = "Common files shared by hipBLAS and hipBLASLt";
-    homepage = "https://github.com/ROCm/hipBLASlt";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/hipblas/default.nix b/pkgs/development/rocm-modules/hipblas/default.nix
index 0138aa5fe84f..37cc634bbc4c 100644
--- a/pkgs/development/rocm-modules/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/hipblas/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   clr,
@@ -21,10 +21,28 @@
   hipblas,
 }:
 
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/hipblas";
+    hash = "sha256-7D9pTDADg1x689sPCSXFx/MWQpe49AVtscdgKKpo490=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
 # Can also use cuBLAS
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "hipblas";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -39,13 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     "sample"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "hipBLAS";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-w7myy4FO2vKm91OOfSGWO3bxR8jAvjU68oqI7aJX82c=";
-  };
-
   postPatch = ''
     substituteInPlace library/CMakeLists.txt \
       --replace-fail "find_package(Git REQUIRED)" ""
@@ -110,11 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
       rmdir $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
   passthru.tests.hipblas-tested = hipblas.override {
     buildTests = true;
     buildBenchmarks = true;
@@ -122,10 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    inherit (source) homepage;
     description = "ROCm BLAS marshalling library";
-    homepage = "https://github.com/ROCm/hipBLAS";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/hipblaslt/default.nix b/pkgs/development/rocm-modules/hipblaslt/default.nix
index f1511cc81264..c041cfd0aa6b 100644
--- a/pkgs/development/rocm-modules/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/hipblaslt/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   rocm-smi,
@@ -25,7 +26,6 @@
   jemalloc,
   zlib,
   zstd,
-  rocmUpdateScript,
   buildTests ? false,
   buildSamples ? false,
   # hipblaslt supports only devices with MFMA or WMMA
@@ -67,26 +67,29 @@ let
   # maybe we improve the toolchain to use config files + assemble a sysroot
   # so system wide include assumptions work
   cFlags = "-Wno-switch -fopenmp -I${lib.getDev zstd}/include -I${amd-blis}/include/blis/ -I${lib.getDev msgpack-cxx}/include";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hipblaslt${clr.gpuArchSuffix}";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
+  source = rec {
     repo = "rocm-libraries";
-    rev = "rocm-${finalAttrs.version}";
+    version = rocmVersion;
+    sourceSubdir = "projects/hipblaslt";
     hash = "sha256-+yaOUA8hzRPnz14Cmp2BbfIS5811PgMcHQLY2+FatMU=";
-    sparseCheckout = [
-      "projects/hipblaslt"
-      "shared"
-    ];
-    # Compress the 5ish GiB of yaml files so this .src is under output size limit
-    postFetch = ''
-      find $out -name '*.yaml' -path '*/Tensile/Logic/*' -exec ${lib.getExe zstd} --rm {} \;
-    '';
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+      postFetch = ''
+        find $out -name '*.yaml' -path '*/Tensile/Logic/*' -exec ${lib.getExe zstd} --rm {} \;
+      '';
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
   };
-  sourceRoot = "${finalAttrs.src.name}/projects/hipblaslt";
+in
+stdenv.mkDerivation {
+  pname = "hipblaslt${clr.gpuArchSuffix}";
+  inherit (source) version src sourceRoot;
   env.CXX = compiler;
   env.CFLAGS = cFlags;
   env.CXXFLAGS = cFlags;
@@ -245,15 +248,11 @@ stdenv.mkDerivation (finalAttrs: {
   # and are fine ignoring it at runtime if it's not supported
   # so we have to support building an empty hipblaslt
   passthru.supportsTargetArches = supportsTargetArches;
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner repo;
-  };
   meta = {
+    inherit (source) homepage;
     description = "Library that provides general matrix-matrix operations with a flexible API";
-    homepage = "https://github.com/ROCm/hipBLASlt";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/hipcub/default.nix b/pkgs/development/rocm-modules/hipcub/default.nix
index 75a9edb5934d..d4f73b191b3b 100644
--- a/pkgs/development/rocm-modules/hipcub/default.nix
+++ b/pkgs/development/rocm-modules/hipcub/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   rocprim,
@@ -15,9 +15,27 @@
 }:
 
 # CUB can also be used as a backend instead of rocPRIM.
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/hipcub";
+    hash = "sha256-YZsUU1GujXV094+0+n92SyK692wHZCVE7fFWAdLU9eA=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "hipcub";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -29,13 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     "benchmark"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "hipCUB";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-hIIpU1E/X6bPIhFfauNLPnFNBYSwtoxZV335Huw9fCA=";
-  };
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -83,17 +94,11 @@ stdenv.mkDerivation (finalAttrs: {
       rmdir $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "Thin wrapper library on top of rocPRIM or CUB";
-    homepage = "https://github.com/ROCm/hipCUB";
     license = with lib.licenses; [ bsd3 ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/hipfft/default.nix b/pkgs/development/rocm-modules/hipfft/default.nix
index c0e9d4284dc7..027301d30d35 100644
--- a/pkgs/development/rocm-modules/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/hipfft/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   clr,
@@ -19,9 +19,27 @@
 }:
 
 # Can also use cuFFT
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/hipfft";
+    hash = "sha256-8HhNoTI0uuZ8aVii+vujUDqqWNuKmKs+csmwbCD+qRc=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "hipfft";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -36,14 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     "sample"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "hipFFT";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-5zeL3o/Dfh0iyZOj5CHyfEQdFNehD2BLmllnZRdpsQI=";
-    fetchSubmodules = true;
-  };
-
   nativeBuildInputs = [
     clr
     cmake
@@ -104,17 +114,11 @@ stdenv.mkDerivation (finalAttrs: {
       rmdir $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "FFT marshalling library";
-    homepage = "https://github.com/ROCm/hipFFT";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/hiprand/default.nix b/pkgs/development/rocm-modules/hiprand/default.nix
index 63f34e625e5a..fd2929c59254 100644
--- a/pkgs/development/rocm-modules/hiprand/default.nix
+++ b/pkgs/development/rocm-modules/hiprand/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   clr,
@@ -12,9 +12,27 @@
   gpuTargets ? clr.localGpuTargets or [ ],
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/hiprand";
+    hash = "sha256-7+qoimAqqxxSdbR5+x1t9gpOMakkvR2zg3K3dredCbw=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "hiprand";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -23,13 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     "test"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "hipRAND";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-mhhwYswewcRYKGoVAB/ZTIY8ubFSlTDXKZFoJpoDf2o=";
-  };
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -61,17 +72,11 @@ stdenv.mkDerivation (finalAttrs: {
     rmdir $out/bin
   '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "HIP wrapper for rocRAND and cuRAND";
-    homepage = "https://github.com/ROCm/hipRAND";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/hipsolver/default.nix b/pkgs/development/rocm-modules/hipsolver/default.nix
index a16a5676921b..39838d2d9cbc 100644
--- a/pkgs/development/rocm-modules/hipsolver/default.nix
+++ b/pkgs/development/rocm-modules/hipsolver/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   clr,
@@ -19,9 +19,27 @@
 }:
 
 # Can also use cuSOLVER
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/hipsolver";
+    hash = "sha256-ZINsCwNTJnqtvl01dFJHBqQJttdH25aTRvBJSagaxco=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "hipsolver";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -36,13 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     "sample"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "hipSOLVER";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-xrzRU3X0zlmK6t8Bz4p5ihnJnadrqiW1BW2HLRDpu1M=";
-  };
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -100,17 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
       rmdir $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "ROCm SOLVER marshalling library";
-    homepage = "https://github.com/ROCm/hipSOLVER";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/hipsparse/default.nix b/pkgs/development/rocm-modules/hipsparse/default.nix
index df2edc82f203..fcb87dcf2c30 100644
--- a/pkgs/development/rocm-modules/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/hipsparse/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   rocsparse,
@@ -17,9 +17,27 @@
 }:
 
 # This can also use cuSPARSE as a backend instead of rocSPARSE
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/hipsparse";
+    hash = "sha256-HhuBrEl97vAnlP80mb7SPscG/pJKmuM2Ea/mw+K3w0Y=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsparse";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -31,13 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     "sample"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "hipSPARSE";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-DmanHHlDny/SweYrSes4xQeWoF6TV+AoThyDHQpz+hQ=";
-  };
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -131,15 +142,9 @@ stdenv.mkDerivation (finalAttrs: {
       } $sample/bin/example_*
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "ROCm SPARSE marshalling library";
-    homepage = "https://github.com/ROCm/hipSPARSE";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/rocm-modules/miopen/default.nix b/pkgs/development/rocm-modules/miopen/default.nix
index 8e173f4ff40e..91a31676f470 100644
--- a/pkgs/development/rocm-modules/miopen/default.nix
+++ b/pkgs/development/rocm-modules/miopen/default.nix
@@ -2,10 +2,11 @@
   lib,
   stdenv,
   callPackage,
-  fetchFromGitHub,
   fetchpatch,
   fetchurl,
   runCommand,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   pkg-config,
   cmake,
   rocm-cmake,
@@ -43,7 +44,6 @@
 let
   # FIXME: cmake files need patched to include this properly
   cFlags = "-Wno-documentation-pedantic --offload-compress -I${hipblas-common}/include -I${hipblas}/include -I${roctracer}/include -I${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
-  version = "7.2.0";
 
   # Targets outside this list will get
   # error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
@@ -65,14 +65,6 @@ let
     "gfx1201"
   ] gpuTargets;
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "MIOpen";
-    rev = "rocm-${version}";
-    hash = "sha256-OwBFzUruHHeJD7n3zLs/NsU5cNEjwkwFgim4m2/1hR0=";
-    fetchSubmodules = true;
-  };
-
   latex = lib.optionalAttrs buildDocs (
     texliveSmall.withPackages (
       ps: with ps; [
@@ -112,10 +104,27 @@ let
         ln -sf ${kdb} ${targetPath}/${name}.kdb
       '') kdbs
     );
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/miopen";
+    hash = "sha256-oZ34cwBVjc9QW+169JvIXTyyPkeOw5oHbjJ0wYYBFu0=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+      fetchSubmodules = true;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
-  inherit version src;
   pname = "miopen";
+  inherit (source) version src sourceRoot;
 
   env.CFLAGS = cFlags;
   env.CXXFLAGS = cFlags;
@@ -301,11 +310,11 @@ stdenv.mkDerivation (finalAttrs: {
       inherit frugally-deep nlohmann_json;
     };
   };
-  passthru.updateScript = ./update.sh;
+  passthru.rocmMonorepo.extraUpdateScript = "update-kdbs.sh";
 
   meta = {
+    inherit (source) homepage;
     description = "Machine intelligence library for ROCm";
-    homepage = "https://github.com/ROCm/MIOpen";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/rocm-modules/miopen/kdbs.nix b/pkgs/development/rocm-modules/miopen/kdbs.nix
index d4156a97324d..00382e732869 100644
--- a/pkgs/development/rocm-modules/miopen/kdbs.nix
+++ b/pkgs/development/rocm-modules/miopen/kdbs.nix
@@ -1,4 +1,4 @@
-# Generated by update.sh
+# Generated by update-kdbs.sh
 {
   gfx1030 = {
     url = "https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5/22/c4bd38cc34d3906add061ee57b099b";
diff --git a/pkgs/development/rocm-modules/miopen/update-kdbs.sh b/pkgs/development/rocm-modules/miopen/update-kdbs.sh
new file mode 100755
index 000000000000..38e3d0cc300c
--- /dev/null
+++ b/pkgs/development/rocm-modules/miopen/update-kdbs.sh
@@ -0,0 +1,60 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix
+# shellcheck shell=bash
+
+set -euo pipefail
+
+gh_curl() {
+  local -a auth_args=()
+
+  if [[ -n ${GITHUB_TOKEN:-} ]]; then
+    auth_args=(-u ":$GITHUB_TOKEN")
+  fi
+
+  curl -fsSL "${auth_args[@]}" "$@"
+}
+
+readonly version=${1:?usage: update-kdbs.sh VERSION}
+readonly bucket=https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+mapfile -t dvc_specs < <(
+  gh_curl "https://api.github.com/repos/ROCm/rocm-libraries/contents/projects/miopen/src/kernels?ref=rocm-${version}" \
+    | jq -r '.[] | select(.name | endswith(".kdb.bz2.dvc")) | [.name, .download_url] | @tsv'
+)
+
+if (( ${#dvc_specs[@]} == 0 )); then
+  echo "No .kdb.bz2.dvc files found for rocm-${version} in ROCm/rocm-libraries." >&2
+  exit 1
+fi
+
+{
+  echo "# Generated by update-kdbs.sh"
+  echo "{"
+
+  for dvc_spec in "${dvc_specs[@]}"; do
+    IFS=$'\t' read -r dvc_file raw_url <<< "$dvc_spec"
+    arch="${dvc_file%.kdb.bz2.dvc}"
+    md5="$(gh_curl "$raw_url" | awk '/- md5:/{print $3}')"
+
+    if [[ -z $md5 ]]; then
+      echo "Could not extract md5 from $raw_url." >&2
+      exit 1
+    fi
+
+    url="${bucket}/${md5:0:2}/${md5:2}"
+    hash="$(nix-prefetch-url --type sha256 --name "${arch}.kdb.bz2" "$url")"
+    sri_hash="$(nix-hash --to-sri --type sha256 "$hash")"
+
+    echo "  $arch: $sri_hash" >&2
+    cat <<EOF
+  $arch = {
+    url = "$url";
+    hash = "$sri_hash";
+  };
+EOF
+  done
+
+  echo "}"
+} > kdbs.nix
diff --git a/pkgs/development/rocm-modules/miopen/update.sh b/pkgs/development/rocm-modules/miopen/update.sh
deleted file mode 100755
index 4baef06dd1b0..000000000000
--- a/pkgs/development/rocm-modules/miopen/update.sh
+++ /dev/null
@@ -1,48 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix common-updater-scripts
-
-set -euo pipefail
-
-gh_curl() { curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sf "$@"; }
-
-version="${1:-$(gh_curl "https://api.github.com/repos/ROCm/MIOpen/releases?per_page=4" \
-  | jq -re 'map(.tag_name // .name)
-    | map(select(test("^rocm-[0-9]+\\.[0-9]+(\\.[0-9]+)?$")))
-    | first | ltrimstr("rocm-")')}"
-
-# main source version
-echo "Updating MIOpen to $version" >&2
-update-source-version rocmPackages.miopen "$version" --ignore-same-hash
-
-# kdbs.nix from s3 bucket
-cd "$(dirname "${BASH_SOURCE[0]}")"
-bucket="https://therock-dvc.s3.amazonaws.com/rocm-libraries/files/md5"
-
-# Fetch directory listing; extract name + download_url for .dvc files
-dvc_entries=$(gh_curl "https://api.github.com/repos/ROCm/MIOpen/contents/src/kernels?ref=rocm-${version}" \
-  | jq -r '.[] | select(.name | endswith(".kdb.bz2.dvc")) | "\(.name)\t\(.download_url)"')
-
-[[ -n "$dvc_entries" ]] || { echo "No .kdb.bz2.dvc files found, upstream likely changed packaging again" >&2; exit 1; }
-
-{
-  echo "# Generated by update.sh"
-  echo "{"
-
-  while IFS=$'\t' read -r dvc_file raw_url; do
-    arch="${dvc_file%.kdb.bz2.dvc}"
-    md5=$(curl -sf "$raw_url" | awk '/- md5:/{print $3}')
-    url="${bucket}/${md5:0:2}/${md5:2}"
-    sri=$(nix --extra-experimental-features nix-command store prefetch-file --json "$url" --name "${arch}.kdb.bz2" | jq -r .hash)
-    echo "  $arch: $sri" >&2
-    cat <<EOF
-  $arch = {
-    url = "$url";
-    hash = "$sri";
-  };
-EOF
-  done <<< "$dvc_entries"
-
-  echo "}"
-} > kdbs.nix
-
-echo "Wrote kdbs.nix" >&2
diff --git a/pkgs/development/rocm-modules/rdc/default.nix b/pkgs/development/rocm-modules/rdc/default.nix
index 86113a40e82d..11bd57bba8b5 100644
--- a/pkgs/development/rocm-modules/rdc/default.nix
+++ b/pkgs/development/rocm-modules/rdc/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   pkg-config,
   amdsmi,
@@ -46,10 +46,26 @@ let
       ]
     )
   );
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/rdc";
+    hash = "sha256-5yU9UA9SM3GXoPhUFiiungfJn1wUILh5UEbSO86Xm/o=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "rdc";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -61,13 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     "test"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rdc";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-gF17mcbsqsL2K9pwTAVG9E6nVY4pi2lC88WyPa0xMes=";
-  };
-
   patches = [
     # https://github.com/ROCm/rocm-systems/pull/2423
     ./fix-cmake-cxxflags.patch
@@ -133,17 +142,11 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/bin/rdctst_tests $test/bin
   '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "Simplifies administration and addresses infrastructure challenges in cluster and datacenter environments";
-    homepage = "https://github.com/ROCm/rdc";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocblas/default.nix b/pkgs/development/rocm-modules/rocblas/default.nix
index d61f34b83e94..db9dd00b44ef 100644
--- a/pkgs/development/rocm-modules/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/rocblas/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   fetchpatch,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   clr,
@@ -37,17 +37,26 @@
 
 let
   gpuTargets' = lib.concatStringsSep ";" gpuTargets;
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocblas";
+    hash = "sha256-hFnNFA1DFjppMBm0bEjEgwRroiIXNey5+VnkBhQZ5UU=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "rocblas${clr.gpuArchSuffix}";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocBLAS";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-oY6yELFnpnDDksu63Go88TGLAgC64tUaPIbaRgD2qus=";
-  };
+  inherit (source) version src sourceRoot;
 
   outputs = [ "out" ] ++ lib.optional buildBenchmarks "benchmark" ++ lib.optional buildTests "test";
 
@@ -185,23 +194,16 @@ stdenv.mkDerivation (finalAttrs: {
       fi
     '';
 
-  passthru = {
-    amdgpu_targets = gpuTargets';
-    updateScript = rocmUpdateScript {
-      name = finalAttrs.pname;
-      inherit (finalAttrs.src) owner;
-      inherit (finalAttrs.src) repo;
-    };
-  };
+  passthru.amdgpu_targets = gpuTargets';
 
   enableParallelBuilding = true;
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = {
+    inherit (source) homepage;
     description = "BLAS implementation for ROCm platform";
-    homepage = "https://github.com/ROCm/rocBLAS";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocfft/default.nix b/pkgs/development/rocm-modules/rocfft/default.nix
index c33e74f0174b..9861f0460ffa 100644
--- a/pkgs/development/rocm-modules/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/rocfft/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   clr,
   python3,
@@ -18,16 +18,27 @@
   gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
 }:
 
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocfft";
+    hash = "sha256-2xm82nNFKPsMof7Jeyf5Glye9MbADvswNNELmE0gvSo=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocfft${clr.gpuArchSuffix}";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocFFT";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-AFBV5tlhNYH9+d0KG7mCjSifKfRt+8c1ie5wASTiQXM=";
-  };
+  inherit (source) version src sourceRoot;
 
   nativeBuildInputs = [
     cmake
@@ -68,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       pname = "${finalAttrs.pname}-test";
       inherit (finalAttrs) version src;
 
-      sourceRoot = "${finalAttrs.src.name}/clients/tests";
+      sourceRoot = "${finalAttrs.sourceRoot}/clients/tests";
 
       nativeBuildInputs = [
         cmake
@@ -97,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
       pname = "${finalAttrs.pname}-benchmark";
       inherit (finalAttrs) version src;
 
-      sourceRoot = "${finalAttrs.src.name}/clients/rider";
+      sourceRoot = "${finalAttrs.sourceRoot}/clients/rider";
 
       nativeBuildInputs = [
         cmake
@@ -127,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
       pname = "${finalAttrs.pname}-samples";
       inherit (finalAttrs) version src;
 
-      sourceRoot = "${finalAttrs.src.name}/clients/samples";
+      sourceRoot = "${finalAttrs.sourceRoot}/clients/samples";
 
       nativeBuildInputs = [
         cmake
@@ -150,18 +161,13 @@ stdenv.mkDerivation (finalAttrs: {
       '';
     };
 
-    updateScript = rocmUpdateScript {
-      name = finalAttrs.pname;
-      inherit (finalAttrs.src) owner;
-      inherit (finalAttrs.src) repo;
-    };
   };
 
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = {
+    inherit (source) homepage;
     description = "FFT implementation for ROCm";
-    homepage = "https://github.com/ROCm/rocFFT";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/rocm-modules/rocm-core/default.nix b/pkgs/development/rocm-modules/rocm-core/default.nix
index 153fb9593e40..c8d7ee42e1ba 100644
--- a/pkgs/development/rocm-modules/rocm-core/default.nix
+++ b/pkgs/development/rocm-modules/rocm-core/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   writeText,
 }:
@@ -14,17 +14,26 @@
 # only the last usage makes sense in nixpkgs
 let
   padIfSingle = s: if lib.stringLength s == 1 then "0${s}" else s;
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocm-core";
+    hash = "sha256-Y3WuDwruD5zKN2epwfUCZAGq5vgxCT27awJN8JxmOsY=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-core";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocm-core";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-AqD6MByFAtY6IzAFXdCrCANPXqROaGHybdKixv3NbXE=";
-  };
+  inherit (source) version src sourceRoot;
 
   patches = [
     ./env-rocm-path.patch
@@ -78,16 +87,11 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.ROCM_LIBPATCH_VERSION = finalAttrs.env.ROCM_LIBPATCH_VERSION;
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-    page = "tags?per_page=4";
-  };
+  passthru.updateScript = [ ../update-rocm-monorepos.sh ];
 
   meta = {
+    inherit (source) homepage;
     description = "Utility for getting the ROCm release version";
-    homepage = "https://github.com/ROCm/rocm-core";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/rocm-modules/rocm-runtime/default.nix b/pkgs/development/rocm-modules/rocm-runtime/default.nix
index 6ee5a951aaf1..4f1602e23288 100644
--- a/pkgs/development/rocm-modules/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/rocm-runtime/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   fetchpatch,
-  rocmUpdateScript,
   pkg-config,
   cmake,
   xxd,
@@ -14,16 +14,27 @@
   llvm,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rocm-runtime";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "ROCR-Runtime";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-6xELKQ/uqAoorsCR/H7d8iNK7LsVNsW2DRRZo5cU7UM=";
+let
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocr-runtime";
+    hash = "sha256-ZMzCSUoqVGLzoA7xL0pUkGGzzReMt1ptjhb+zvdvfWY=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
   };
+in
+stdenv.mkDerivation {
+  pname = "rocm-runtime";
+  inherit (source) version src sourceRoot;
 
   cmakeBuildType = "RelWithDebInfo";
   separateDebugInfo = true;
@@ -102,18 +113,12 @@ stdenv.mkDerivation (finalAttrs: {
     export HIP_DEVICE_LIB_PATH="${rocm-device-libs}/amdgcn/bitcode"
   '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "Platform runtime for ROCm";
-    homepage = "https://github.com/ROCm/ROCR-Runtime";
     license = with lib.licenses; [ ncsa ];
     maintainers = with lib.maintainers; [ lovesegfault ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocm-smi/default.nix b/pkgs/development/rocm-modules/rocm-smi/default.nix
index 4f14eb134c04..4d55b6c54c62 100644
--- a/pkgs/development/rocm-modules/rocm-smi/default.nix
+++ b/pkgs/development/rocm-modules/rocm-smi/default.nix
@@ -1,24 +1,35 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   pkg-config,
   libdrm,
   cmake,
   wrapPython,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rocm-smi";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocm_smi_lib";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-IeOutA/Mpt/75VpdcfPnZrWvx6GG/JLaQNfBrNKb+Mw=";
+let
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocm-smi-lib";
+    hash = "sha256-fbyWS/OC0rAQsqLj+YdKQfba7g7FDz3xRRR01U+OwF8=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
   };
+in
+stdenv.mkDerivation {
+  pname = "rocm-smi";
+  inherit (source) version src sourceRoot;
 
   propagatedBuildInputs = [
     libdrm
@@ -55,18 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s ${libdrm.dev}/include/libdrm/ $out/include/
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "System management interface for AMD GPUs supported by ROCm";
-    homepage = "https://github.com/ROCm/rocm_smi_lib";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ lovesegfault ];
     teams = [ lib.teams.rocm ];
     platforms = [ "x86_64-linux" ];
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocminfo/default.nix b/pkgs/development/rocm-modules/rocminfo/default.nix
index 712cae5a0303..53afe76e4d79 100644
--- a/pkgs/development/rocm-modules/rocminfo/default.nix
+++ b/pkgs/development/rocm-modules/rocminfo/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   rocm-runtime,
@@ -11,16 +11,27 @@
   gnugrep,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  version = "7.2.0";
-  pname = "rocminfo";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocminfo";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-Md91iH2YWU7ziNE//xxKuk2RrXdujO9mY6SZY5R9TqA=";
+let
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocminfo";
+    hash = "sha256-0esRBEXVibC2uzyonpc0ABNNHQ2NAWZrBmmg6p1zP0c=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
   };
+in
+stdenv.mkDerivation {
+  pname = "rocminfo";
+  inherit (source) version src sourceRoot;
 
   strictDeps = true;
 
@@ -38,19 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
     sed 's,lsmod | grep ,${busybox}/bin/lsmod | ${gnugrep}/bin/grep ,' -i rocminfo.cc
   '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "ROCm Application for Reporting System Info";
-    homepage = "https://github.com/ROCm/rocminfo";
     license = lib.licenses.ncsa;
     mainProgram = "rocminfo";
     maintainers = with lib.maintainers; [ lovesegfault ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocprim/default.nix b/pkgs/development/rocm-modules/rocprim/default.nix
index c416214daa39..56fe5560bb62 100644
--- a/pkgs/development/rocm-modules/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/rocprim/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   clr,
@@ -13,9 +13,27 @@
   gpuTargets ? clr.localGpuTargets or [ ],
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocprim";
+    hash = "sha256-/PMYlK4Q5x3LFksHP4XSFOcT4Y5D2oSjfZnHDUrNIIU=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "rocprim";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -27,13 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     "benchmark"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocPRIM";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-/6x4S8W4MbWY+M2b46Tmebj2echBIs31OnKq+50M21M=";
-  };
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -80,17 +91,11 @@ stdenv.mkDerivation (finalAttrs: {
       rmdir $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "ROCm parallel primitives";
-    homepage = "https://github.com/ROCm/rocPRIM";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
index c586a894845a..b4494e79dc64 100644
--- a/pkgs/development/rocm-modules/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
@@ -1,14 +1,14 @@
 {
   lib,
   stdenv,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   rocm-runtime,
   rocprofiler,
   numactl,
   libpciaccess,
   libxml2,
   elfutils,
-  fetchFromGitHub,
-  rocmUpdateScript,
   cmake,
   clang,
   clr,
@@ -16,17 +16,28 @@
   gpuTargets ? clr.gpuTargets,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rocprofiler-register";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocprofiler-register";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-6jr6dfmCjeP5PCNfLDMmh8IO9Hxz6RvLlacNwIWQduQ=";
-    fetchSubmodules = true;
+let
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocprofiler-register";
+    hash = "sha256-2u5rLLT4Aif0jwAqqlIzrzh9kICJG15nZAslbiL7H9g=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+      fetchSubmodules = true;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
   };
+in
+stdenv.mkDerivation {
+  pname = "rocprofiler-register";
+  inherit (source) version src sourceRoot;
 
   nativeBuildInputs = [
     cmake
@@ -64,17 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
   ];
 
-  passthru.updateScript = rocmUpdateScript {
-    name = "rocprofiler-register";
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "Profiling with perf-counters and derived metrics";
-    homepage = "https://github.com/ROCm/rocprofiler";
     license = with lib.licenses; [ mit ]; # mitx11
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocprofiler/default.nix b/pkgs/development/rocm-modules/rocprofiler/default.nix
index e9259c045b9b..4396501b794e 100644
--- a/pkgs/development/rocm-modules/rocprofiler/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   symlinkJoin,
   cmake,
   clang,
@@ -41,18 +41,27 @@ let
       rm -rf $out/nix-support
     '';
   };
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocprofiler";
+    hash = "sha256-0Bhg4RVKU5LjOHoeeCVHBWIL216ydDkAPPyAaTqkSoo=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+      fetchSubmodules = true;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "rocprofiler";
-  version = "7.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocprofiler";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-W32VAdtZdFmkHeUwyHIIHk8yRnABq6gUaHLZ9Bj8kYI=";
-    fetchSubmodules = true;
-  };
+  inherit (source) version src sourceRoot;
 
   nativeBuildInputs = [
     cmake
@@ -123,18 +132,13 @@ stdenv.mkDerivation (finalAttrs: {
       --add-needed libhsa-amd-aqlprofile64.so
   '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
   passthru.rocmtoolkit-merged = rocmtoolkit-merged;
 
   meta = {
+    inherit (source) homepage;
     description = "Profiling with perf-counters and derived metrics";
-    homepage = "https://github.com/ROCm/rocprofiler";
     license = with lib.licenses; [ mit ]; # mitx11
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocrand/default.nix b/pkgs/development/rocm-modules/rocrand/default.nix
index 83b1a77600e0..e7c0baa0a9f8 100644
--- a/pkgs/development/rocm-modules/rocrand/default.nix
+++ b/pkgs/development/rocm-modules/rocrand/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   clr,
@@ -13,9 +13,27 @@
   gpuTargets ? clr.localGpuTargets or [ ],
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocrand";
+    hash = "sha256-+eyx5bnG/GXs+AJ6GW0R87w3gFAsX5dw+3j7sr/1HsI=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "rocrand${clr.gpuArchSuffix}";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -27,13 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     "benchmark"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocRAND";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-BX1A74ZBXE0fqYqA7WijezCezUOpEciUm6k2vhFQlA4=";
-  };
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -81,17 +92,11 @@ stdenv.mkDerivation (finalAttrs: {
       rmdir $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "Generate pseudo-random and quasi-random numbers";
-    homepage = "https://github.com/ROCm/rocRAND";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocsolver/default.nix b/pkgs/development/rocm-modules/rocsolver/default.nix
index 2e91b9b157e1..e4fab4b9053b 100644
--- a/pkgs/development/rocm-modules/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/rocsolver/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   rocblas,
@@ -35,9 +35,27 @@
   ),
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocsolver";
+    hash = "sha256-NusobXJZKvDL1c9ZH6iHQaEtDObbw6FC/GVUZxkSN8A=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "rocsolver${clr.gpuArchSuffix}";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -49,13 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     "benchmark"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocSOLVER";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-aCmNTF8P0Y7piPkRnu/+DWFhTd7X8mDcaQpotfw/4hM=";
-  };
-
   nativeBuildInputs = [
     cmake
     # no ninja, it buffers console output and nix times out long periods of no output
@@ -115,20 +126,15 @@ stdenv.mkDerivation (finalAttrs: {
       rmdir $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = "rocsolver";
-    inherit (finalAttrs.src) owner repo;
-  };
-
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = {
+    inherit (source) homepage;
     description = "ROCm LAPACK implementation";
-    homepage = "https://github.com/ROCm/rocSOLVER";
     license = with lib.licenses; [ bsd2 ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
     timeout = 14400; # 4 hours
     maxSilent = 14400; # 4 hours
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/rocsparse/default.nix b/pkgs/development/rocm-modules/rocsparse/default.nix
index 3eb12cc60ad7..9884e865564e 100644
--- a/pkgs/development/rocm-modules/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/rocsparse/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   fetchzip,
-  rocmUpdateScript,
   cmake,
   rocm-cmake,
   rocprim,
@@ -18,9 +18,27 @@
   gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
 }:
 
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocsparse";
+    hash = "sha256-hurqdZpBIPrSHeJkBHRy/duFhd6QZ6flNx0Ri+QPfmg=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsparse${clr.gpuArchSuffix}";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -32,13 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     "benchmark"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocSPARSE";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-jmrX1a09DlQTkuXwkrInt9pKX5pk3oCO88S0pKXXhO0=";
-  };
-
   nativeBuildInputs = [
     cmake
     # no ninja, it buffers console output and nix times out long periods of no output
@@ -134,23 +145,15 @@ stdenv.mkDerivation (finalAttrs: {
       rmdir $out/bin
     '';
 
-  passthru = {
-    matrices = import ./deps.nix {
-      inherit fetchzip;
-      mirror1 = "https://sparse.tamu.edu/MM";
-      mirror2 = "https://www.cise.ufl.edu/research/sparse/MM";
-    };
-
-    updateScript = rocmUpdateScript {
-      name = finalAttrs.pname;
-      inherit (finalAttrs.src) owner;
-      inherit (finalAttrs.src) repo;
-    };
+  passthru.matrices = import ./deps.nix {
+    inherit fetchzip;
+    mirror1 = "https://sparse.tamu.edu/MM";
+    mirror2 = "https://www.cise.ufl.edu/research/sparse/MM";
   };
 
   meta = {
+    inherit (source) homepage;
     description = "ROCm SPARSE implementation";
-    homepage = "https://github.com/ROCm/rocSPARSE";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/rocm-modules/rocthrust/default.nix b/pkgs/development/rocm-modules/rocthrust/default.nix
index 2887e5789a9b..8aaa802abc18 100644
--- a/pkgs/development/rocm-modules/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/rocthrust/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   rocprim,
@@ -13,9 +13,27 @@
   gpuTargets ? clr.localGpuTargets or [ ],
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocthrust";
+    hash = "sha256-hTVzLvoUCo3yDQ2dwcNCHTmqIaJRviT6wFoDUFFlWRI=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "rocthrust";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -27,13 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     "benchmark"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocThrust";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-BDxFeCR2FfZI+TGMi2jBDHORCoAnFwk8WGGKMckCkmU=";
-  };
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -76,17 +87,11 @@ stdenv.mkDerivation (finalAttrs: {
       rm -rf $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "ROCm parallel algorithm library";
-    homepage = "https://github.com/ROCm/rocThrust";
     license = with lib.licenses; [ asl20 ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/roctracer/default.nix b/pkgs/development/rocm-modules/roctracer/default.nix
index c6326d3b7e63..56d60198b022 100644
--- a/pkgs/development/rocm-modules/roctracer/default.nix
+++ b/pkgs/development/rocm-modules/roctracer/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   clr,
   rocm-device-libs,
@@ -17,9 +17,27 @@
   buildTests ? false,
 }:
 
+let
+  source = rec {
+    repo = "rocm-systems";
+    version = rocmVersion;
+    sourceSubdir = "projects/roctracer";
+    hash = "sha256-KUNLX5ZonE0bW/xOacD3k3hCcg7M3Vk1dM3WQSDYMvM=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "roctracer";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -31,13 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     "test"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "roctracer";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-LCtdPnE+rJU/ccI1PTFDMPNXxgl1GrRgc5z7LjOw3zA=";
-  };
-
   nativeBuildInputs = [
     cmake
     clr
@@ -101,15 +112,9 @@ stdenv.mkDerivation (finalAttrs: {
       rm -rf $out/test
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "Tracer callback/activity library";
-    homepage = "https://github.com/ROCm/roctracer";
     license = with lib.licenses; [ mit ]; # mitx11
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/rocm-modules/rocwmma/default.nix b/pkgs/development/rocm-modules/rocwmma/default.nix
index 16637ef0c3b3..756bca0c589f 100644
--- a/pkgs/development/rocm-modules/rocwmma/default.nix
+++ b/pkgs/development/rocm-modules/rocwmma/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   cmake,
   rocm-cmake,
   rocm-smi,
@@ -17,9 +17,27 @@
   gpuTargets ? clr.localGpuTargets or [ ],
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "projects/rocwmma";
+    hash = "sha256-S0nqzWHG/snrdmQ4hie/NJOt0VvyB4De/bOwrx2PnHE=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+stdenv.mkDerivation {
   pname = "rocwmma";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
 
   outputs = [
     "out"
@@ -34,13 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     "sample"
   ];
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocWMMA";
-    rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-O+P+pobPnlKnmJQylFp/qUQLE1kJKbxjMWyGS6lc3Mo=";
-  };
-
   patches = lib.optionals (buildTests || buildBenchmarks) [
     ./0000-dont-fetch-googletest.patch
   ];
@@ -99,17 +110,11 @@ stdenv.mkDerivation (finalAttrs: {
       rm -rf $out/bin
     '';
 
-  passthru.updateScript = rocmUpdateScript {
-    name = finalAttrs.pname;
-    inherit (finalAttrs.src) owner;
-    inherit (finalAttrs.src) repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "Mixed precision matrix multiplication and accumulation";
-    homepage = "https://github.com/ROCm/rocWMMA";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
-})
+}
diff --git a/pkgs/development/rocm-modules/tensile/default.nix b/pkgs/development/rocm-modules/tensile/default.nix
index b04622b32086..5749090bcf62 100644
--- a/pkgs/development/rocm-modules/tensile/default.nix
+++ b/pkgs/development/rocm-modules/tensile/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
-  fetchFromGitHub,
   fetchpatch,
-  rocmUpdateScript,
+  fetchRocmMonorepoSource,
+  rocmVersion,
   buildPythonPackage,
   pytestCheckHook,
   setuptools,
@@ -16,18 +16,29 @@
   rich,
 }:
 
-buildPythonPackage rec {
+let
+  source = rec {
+    repo = "rocm-libraries";
+    version = rocmVersion;
+    sourceSubdir = "shared/tensile";
+    hash = "sha256-E3Q3I583RMl+aQbdIKwGdoIXnzK368h+gvyhMYpOnmQ=";
+    src = fetchRocmMonorepoSource {
+      inherit
+        hash
+        repo
+        sourceSubdir
+        version
+        ;
+    };
+    sourceRoot = "${src.name}/${sourceSubdir}";
+    homepage = "https://github.com/ROCm/${repo}/tree/rocm-${version}/${sourceSubdir}";
+  };
+in
+buildPythonPackage {
   pname = "tensile";
-  version = "7.2.0";
+  inherit (source) version src sourceRoot;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "Tensile";
-    rev = "rocm-${version}";
-    hash = "sha256-pTuEeu+0E+RlpdeFho0mJmx/V/tou/ZRLYX9KoWEPpA=";
-  };
-
   # TODO: It should be possible to run asm caps test ONCE for all supported arches
   # We currently disable the test because it's slow and runs each time tensile launches
   postPatch = ''
@@ -76,14 +87,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "Tensile" ];
 
-  passthru.updateScript = rocmUpdateScript {
-    name = pname;
-    inherit (src) owner repo;
-  };
-
   meta = {
+    inherit (source) homepage;
     description = "GEMMs and tensor contractions";
-    homepage = "https://github.com/ROCm/Tensile";
     license = with lib.licenses; [ mit ];
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/rocm-modules/update-rocm-monorepos.sh b/pkgs/development/rocm-modules/update-rocm-monorepos.sh
new file mode 100755
index 000000000000..9566fb489a3d
--- /dev/null
+++ b/pkgs/development/rocm-modules/update-rocm-monorepos.sh
@@ -0,0 +1,161 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts coreutils git gnugrep gnused
+# shellcheck shell=bash
+
+set -euo pipefail
+
+die() {
+  echo "$*" >&2
+  exit 1
+}
+
+nixpkgs="$(git rev-parse --show-toplevel)" || die "Run this script from within the nixpkgs checkout."
+readonly nixpkgs
+readonly fake_hash="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+readonly rocm_libraries_repo=https://github.com/ROCm/rocm-libraries.git
+readonly rocm_systems_repo=https://github.com/ROCm/rocm-systems.git
+readonly version_file="$nixpkgs/pkgs/development/rocm-modules/default.nix"
+
+latest_version() {
+  local repo_name=$1 repo_url=$2 version
+
+  version="$(
+    list-git-tags --url="$repo_url" \
+      | sed -n -E 's/^rocm-([0-9]+\.[0-9]+(\.[0-9]+)?)$/\1/p' \
+      | sort --reverse --version-sort \
+      | head -n1
+  )"
+
+  if [[ -z $version ]]; then
+    die "Could not determine the latest $repo_name tag."
+  fi
+
+  printf '%s\n' "$version"
+}
+
+rocm_libraries_version="$(latest_version rocm-libraries "$rocm_libraries_repo")"
+rocm_systems_version="$(latest_version rocm-systems "$rocm_systems_repo")"
+readonly rocm_libraries_version rocm_systems_version
+
+if [[ $rocm_libraries_version != "$rocm_systems_version" ]]; then
+  die "Latest rocm-systems ($rocm_systems_version) and rocm-libraries ($rocm_libraries_version) tags differ."
+fi
+
+readonly version="$rocm_systems_version"
+
+# shellcheck disable=SC2016
+mapfile -t package_specs < <(
+  nix-instantiate --eval --strict --raw -E '
+    let
+      pkgs = import '"$nixpkgs"' { };
+      rocmPackages = pkgs.rocmPackages;
+      tryEvalOr =
+        fallback: value:
+        let
+          result = builtins.tryEval value;
+        in
+        if result.success && result.value != null then result.value else fallback;
+      toPackageSpec =
+        name:
+        let
+          pkg = builtins.getAttr name rocmPackages;
+          srcDrvAttrs = tryEvalOr { } (pkg.src.drvAttrs or null);
+          position = tryEvalOr null (pkg.meta.position or null);
+          repo = srcDrvAttrs.repo or null;
+          rev = srcDrvAttrs.rev or null;
+          hash = srcDrvAttrs.outputHash or null;
+          file =
+            if position == null then
+              null
+            else
+              let
+                match = builtins.match "^(.*):[0-9]+(:[0-9]+)?$" position;
+              in
+              if match == null then null else builtins.head match;
+          extraUpdateScript = pkg.passthru.rocmMonorepo.extraUpdateScript or "";
+        in
+        if
+          (repo != "rocm-libraries" && repo != "rocm-systems")
+          || rev != "rocm-${rocmPackages.rocmVersion}"
+          || hash == null
+          || file == null
+          || builtins.baseNameOf (builtins.dirOf file) != name
+        then
+          null
+        else
+          builtins.concatStringsSep "\t" [
+            name
+            file
+            hash
+            extraUpdateScript
+          ];
+    in builtins.concatStringsSep "\n" (builtins.filter (packageSpec: packageSpec != null) (map toPackageSpec (builtins.attrNames rocmPackages)))
+  '
+)
+
+if (( ${#package_specs[@]} == 0 )); then
+  die "Could not find any monorepo-backed ROCm packages to update."
+fi
+
+patch_version() {
+  local file=$1 version=$2
+
+  sed -i -E \
+    "s|^([[:space:]]*rocmVersion[[:space:]]*=[[:space:]]*)\"[^\"]+\";|\1\"$version\";|" \
+    "$file"
+
+  if ! grep -Fq "\"$version\";" "$file"; then
+    die "Failed to update rocmVersion in $file."
+  fi
+}
+
+patch_hash() {
+  local file=$1 old_hash=$2 new_hash=$3
+
+  sed -i "s|\"$old_hash\"|\"$new_hash\"|" "$file"
+
+  if ! grep -Fq "\"$new_hash\"" "$file"; then
+    die "Failed to replace $old_hash in $file."
+  fi
+}
+
+resolve_hash() {
+  local package=$1 hash fetch_log
+
+  fetch_log="$(mktemp --tmpdir "${package}.fetchlog.XXXXXX")"
+  nix-build --no-out-link -A "rocmPackages.${package}.src" . > /dev/null 2> "$fetch_log" || true
+  hash="$(
+    sed -nE '/hash mismatch in fixed-output derivation/,$ s/.*got:[[:space:]]*(sha256-[A-Za-z0-9+/=]+).*/\1/p' "$fetch_log" \
+      | tail -n1
+  )"
+
+  if [[ -z $hash ]]; then
+    cat "$fetch_log" >&2
+    rm -f "$fetch_log"
+    die "Could not determine the new source hash for $package."
+  fi
+
+  rm -f "$fetch_log"
+  printf '%s\n' "$hash"
+}
+
+patch_version "$version_file" "$version"
+
+for package_spec in "${package_specs[@]}"; do
+  IFS=$'\t' read -r package package_file old_hash extra_update_script <<< "$package_spec"
+
+  echo "Updating $package" >&2
+  patch_hash "$package_file" "$old_hash" "$fake_hash"
+  new_hash="$(resolve_hash "$package")"
+  patch_hash "$package_file" "$fake_hash" "$new_hash"
+
+  if [[ -z $extra_update_script ]]; then
+    continue
+  fi
+  [[ $extra_update_script == /* ]] || extra_update_script="${package_file%/*}/$extra_update_script"
+  if [[ ! -x $extra_update_script ]]; then
+    die "Expected extra updater $extra_update_script for $package to be executable."
+  fi
+  echo "Running extra updater for $package" >&2
+  "$extra_update_script" "$version"
+done
