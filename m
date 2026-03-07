From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magma: 2.9.0 -> 2.10.0
Date: Sat, 07 Mar 2026 19:51:11 +0000
Message-ID: <497675.patch.1864349f1e5d@nixpkgs.nixlore.dev>
In-Reply-To: <497675@nixpkgs.nixlore.dev>
References: <497675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497675/commits/1864349f1e5d6ea8911ea53b7f5cef73c3b8d0de
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- drop upstreamed patches
---
 .../magma/magma-hipblas-v2-buildflags.patch   | 26 ---------
 pkgs/by-name/ma/magma/package.nix             | 53 ++-----------------
 2 files changed, 3 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/ma/magma/magma-hipblas-v2-buildflags.patch

diff --git a/pkgs/by-name/ma/magma/magma-hipblas-v2-buildflags.patch b/pkgs/by-name/ma/magma/magma-hipblas-v2-buildflags.patch
deleted file mode 100644
index 0fd6dc80997e..000000000000
--- a/pkgs/by-name/ma/magma/magma-hipblas-v2-buildflags.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index fc61af7..b2b594e 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -303,7 +303,7 @@ if (MAGMA_ENABLE_HIP)
-     set(GPU_ARCH_FLAGS ${DEVCCFLAGS})
- 
-     #add_compile_options(${GPU_ARCH_FLAGS})
--    set( CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -D__HIP_PLATFORM_AMD__" )
-+    set( CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -D__HIP_PLATFORM_AMD__ -DHIPBLAS_V2" )
-     option(ROCM_CORE "Location of the rocm-core package")
-     execute_process(COMMAND "${CMAKE_SOURCE_DIR}/tools/get-rocm-version.sh" "${ROCM_CORE}" OUTPUT_VARIABLE ROCM_VERSION OUTPUT_STRIP_TRAILING_WHITESPACE)
-     message(STATUS "ROCM_VERSION=${ROCM_VERSION}")
-diff --git a/Makefile b/Makefile
-index 44880ab..afaab45 100644
---- a/Makefile
-+++ b/Makefile
-@@ -846,7 +846,7 @@ ifeq ($(BACKEND),cuda)
- d_ext := cu
- else ifeq ($(BACKEND),hip)
- d_ext := cpp
--CXXFLAGS += -D__HIP_PLATFORM_AMD__
-+CXXFLAGS += -D__HIP_PLATFORM_AMD__ -DHIPBLAS_V2
- CXXFLAGS += -DROCM_VERSION=$(shell ./tools/get-rocm-version.sh)
- endif
- 
diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index dbf04424be14..69a962acb830 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -5,7 +5,6 @@
   cudaPackages,
   cudaSupport ? config.cudaSupport,
   fetchFromGitHub,
-  fetchpatch,
   gfortran,
   gpuTargets ? [ ], # Non-CUDA targets, that is HIP
   rocmPackages,
@@ -99,14 +98,6 @@ let
   );
 
   cudaArchitecturesString = flags.cmakeCudaArchitecturesString;
-  minArch =
-    let
-      # E.g. [ "80" "86" "90" ]
-      cudaArchitectures = (map flags.dropDots flags.cudaCapabilities);
-      minArch' = builtins.head (builtins.sort strings.versionOlder cudaArchitectures);
-    in
-    # "75" -> "750"  Cf. https://github.com/icl-utk-edu/magma/blob/v2.9.0/CMakeLists.txt#L200-L201
-    "${minArch'}0";
 
 in
 
@@ -114,13 +105,13 @@ assert (builtins.match "[^[:space:]]*" gpuTargetString) != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magma";
-  version = "2.9.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "icl-utk-edu";
     repo = "magma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZV50id9qiCrc1K87812Lvv1tmeU/6vhpxFCz8nj61wM=";
+    hash = "sha256-8PfTWzU6KaM2j1iUOtVoNrd3VMVHiLjt09fwM7lL0NU=";
   };
 
   # Magma doesn't have anything which could be run under doCheck, but it does build test suite executables.
@@ -130,43 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
     "test"
   ];
 
-  patches = [
-    (fetchpatch {
-      # [PATCH] Drop CMP0037 to fix cmake 4.0 build error
-      name = "drop-cmp0037-old.patch";
-      url = "https://github.com/icl-utk-edu/magma/commit/2fecaf3f0c811344363f713669c1fe30f6879acd.patch";
-      hash = "sha256-Dfzq2gqoLSByCLWV5xvY/lXZeVa/yQ67lDSoIAa9jUU=";
-    })
-  ]
-  ++ lib.optionals cudaSupport [
-    # Fixes:
-    # error: 'struct cudaDeviceProp' has no member named 'clockRate'
-    # Context: https://github.com/icl-utk-edu/magma/issues/61
-    (fetchpatch {
-      name = "fix-cuda13-compat.patch";
-      url = "https://github.com/icl-utk-edu/magma/commit/235aefb7b064954fce09d035c69907ba8a87cbcd.patch";
-      hash = "sha256-i9InbxD5HtfonB/GyF9nQhFmok3jZ73RxGcIciGBGvU=";
-    })
-  ]
-  ++ lib.optionals rocmSupport [
-    # TODO: Drop both these patches on next magma release
-    (fetchpatch {
-      # ROCm 7.0 compat: use HIPBLAS_V2 types and APIs
-      # Requires building from git w/ make generate call. If applied to release tarball
-      # pre-generated hipified code will remain unpatched
-      name = "magma-ROCm-7.0-compat.patch";
-      url = "https://github.com/icl-utk-edu/magma/commit/02ecee0ccc56cce85194fdda18c9e0614797b2f9.patch";
-      hash = "sha256-vm58X30ZR02sOMsKrvxEcEF27tJYuuyZZrz+GGFNz5Q=";
-      excludes = [
-        "testing/testing_ztrsv_batched.cpp"
-        "CMakeLists.txt"
-        "Makefile"
-      ];
-    })
-    # Vendored patch with CMakeLists.txt and Makefile hunks from above commit (context differs)
-    ./magma-hipblas-v2-buildflags.patch
-  ];
-
   postPatch = ''
     # For rocm version script invoked by cmake
     patchShebangs tools/
@@ -241,7 +195,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lists.optionals cudaSupport [
     (strings.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
-    (strings.cmakeFeature "MIN_ARCH" minArch) # Disarms magma's asserts
   ]
   ++ lists.optionals rocmSupport [
     (strings.cmakeFeature "CMAKE_C_COMPILER" "${rocmPackages.clang}/bin/clang")
@@ -434,7 +387,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ connorbaker ];
 
-    # Cf. https://github.com/icl-utk-edu/magma/blob/v2.9.0/CMakeLists.txt#L24-L31
+    # Cf. https://github.com/icl-utk-edu/magma/blob/v2.10.0/CMakeLists.txt#L24-L31
     broken =
       # dynamic CUDA support is broken https://github.com/NixOS/nixpkgs/issues/239237
       (cudaSupport && !static)
