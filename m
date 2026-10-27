From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/61] rocmPackages_10.miopen: init at 10.1
Date: Tue, 27 Oct 2026 04:26:55 +0000
Message-ID: <579524.patch.da5c0a14455e@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/da5c0a14455e6a35cd1435567a2bafd69843b755
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.miopen copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.miopen: 3.6.0 (standalone build off, ISA compat,
hipconv off)":

MIOpen 3.6.0 defaults MIOPEN_STANDALONE_BUILD ON (FetchContents its
deps) and dropped Boost/OpenCL for C++20. Build with
STANDALONE_BUILD=OFF and supplied deps, neutralise -Werror, and add
extend-miopen-isa-compatibility.patch (rebased from GZGavinZhao
02f0fedf) to keep the ISA-compat behaviour.

Disable the new hipconv convolution subsystem. It serves only
cdna3/cdna4/ cdna5 (gfx942/gfx950 and newer), its CMake unconditionally
compiles every arch dir, and the cdna4 direct_wgrad kernels do not
compile with clang 24, which rejects their `static constexpr` members
and namespace-scope constexpr variable templates as references to
__host__ variables in __device__ code. conv_hipconv.cpp self-guards on
MIOPEN_USE_HIPCONV, so other targets are unaffected. Re-enable once the
kernels build with clang 24.

Revised during the split review:

Drop rocMLIR: MIOpen 10.1 defaults MIOPEN_USE_MLIR to OFF
(rocm-libraries 73eb90e3021c, the superbuild integration), which is also
how TheRock builds it, so the MLIR solvers 7.2.4 had are not built.
ROCm/rocMLIR has no 10.x release; rocmlir-triton, the fork MIGraphX
pins, is not used by MIOpen.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  7 +++
 .../rocm-modules/10/miopen/default.nix        | 54 ++++++++++---------
 .../extend-miopen-isa-compatibility.patch     | 40 ++++++++++++++
 3 files changed, 77 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/miopen/extend-miopen-isa-compatibility.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 035dde57e92d..213f0452e0c1 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -3,6 +3,7 @@
   config,
   callPackage,
   newScope,
+  boost179,
   python3Packages,
   openmpi,
   stdenv,
@@ -174,6 +175,12 @@ let
 
       half = self.callPackage ./half { };
 
+      miopen = self.callPackage ./miopen {
+        boost = boost179.override { enableStatic = true; };
+      };
+
+      miopen-hip = self.miopen;
+
       # Even if config.rocmSupport is false we need rocmSupport true
       # version of ucc/ucx in openmpi in this package set
       openmpi = openmpi-orig.override (
diff --git a/pkgs/development/rocm-modules/10/miopen/default.nix b/pkgs/development/rocm-modules/10/miopen/default.nix
index f9e25ea64a0d..ad2e0e0d2cf8 100644
--- a/pkgs/development/rocm-modules/10/miopen/default.nix
+++ b/pkgs/development/rocm-modules/10/miopen/default.nix
@@ -10,7 +10,6 @@
   cmake,
   rocm-cmake,
   rocblas,
-  rocmlir,
   rocrand,
   rocm-runtime,
   hipblas-common,
@@ -31,9 +30,11 @@
   doxygen,
   sphinx,
   zlib,
+  zstd,
   gtest,
   rocm-comgr,
   roctracer,
+  python3,
   python3Packages,
   gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
   buildDocs ? false, # Needs internet because of rocm-docs-core
@@ -44,8 +45,9 @@
 
 let
   # FIXME: cmake files need patched to include this properly
-  cFlags = "-Wno-documentation-pedantic --offload-compress -I${hipblas-common}/include -I${hipblas}/include -I${roctracer}/include -I${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
-  version = "7.2.4";
+  # nlohmann_json 3.12 headers warn under MIOpen's -Werror.
+  cFlags = "-Wno-documentation-pedantic -Wno-covered-switch-default --offload-compress -I${hipblas-common}/include -I${hipblas}/include -I${roctracer}/include -isystem ${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
+  version = "10.1";
 
   # Targets outside this list will get
   # error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
@@ -125,37 +127,24 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/miopen"
       "shared"
     ];
     fetchSubmodules = true;
-    hash = "sha256-plZpBTbEBVMa5CasjfbUsu45xP/BYstrEpWKK2H7QQ4=";
+    hash = "sha256-pIo0QeVJ64Abte5u319kd2O6gjHIOtMkBo3h4thpzDo=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/miopen";
 
   env.CFLAGS = cFlags;
   env.CXXFLAGS = cFlags;
 
-  # Find zstd and add to target. Mainly for torch.
   patches = [
     ./skip-preexisting-dbs.patch
-    (fetchpatch {
-      url = "https://github.com/ROCm/MIOpen/commit/e608b4325646afeabb5e52846997b926d2019d19.patch";
-      hash = "sha256-oxa3qlIC2bzbwGxrQOZXoY/S7CpLsMrnWRB7Og0tk0M=";
-    })
-    (fetchpatch {
-      url = "https://github.com/ROCm/MIOpen/commit/3413d2daaeb44b7d6eadcc03033a5954a118491e.patch";
-      hash = "sha256-ST4snUcTmmSI1Ogx815KEX9GdMnmubsavDzXCGJkiKs=";
-    })
-    (fetchpatch {
-      # [miopen] Extend HIP ISA compatibility
-      name = "Extend-MIOpen-ISA-compatibility.patch";
-      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/02f0fedffdc197f146dd45f41e10990a00cde3ee.patch";
-      hash = "sha256-My32iZw75rvB4fyvUJJ2kw2bU9/39awGteFGjzijixw=";
-      relative = "projects/miopen";
-    })
+    # Extend MIOpen's HIP ISA compatibility check (e.g. gfx906 code objects on
+    # gfx90c-class devices). Rebased from GZGavinZhao/MIOpen 02f0fedf.
+    ./extend-miopen-isa-compatibility.patch
   ];
 
   outputs = [
@@ -175,6 +164,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     cmake
     rocm-cmake
+    # cmake/CopyExternalHeader.cmake does find_package(Python3 REQUIRED)
+    python3
     clr
   ];
 
@@ -182,11 +173,11 @@ stdenv.mkDerivation (finalAttrs: {
     hipblas
     hipblas-common
     rocblas
-    rocmlir
     half
     boost
     sqlite
     bzip2
+    zstd
     nlohmann_json
     frugally-deep
     roctracer
@@ -211,6 +202,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    # The standalone build FetchContents its dependencies.
+    (lib.cmakeBool "MIOPEN_STANDALONE_BUILD" false)
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" supportedTargets}"
     "-DGPU_TARGETS=${lib.concatStringsSep ";" supportedTargets}"
     "-DGPU_ARCHS=${lib.concatStringsSep ";" supportedTargets}"
@@ -229,6 +222,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "MIOPEN_USE_COMPOSABLEKERNEL" withComposableKernel)
     (lib.cmakeBool "MIOPEN_USE_HIPRTC" true)
     (lib.cmakeBool "MIOPEN_USE_COMGR" true)
+    # hipconv's cdna4 kernels fail with clang 24 ("reference to __host__ variable in __device__ function").
+    (lib.cmakeBool "MIOPEN_USE_HIPCONV" false)
     "-DCMAKE_HIP_COMPILER_ROCM_ROOT=${clr}"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
@@ -243,6 +238,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # Keep the rocmClangStdenv compiler instead of MIOpen's ClangToolChain.cmake.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'if(NOT CMAKE_TOOLCHAIN_FILE AND NOT DEFINED ENV{CMAKE_TOOLCHAIN_FILE})' 'if(FALSE)'
+
+    # ROCm 10 clang and C++20 add warnings throughout; drop -Werror like composable_kernel.
+    substituteInPlace cmake/EnableCompilerWarnings.cmake \
+      --replace-fail '    -Werror' '    -Wno-error'
+
     substituteInPlace cmake/ClangTidy.cmake \
       --replace-fail 'macro(enable_clang_tidy)' 'macro(enable_clang_tidy)
       endmacro()
@@ -250,10 +253,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'function(clang_tidy_check TARGET)' 'function(clang_tidy_check TARGET)
       return()'
 
-    patchShebangs test src/composable_kernel fin utils install_deps.cmake
+    patchShebangs test fin utils install_deps.cmake
 
+    # Runtime hiprtc compilation finds ROCm headers only through ROCM_PATH; default it.
     substituteInPlace src/comgr.cpp \
-      --replace-fail '"/opt/rocm"' '"${hiprtcCompileRocmPath}"'
+      --replace-fail 'auto rocm_path = env::value(ROCM_PATH);' 'auto rocm_path = env::value(ROCM_PATH);
+        if(rocm_path.empty())
+            rocm_path = "${hiprtcCompileRocmPath}";'
   ''
   + linkKDBsTo "src/kernels"
   + ''
diff --git a/pkgs/development/rocm-modules/10/miopen/extend-miopen-isa-compatibility.patch b/pkgs/development/rocm-modules/10/miopen/extend-miopen-isa-compatibility.patch
new file mode 100644
index 000000000000..eff7f1bda61b
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/miopen/extend-miopen-isa-compatibility.patch
@@ -0,0 +1,40 @@
+diff --git a/src/hip/handlehip.cpp b/src/hip/handlehip.cpp
+--- a/src/hip/handlehip.cpp	2026-09-23 21:21:51.170790313 -0700
++++ b/src/hip/handlehip.cpp	2026-09-23 21:21:51.190325176 -0700
+@@ -217,8 +217,35 @@
+     {
+         hipDeviceProp_t props{};
+         (void)hipGetDeviceProperties(&props, device);
+-        const std::string name(props.gcnArchName);
++        std::string name(props.gcnArchName);
+         MIOPEN_LOG_NQI("Raw device name: " << name);
++
++        // Coerce device name so MIOpen selects a compatible ISA's kernels on
++        // GPUs that share a binary-compatible base (e.g. gfx906/MI50 -> gfx900).
++        // Ported from GZGavinZhao's "Extend MIOpen ISA compatibility" onto
++        // ROCm 10 (get_device_name now (void)-casts hipGetDeviceProperties).
++        size_t loc = std::string::npos;
++        if((loc = name.find("gfx103")) != std::string::npos)
++        {
++            size_t offset = std::char_traits<char>::length("gfx103");
++            name.at(loc + offset) = '0';
++        }
++        else if((loc = name.find("gfx101")) != std::string::npos)
++        {
++            size_t offset = std::char_traits<char>::length("gfx101");
++            name.at(loc + offset) = '0';
++        }
++        else if((loc = name.find("gfx90")) != std::string::npos)
++        {
++            size_t offset = std::char_traits<char>::length("gfx90");
++            char ver = name.at(loc + offset);
++            if(ver == '2' || ver == '6' || ver == '9' || ver == 'c')
++            {
++                name.at(loc + offset) = '0';
++            }
++        }
++
++        MIOPEN_LOG_NQI("Coerced device name: " << name);
+         return name; // NOLINT (performance-no-automatic-move)
+     }
+ 
