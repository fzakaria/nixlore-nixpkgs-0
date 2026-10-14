From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/36] rocmPackages.miopen: 3.6.0 (standalone build off, ISA compat, hipconv off)
Date: Wed, 14 Oct 2026 04:43:59 +0000
Message-ID: <573885.patch.cda386e04b0a@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/cda386e04b0ae8a340755e86e72162508d546770
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MIOpen 3.6.0 defaults MIOPEN_STANDALONE_BUILD ON (FetchContents its deps)
and dropped Boost/OpenCL for C++20. Build with STANDALONE_BUILD=OFF and
supplied deps, neutralise -Werror, and add
extend-miopen-isa-compatibility.patch (rebased from GZGavinZhao 02f0fedf)
to keep the ISA-compat behaviour.

Disable the new hipconv convolution subsystem. It serves only cdna3/cdna4/
cdna5 (gfx942/gfx950 and newer), its CMake unconditionally compiles every
arch dir, and the cdna4 direct_wgrad kernels do not compile with clang 24,
which rejects their `static constexpr` members and namespace-scope constexpr
variable templates as references to __host__ variables in __device__ code.
conv_hipconv.cpp self-guards on MIOPEN_USE_HIPCONV, so other targets are
unaffected. Re-enable once the kernels build with clang 24.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../rocm-modules/miopen/default.nix           | 74 +++++++++++++------
 .../extend-miopen-isa-compatibility.patch     | 40 ++++++++++
 2 files changed, 92 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/miopen/extend-miopen-isa-compatibility.patch

diff --git a/pkgs/development/rocm-modules/miopen/default.nix b/pkgs/development/rocm-modules/miopen/default.nix
index 881b0a2bbbdf..1371cd97e6c1 100644
--- a/pkgs/development/rocm-modules/miopen/default.nix
+++ b/pkgs/development/rocm-modules/miopen/default.nix
@@ -31,9 +31,11 @@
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
@@ -43,8 +45,11 @@
 
 let
   # FIXME: cmake files need patched to include this properly
-  cFlags = "-Wno-documentation-pedantic --offload-compress -I${hipblas-common}/include -I${hipblas}/include -I${roctracer}/include -I${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
-  version = "7.2.4";
+  # -Wno-covered-switch-default: MIOpen builds -Werror and the ROCm clang flags
+  # nixpkgs nlohmann_json 3.12.0 switch(...) default labels. -isystem the
+  # nlohmann headers so its header warnings are not treated as MIOpen -Werror errors.
+  cFlags = "-Wno-documentation-pedantic -Wno-covered-switch-default --offload-compress -I${hipblas-common}/include -I${hipblas}/include -I${roctracer}/include -isystem ${nlohmann_json}/include -I${sqlite.dev}/include -I${rocrand}/include";
+  version = "10.1.0";
 
   # Targets outside this list will get
   # error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
@@ -124,37 +129,24 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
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
@@ -174,6 +166,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     cmake
     rocm-cmake
+    # cmake/CopyExternalHeader.cmake does find_package(Python3 REQUIRED)
+    python3
     clr
   ];
 
@@ -186,6 +180,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     sqlite
     bzip2
+    zstd
     nlohmann_json
     frugally-deep
     roctracer
@@ -210,6 +205,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    # MIOpen defaults MIOPEN_STANDALONE_BUILD=ON (when no toolchain
+    # file is set, as here), which FetchContents Eigen/nlohmann_json/frugally-deep/
+    # bzip2/sqlite/gtest at configure — blocked in the Nix sandbox. Turn it OFF and
+    # rely on the deps provided via buildInputs (find_package resolves them).
+    (lib.cmakeBool "MIOPEN_STANDALONE_BUILD" false)
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" supportedTargets}"
     "-DGPU_TARGETS=${lib.concatStringsSep ";" supportedTargets}"
     "-DGPU_ARCHS=${lib.concatStringsSep ";" supportedTargets}"
@@ -228,6 +228,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "MIOPEN_USE_COMPOSABLEKERNEL" withComposableKernel)
     (lib.cmakeBool "MIOPEN_USE_HIPRTC" true)
     (lib.cmakeBool "MIOPEN_USE_COMGR" true)
+    # Disable the vendored `hipconv` convolution subsystem (new in 10.1). It serves
+    # only cdna3/cdna4/cdna5 (gfx942/gfx950 and newer). Its CMake unconditionally
+    # compiles every arch dir under src/hipconv/src/arch/*, and the cdna4
+    # `direct_wgrad` kernels do not compile with clang 24, which rejects their
+    # `static constexpr` members and `constexpr` variable templates as "reference to
+    # __host__ variable in __device__ function". conv_hipconv.cpp self-guards on
+    # MIOPEN_USE_HIPCONV, so other targets are unaffected. Re-enable once the
+    # kernels build with clang 24.
+    (lib.cmakeBool "MIOPEN_USE_HIPCONV" false)
     "-DCMAKE_HIP_COMPILER_ROCM_ROOT=${clr}"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
@@ -242,6 +251,21 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # MIOpen forces its own cmake/ClangToolChain.cmake as
+    # CMAKE_TOOLCHAIN_FILE when the caller passes none, which overrides the
+    # nixpkgs rocmClangStdenv compiler setup and leaves CMAKE_MAKE_PROGRAM unset.
+    # Disable that auto-set (the else branch then also makes the standalone
+    # default OFF, matching -DMIOPEN_STANDALONE_BUILD=OFF).
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'if(NOT CMAKE_TOOLCHAIN_FILE AND NOT DEFINED ENV{CMAKE_TOOLCHAIN_FILE})' 'if(FALSE)'
+
+    # MIOpen builds -Werror, but the ROCm 10 clang + C++20
+    # emit new warnings from MIOpen's own code and newer standard/3rd-party headers
+    # (e.g. <ciso646> deprecation, covered-switch-default). Downgrade -Werror rather
+    # than chase each warning (matches how composable_kernel neutralises -Werror).
+    substituteInPlace cmake/EnableCompilerWarnings.cmake \
+      --replace-fail '    -Werror' '    -Wno-error'
+
     substituteInPlace cmake/ClangTidy.cmake \
       --replace-fail 'macro(enable_clang_tidy)' 'macro(enable_clang_tidy)
       endmacro()
@@ -249,10 +273,16 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'function(clang_tidy_check TARGET)' 'function(clang_tidy_check TARGET)
       return()'
 
-    patchShebangs test src/composable_kernel fin utils install_deps.cmake
+    patchShebangs test fin utils install_deps.cmake
 
+    # comgr.cpp reads the ROCM_PATH env var (no more /opt/rocm
+    # hardcode) and adds no include path when it is unset. Bake our curated
+    # hiprtc ROCm tree in as the fallback so runtime hiprtc kernel compilation
+    # (e.g. from torch) still finds ROCm headers when ROCM_PATH is not exported.
     substituteInPlace src/comgr.cpp \
-      --replace-fail '"/opt/rocm"' '"${hiprtcCompileRocmPath}"'
+      --replace-fail 'auto rocm_path = env::value(ROCM_PATH);' 'auto rocm_path = env::value(ROCM_PATH);
+        if(rocm_path.empty())
+            rocm_path = "${hiprtcCompileRocmPath}";'
   ''
   + linkKDBsTo "src/kernels"
   + ''
diff --git a/pkgs/development/rocm-modules/miopen/extend-miopen-isa-compatibility.patch b/pkgs/development/rocm-modules/miopen/extend-miopen-isa-compatibility.patch
new file mode 100644
index 000000000000..eff7f1bda61b
--- /dev/null
+++ b/pkgs/development/rocm-modules/miopen/extend-miopen-isa-compatibility.patch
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
