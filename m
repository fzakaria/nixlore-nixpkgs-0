From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.aotriton: 0.13b -> 0.15b
Date: Wed, 09 Dec 2026 22:43:28 +0000
Message-ID: <600068.patch.4ca1e16aee50@nixpkgs.nixlore.dev>
In-Reply-To: <600068@nixpkgs.nixlore.dev>
References: <600068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600068/commits/4ca1e16aee50ea64f1f704158d968bb5dd0c1acd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../7/aotriton/aiter-no-git-checkout.patch    |  10 +-
 .../rocm-modules/7/aotriton/default.nix       |  48 ++++---
 .../rocm-modules/7/aotriton/flydsl-llvm.nix   |  75 +++++++++++
 .../7/aotriton/flydsl/default.nix             | 122 ++++++++++++++++++
 .../runtime-rocm-honour-rocm-path.patch       |  35 +++++
 .../rocm-modules/7/aotriton/pip.patch         |   6 +-
 .../7/aotriton/use-response-file.patch        |  17 +--
 7 files changed, 279 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/7/aotriton/flydsl-llvm.nix
 create mode 100644 pkgs/development/rocm-modules/7/aotriton/flydsl/default.nix
 create mode 100644 pkgs/development/rocm-modules/7/aotriton/flydsl/runtime-rocm-honour-rocm-path.patch

diff --git a/pkgs/development/rocm-modules/7/aotriton/aiter-no-git-checkout.patch b/pkgs/development/rocm-modules/7/aotriton/aiter-no-git-checkout.patch
index 60f150f43a2e..ce776c4cbbe6 100644
--- a/pkgs/development/rocm-modules/7/aotriton/aiter-no-git-checkout.patch
+++ b/pkgs/development/rocm-modules/7/aotriton/aiter-no-git-checkout.patch
@@ -1,9 +1,9 @@
 diff --git a/v3src/CMakeLists.txt b/v3src/CMakeLists.txt
-index 8d2f62e..f7eb928 100644
+index a66aae5..ffbaf97 100644
 --- a/v3src/CMakeLists.txt
 +++ b/v3src/CMakeLists.txt
-@@ -90,52 +90,6 @@ else()
-   set(AOTRITON_ENABLE_FP32 0)
+@@ -127,52 +127,6 @@ else()
+   set(AOTRITON_DEBUG_SKIP_TRITON_KERNELS_ENV 0)
  endif()
  
 -if(NOT AOTRITON_NOIMAGE_MODE)
@@ -53,5 +53,5 @@ index 8d2f62e..f7eb928 100644
 -endif()
 -
  ## Generate Bare.* files and shim files
- execute_process(
- COMMAND ${CMAKE_COMMAND}
+ # AOTRITON_DEBUG_SKIP_TRITON_KERNELS is passed to the generator rather than acted on
+ # here: it makes the generator omit Triton image rules from Bare.compile/Bare.cluster,
diff --git a/pkgs/development/rocm-modules/7/aotriton/default.nix b/pkgs/development/rocm-modules/7/aotriton/default.nix
index 9576d8d2cbfa..093e490a2376 100644
--- a/pkgs/development/rocm-modules/7/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/7/aotriton/default.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
+  callPackage,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
+  gitMinimal,
   rocm-cmake,
   clr,
   python3,
@@ -43,10 +44,13 @@ let
     if anySupportedTargets then lib.concatStringsSep ";" supportedTargets else "gfx1200";
   sourceRoot = "aotriton";
   suffix = if !anySupportedTargets then "-shim" else "${clr.gpuArchSuffix}";
+
+  flydsl-llvm = callPackage ./flydsl-llvm.nix { inherit python3; };
+  flydsl = python3.pkgs.callPackage ./flydsl { inherit clr flydsl-llvm; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aotriton${suffix}";
-  version = "0.13b";
+  version = "0.15b";
   inherit sourceRoot;
 
   srcs = [
@@ -54,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "ROCm";
       repo = "aotriton";
       tag = finalAttrs.version;
-      hash = "sha256-yFOZ0DwpHZo26IxNO5izZlkfBfE0KNd5mYOdmts8Mg8=";
+      hash = "sha256-ekc1ROs+gLOxlUU0+lK2mVTD3B8HkYb9nZrixi5f8p4=";
       # for reference false is the default, setting it here to document upstream has an unused triton submodule that is ~500MB we don't want to download.
       fetchSubmodules = false;
       name = sourceRoot;
@@ -62,28 +66,17 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchFromGitHub {
       owner = "ROCm";
       repo = "aiter";
-      tag = "v0.1.11";
-      hash = "sha256-e1C/baFYkm1/iuLUCcCLyiHfivRgBb96lnVGH9mOmM0=";
+      # See third_party/aiter.txt
+      tag = "v0.1.22";
+      hash = "sha256-jR0RWJSkHV9i0UIad4GVk+XoeU4EqAtQfj11Jh5gLgU=";
       name = "aiter";
     })
   ];
 
-  # link aiter source where build would normally put it via git checkout
-  postUnpack = ''
-    ln -s aiter ${sourceRoot}/third_party/aiter
-  '';
-
   patches = [
     ./aiter-no-git-checkout.patch
     ./pip.patch
     ./use-response-file.patch
-    # Backport of "flash: make empty composed offsets one-element tensors for
-    # Triton 3.9" (merged upstream as part of fb3d390, the 0.15b release).
-    (fetchpatch2 {
-      name = "triton-3.9-composed-tensors.patch";
-      url = "https://github.com/ROCm/aotriton/commit/ab24ced82e999dfaf05dfee46f6da50ca2c0561f.patch?full_index=1";
-      hash = "sha256-63cd9xeoD9UnHmJEef0cfTqrF7wW05tDyqckkvdfJFY=";
-    })
   ];
 
   cmakeBuildType = "RelWithDebInfo";
@@ -99,12 +92,14 @@ stdenv.mkDerivation (finalAttrs: {
     CFLAGS = "-w -g1 -gz -Wno-c++11-narrowing";
     CXXFLAGS = finalAttrs.env.CFLAGS;
     TRITON_STORE_BINARY_ONLY = 1; # reduce triton disk space usage
-    AOTRITON_GIT_TREESHA1 = "0a9c220761603465c794bc6522564452d43ebc23"; # git rev-parse 'HEAD^{tree}'
+    AOTRITON_GIT_TREESHA1 = "162eacc0555cea7afd748764d51d474b84797f61"; # git rev-parse 'HEAD^{tree}'
     TRITON_DEFAULT_FP_FUSION = "1"; # Silence warning introduced in triton 3.9 https://github.com/triton-lang/triton/pull/12479
   };
 
   nativeBuildInputs = [
     cmake
+    # find_package(Git REQUIRED) runs even though AOTRITON_FLYDSL_KERNEL_ROOT skips the clone
+    gitMinimal
     rocm-cmake
     pkg-config
     python3
@@ -156,6 +151,18 @@ stdenv.mkDerivation (finalAttrs: {
       "-DVENV_DIR=$(pwd)/build/venv/"
       "-DVENV_BIN_PYTHON=$(pwd)/build/venv/bin/python"
     )
+  ''
+  # The kernel generator looks for AITER's prebuilt .co files under <build>/v3src/aiter,
+  # where upstream would `git clone` it
+  + lib.optionalString anySupportedTargets ''
+    mkdir -p build/v3src
+    ln -s $NIX_BUILD_TOP/aiter build/v3src/aiter
+  ''
+  # Upstream builds this wheel against the LLVM pinned in third_party/flydsl-llvm.txt
+  + lib.optionalString anySupportedTargets ''
+    cmakeFlagsArray+=(
+      "-DAOTRITON_USE_LOCAL_FLYDSL_WHEEL=$(echo ${flydsl.dist}/*.whl)"
+    )
   '';
 
   cmakeFlags = [
@@ -178,8 +185,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Note: build will warn "AMDGPU_TARGETS was not set, and system GPU detection was unsuccsesful."
     # but this can safely be ignored, aotriton uses a different approach to pass targets
     (lib.cmakeFeature "AOTRITON_TARGET_ARCH" supportedTargets')
+    # FlyDSL kernel sources (third_party/flydsl-kernel.txt), same commit as the compiler
+    (lib.cmakeFeature "AOTRITON_FLYDSL_KERNEL_ROOT" "${flydsl.src}")
   ];
 
+  passthru.flydsl = flydsl;
+  passthru.flydsl-llvm = flydsl-llvm;
+
   passthru.tests = {
     # regression test that aotriton so doesn't crash in static constructor
     # currently known to fail on rocm toolchain but fine with default stdenv
diff --git a/pkgs/development/rocm-modules/7/aotriton/flydsl-llvm.nix b/pkgs/development/rocm-modules/7/aotriton/flydsl-llvm.nix
new file mode 100644
index 000000000000..eb46d3660670
--- /dev/null
+++ b/pkgs/development/rocm-modules/7/aotriton/flydsl-llvm.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  triton-llvm,
+}:
+
+let
+  python = python3.withPackages (ps: [
+    ps.nanobind
+    ps.numpy
+    ps.pybind11
+  ]);
+in
+# LLVM/MLIR that aotriton requires its FlyDSL compiler to be built against.
+# Upstream builds it with `.ci/runc-build-llvm-tarball.sh`, whose configuration is mirrored here.
+(triton-llvm.override {
+  buildDocs = false;
+  buildMan = false;
+  buildTests = false;
+  llvmProjectsToBuild = [
+    "llvm"
+    "lld"
+    "mlir"
+  ];
+}).overrideAttrs
+  (old: {
+    pname = "aotriton-flydsl-llvm";
+    version = "24.0.0-unstable-2026-09-02";
+
+    # See https://github.com/ROCm/aotriton/blob/0.15b/third_party/flydsl-llvm.txt
+    src = fetchFromGitHub {
+      owner = "ROCm";
+      repo = "llvm-project";
+      rev = "78302f03ff2523524989bd010a4896101a690330";
+      hash = "sha256-40b0tyzR+IGrKrEVi/11hohX4fFv7EMfrZf7gT33qaQ=";
+    };
+
+    nativeBuildInputs = [ python ] ++ old.nativeBuildInputs;
+
+    cmakeFlags = old.cmakeFlags ++ [
+      (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+      (lib.cmakeBool "LLVM_BUILD_LLVM_DYLIB" false)
+      (lib.cmakeBool "LLVM_ENABLE_ASSERTIONS" true)
+      # Built with -pedantic-errors, which turns the duplicate _LIBCPP_HARDENING_MODE
+      # (assertions + cc-wrapper hardening) into an error
+      (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
+      (lib.cmakeBool "LLVM_INCLUDE_EXAMPLES" false)
+      (lib.cmakeBool "MLIR_ENABLE_BINDINGS_PYTHON" true)
+      (lib.cmakeFeature "MLIR_BINDINGS_PYTHON_NB_DOMAIN" "mlir")
+      (lib.cmakeFeature "Python3_EXECUTABLE" python.interpreter)
+      (lib.cmakeFeature "nanobind_DIR" "${python3.pkgs.nanobind}/${python3.sitePackages}/nanobind/cmake")
+    ];
+
+    # LLVM_ENABLE_ASSERTIONS sets _LIBCPP_HARDENING_MODE itself; the wrapper's definition
+    # triggers a redefinition warning per translation unit
+    hardeningDisable = [
+      "libcxxhardeningextensive"
+      "libcxxhardeningfast"
+    ];
+
+    # `CMake Error: cannot write to file "/build/source/llvm/build/lib/cmake/mlir/MLIRTargets.cmake": Permission denied`
+    postPatch = ''
+      chmod +w -R ./mlir
+    '';
+
+    postInstall = "";
+
+    meta = old.meta // {
+      description = "LLVM/MLIR toolchain used to build the FlyDSL compiler for aotriton";
+      homepage = "https://github.com/ROCm/llvm-project";
+      maintainers = [ ];
+      teams = [ lib.teams.rocm ];
+    };
+  })
diff --git a/pkgs/development/rocm-modules/7/aotriton/flydsl/default.nix b/pkgs/development/rocm-modules/7/aotriton/flydsl/default.nix
new file mode 100644
index 000000000000..046868e6a95c
--- /dev/null
+++ b/pkgs/development/rocm-modules/7/aotriton/flydsl/default.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  clr,
+  flydsl-llvm,
+  libedit,
+  libxml2,
+
+  # build-system
+  setuptools,
+  wheel,
+  pybind11,
+  nanobind,
+  numpy,
+}:
+
+# FlyDSL compiler, pinned and built the way aotriton expects it.
+# See https://github.com/ROCm/aotriton/blob/0.15b/third_party/flydsl-compiler.txt
+# and https://github.com/ROCm/aotriton/blob/0.15b/.ci/build_flydsl_wheel.sh
+buildPythonPackage (finalAttrs: {
+  pname = "flydsl";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "FlyDSL";
+    rev = "421935cc6f09fd9b27d5d5ae52e0960e18834bd5";
+    fetchSubmodules = true;
+    hash = "sha256-cnylk1crmgXD0S2ktqfSxQpM11xwwVR7kikTyXNhr8A=";
+  };
+
+  patches = [
+    # From aotriton's .ci/flydsl-patch/
+    ./runtime-rocm-honour-rocm-path.patch
+  ];
+
+  postPatch =
+    # The `cmake` PyPI shim is only needed to drive scripts/build.sh, which we replace.
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail '"cmake",' ""
+    ''
+    # The MLIR runtime libraries are copied from the read-only LLVM store path, then patchelf'd.
+    # Stub generation hardcodes /bin/bash.
+    + ''
+      substituteInPlace python/mlir_flydsl/CMakeLists.txt \
+        --replace-fail \
+          'COMMAND bash -c "patchelf' \
+          'COMMAND chmod -R u+w "''${_MLIR_LIBS_DIR}" COMMAND bash -c "patchelf' \
+        --replace-fail "COMMAND /bin/bash" "COMMAND bash"
+    '';
+
+  build-system = [
+    setuptools
+    wheel
+    pybind11
+    nanobind
+    numpy
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    clr
+    # Static LLVM/MLIR: its exported targets link against these
+    flydsl-llvm
+    libedit
+    libxml2
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  env = {
+    ROCM_PATH = "${clr}";
+    FLYDSL_RELEASE_TYPE = "release";
+    # Do not let setup.py strip/auditwheel the wheel, or rebuild via scripts/build.sh
+    FLY_BUILD_WHEEL = "0";
+    FLY_REBUILD = "0";
+  };
+
+  # Mirrors scripts/build.sh
+  preBuild = ''
+    cmake -S . -B build-fly -G Ninja \
+      -DCMAKE_BUILD_TYPE=Release \
+      -DMLIR_DIR=${flydsl-llvm}/lib/cmake/mlir \
+      -DPython3_EXECUTABLE=${python.interpreter} \
+      -Dnanobind_DIR=${nanobind}/${python.sitePackages}/nanobind/cmake \
+      -DHIP_PLATFORM=amd
+    cmake --build build-fly -j$NIX_BUILD_CORES
+  '';
+
+  # Lets the rpath shrinking drop the build tree from the extension modules' runpath
+  preFixup = ''
+    rm -r build-fly
+  '';
+
+  dependencies = [ numpy ];
+
+  # flydsl.compiler imports torch, which aotriton stubs out (python/flyc_bootstrap.py)
+  pythonImportsCheck = [
+    "flydsl"
+    "flydsl._mlir.ir"
+  ];
+
+  meta = {
+    description = "Python DSL and MLIR compiler for AMD GPU kernels (pinned for aotriton)";
+    homepage = "https://github.com/ROCm/FlyDSL";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/7/aotriton/flydsl/runtime-rocm-honour-rocm-path.patch b/pkgs/development/rocm-modules/7/aotriton/flydsl/runtime-rocm-honour-rocm-path.patch
new file mode 100644
index 000000000000..ab54345629b8
--- /dev/null
+++ b/pkgs/development/rocm-modules/7/aotriton/flydsl/runtime-rocm-honour-rocm-path.patch
@@ -0,0 +1,35 @@
+From: AOTriton CI <noreply@amd.com>
+Subject: [PATCH] Runtime/ROCm: honour ROCM_PATH, so TheRock works
+
+`find_package(hip REQUIRED CONFIG PATHS ${_rocm_paths})` looked only at
+/opt/rocm*, which a TheRock (rocm-sdk) installation is not: its root is a
+Python site-packages directory reported by `rocm-sdk path --root`.
+
+When ROCM_PATH is set it names the installation to use, so use that one and
+nothing else -- searching /opt/rocm* as well would let a classical install
+present on the same machine answer first. The glob remains the behaviour when
+ROCM_PATH is unset. Same precedence, and the same two lines, as AOTriton's own
+CMakeLists.txt.
+
+--- a/lib/Runtime/ROCm/CMakeLists.txt
++++ b/lib/Runtime/ROCm/CMakeLists.txt
+@@ -3,9 +3,16 @@
+ #
+ # FlyJitRuntime — thin ROCm runtime with GPU module caching.
+ 
+-file(GLOB _rocm_paths LIST_DIRECTORIES true "/opt/rocm*")
+-list(SORT _rocm_paths ORDER DESCENDING)
+-find_package(hip REQUIRED CONFIG PATHS ${_rocm_paths})
++if(DEFINED ENV{ROCM_PATH})
++  # A TheRock (rocm-sdk) root is a site-packages directory, not /opt/rocm.
++  # ROCM_PATH names the one installation meant; do not search for others.
++  list(APPEND CMAKE_PREFIX_PATH "$ENV{ROCM_PATH}/lib/cmake")
++  find_package(hip REQUIRED CONFIG)
++else()
++  file(GLOB _rocm_paths LIST_DIRECTORIES true "/opt/rocm*")
++  list(SORT _rocm_paths ORDER DESCENDING)
++  find_package(hip REQUIRED CONFIG PATHS ${_rocm_paths})
++endif()
+ 
+ add_library(FlyJitRuntime SHARED FlyRocmRuntimeWrappers.cpp)
+ target_include_directories(FlyJitRuntime PRIVATE
diff --git a/pkgs/development/rocm-modules/7/aotriton/pip.patch b/pkgs/development/rocm-modules/7/aotriton/pip.patch
index 1542a8a87b23..a03e0a3b1e8b 100644
--- a/pkgs/development/rocm-modules/7/aotriton/pip.patch
+++ b/pkgs/development/rocm-modules/7/aotriton/pip.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index aba57b4..5b2f869 100644
+index 18a4815..faf8cad 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -236,7 +236,7 @@ execute_process(COMMAND ${CMAKE_COMMAND} -E env VIRTUAL_ENV=${VENV_DIR} "${VENV_
+@@ -382,7 +382,7 @@ execute_process(COMMAND ${CMAKE_COMMAND} -E env VIRTUAL_ENV=${VENV_DIR} "${VENV_
  # disposable and a non-editable install avoids leaking a .pth into the user's tree.
  # Configure-time (execute_process) because aotriton.generate is invoked at configure
  # time below (it must already be importable).
@@ -10,4 +10,4 @@ index aba57b4..5b2f869 100644
 +execute_process(COMMAND ${CMAKE_COMMAND} -E env VIRTUAL_ENV=${VENV_DIR} "${VENV_BIN_PYTHON}" -m pip install --no-build-isolation "${CMAKE_CURRENT_LIST_DIR}"
    COMMAND_ERROR_IS_FATAL ANY)
  
- set(ALL_TRITON_SOS "")
+ # Read venvs.<NAME> of the altwheel config: MODE is wheel, python or pep508.
diff --git a/pkgs/development/rocm-modules/7/aotriton/use-response-file.patch b/pkgs/development/rocm-modules/7/aotriton/use-response-file.patch
index 3f0370b7c73c..c826b7c1e279 100644
--- a/pkgs/development/rocm-modules/7/aotriton/use-response-file.patch
+++ b/pkgs/development/rocm-modules/7/aotriton/use-response-file.patch
@@ -1,11 +1,12 @@
-diff --git a/v3src/CMakeLists.txt b/v3src/CMakeLists.txt
---- a/v3src/CMakeLists.txt
-+++ b/v3src/CMakeLists.txt
-@@ -365,6 +365,7 @@ file(STRINGS "${AOTRITON_V2_BUILD_DIR}/Bare.shim" SHIM_CC_FILES ENCODING UTF-8)
- aux_source_directory(. CC_FILES)
- aux_source_directory(flash/ FLASH_CC_FILES)
- aux_source_directory(flash/aiter FLASH_AITER_CC_FILES)
- add_library(aotriton_v2 SHARED ${SHIM_CC_FILES} ${CC_FILES} ${FLASH_CC_FILES} ${FLASH_AITER_CC_FILES})
+diff --git a/v3src/hip-dependent/CMakeLists.txt b/v3src/hip-dependent/CMakeLists.txt
+index 3333739..e1a96a6 100644
+--- a/v3src/hip-dependent/CMakeLists.txt
++++ b/v3src/hip-dependent/CMakeLists.txt
+@@ -6,6 +6,7 @@
+ aux_source_directory(. HIP_CC_FILES)
+ 
+ add_library(aotriton_v2 SHARED ${HIP_CC_FILES})
 +set_property(TARGET aotriton_v2 PROPERTY RULE_LAUNCH_LINK "env NIX_CC_USE_RESPONSE_FILE=1")
  set_target_properties(aotriton_v2 PROPERTIES LINKER_LANGUAGE CXX)
  target_link_libraries(aotriton_v2 PRIVATE ${CMAKE_DL_LIBS})
+ if(AOTRITON_ENABLE_SUFFIX)
