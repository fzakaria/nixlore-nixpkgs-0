From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magma: 2.9.0 -> 2.10.0, unbreak cuda build
Date: Tue, 29 Sep 2026 11:34:59 +0000
Message-ID: <568229.patch.77080faf586e@nixpkgs.nixlore.dev>
In-Reply-To: <568229@nixpkgs.nixlore.dev>
References: <568229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568229/commits/77080faf586edb7073ebe784f0fb19811e0118ca
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../magma/magma-hipblas-v2-buildflags.patch   | 26 ---------
 pkgs/by-name/ma/magma/package.nix             | 53 +++++--------------
 2 files changed, 14 insertions(+), 65 deletions(-)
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
index 55291c6a0ee0..ffe5c54cb489 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -114,13 +114,13 @@ assert (builtins.match "[^[:space:]]*" gpuTargetString) != null;
 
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
@@ -130,41 +130,18 @@ stdenv.mkDerivation (finalAttrs: {
     "test"
   ];
 
-  patches = [
+  patches = lib.optionals cudaSupport [
+    # Reduce MAGMA's binary footprint: add -Xfatbin -compress-all and compile
+    # PTX only for the latest architecture, keeping libmagma.so under the 2 GB
+    # relocation limit.  Not yet in a release (v2.10.0 predates the merge).
+    # Upstream: https://github.com/icl-utk-edu/magma/pull/83
+    # Fixes:    https://github.com/icl-utk-edu/magma/issues/39
+    #           https://github.com/NixOS/nixpkgs/issues/239237
     (fetchpatch {
-      # [PATCH] Drop CMP0037 to fix cmake 4.0 build error
-      name = "drop-cmp0037-old.patch";
-      url = "https://github.com/icl-utk-edu/magma/commit/2fecaf3f0c811344363f713669c1fe30f6879acd.patch";
-      hash = "sha256-Dfzq2gqoLSByCLWV5xvY/lXZeVa/yQ67lDSoIAa9jUU=";
+      name = "reduce-binary-footprint.patch";
+      url = "https://github.com/icl-utk-edu/magma/pull/83.patch";
+      hash = "sha256-J+VEuTGmtAqJEBsw9vgTYKpyHo/VkQXk/acgBD1paJs=";
     })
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
   ];
 
   postPatch = ''
@@ -434,11 +411,9 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ connorbaker ];
 
-    # Cf. https://github.com/icl-utk-edu/magma/blob/v2.9.0/CMakeLists.txt#L24-L31
+    # Cf. https://github.com/icl-utk-edu/magma/blob/v2.10.0/CMakeLists.txt#L24-L31
     broken =
-      # dynamic CUDA support is broken https://github.com/NixOS/nixpkgs/issues/239237
-      (cudaSupport && !static)
-      || !(cudaSupport || rocmSupport) # At least one back-end enabled
+      !(cudaSupport || rocmSupport) # At least one back-end enabled
       || (cudaSupport && rocmSupport); # Mutually exclusive
   };
 })
