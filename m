From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.triton: 3.8.0 -> 3.9.0
Date: Fri, 06 Nov 2026 23:52:19 +0000
Message-ID: <584207.patch.cc7f74eb31e3@nixpkgs.nixlore.dev>
In-Reply-To: <584207@nixpkgs.nixlore.dev>
References: <584207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584207/commits/cc7f74eb31e3b060b3111a5ecc227a8c27c72fac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/triton-lang/triton/compare/v3.8.0...v3.9.0

Changelog: https://github.com/triton-lang/triton/releases/tag/v3.9.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/triton/amd-codegen.nix     | 107 ++++++++++++++++++
 .../python-modules/triton/default.nix         |  45 +++++++-
 2 files changed, 146 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/triton/amd-codegen.nix

diff --git a/pkgs/development/python-modules/triton/amd-codegen.nix b/pkgs/development/python-modules/triton/amd-codegen.nix
new file mode 100644
index 000000000000..b5e7ac148882
--- /dev/null
+++ b/pkgs/development/python-modules/triton/amd-codegen.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  python,
+
+  # The triton source tree, which holds the codegen library sources
+  tritonSrc,
+  tritonVersion,
+}:
+
+# Since triton 3.9.0, AMDGPU code generation lives in a standalone shared library, linked
+# statically against its own (separately pinned) LLVM so its option registry stays independent
+# of the LLVM used by triton's core library.
+# https://github.com/triton-lang/triton/pull/11485
+stdenv.mkDerivation (finalAttrs: {
+  pname = "triton-amd-codegen";
+  version = tritonVersion;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # See https://github.com/triton-lang/triton/blob/v3.9.0/cmake/amd-llvm-info.json
+  src = fetchFromGitHub {
+    owner = "triton-lang";
+    repo = "llvm-project";
+    rev = "6bc4aaf6641c56ee104f6200c96a6a571bc77052";
+    hash = "sha256-v07CS4VudsFksZrPIjWme6FEGim7IVC8lrKRmaPPpd8=";
+  };
+  llvmBuildNumber = 1;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    python
+  ];
+
+  # The cmake setup hook only selects Ninja when `buildPhase` is left as-is
+  env.CMAKE_GENERATOR = "Ninja";
+
+  # Mirrors the `amd-codegen` LLVM build of upstream:
+  # https://github.com/triton-lang/triton/blob/v3.9.0/.github/workflows/llvm-build.yml
+  cmakeDir = "../llvm";
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" "AMDGPU")
+    (lib.cmakeFeature "LLVM_ENABLE_PROJECTS" "")
+    (lib.cmakeFeature "LLVM_DISTRIBUTION_COMPONENTS" "llvm-headers;llvm-libraries;cmake-exports")
+    (lib.cmakeBool "LLVM_BUILD_TOOLS" false)
+    (lib.cmakeBool "LLVM_BUILD_UTILS" false)
+    (lib.cmakeBool "LLVM_INCLUDE_TESTS" false)
+    (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
+    (lib.cmakeBool "LLVM_INCLUDE_EXAMPLES" false)
+    (lib.cmakeBool "LLVM_ENABLE_PIC" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
+    (lib.cmakeBool "LLVM_BUILD_LLVM_DYLIB" false)
+    (lib.cmakeBool "LLVM_LINK_LLVM_DYLIB" false)
+    # Keep the resulting library self-contained
+    (lib.cmakeBool "LLVM_ENABLE_ZLIB" false)
+    (lib.cmakeBool "LLVM_ENABLE_ZSTD" false)
+    (lib.cmakeBool "LLVM_ENABLE_LIBXML2" false)
+  ];
+
+  # The static LLVM SDK is only needed to build the codegen library, keep it out of $out
+  preConfigure = ''
+    appendToVar cmakeFlags "-DCMAKE_INSTALL_PREFIX=$NIX_BUILD_TOP/llvm-sdk"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ninja -j$NIX_BUILD_CORES install-distribution
+
+    cmake -G Ninja \
+      -S ${tritonSrc}/third_party/amd/backend/codegen \
+      -B codegen-build \
+      -DCMAKE_BUILD_TYPE=Release \
+      -DCMAKE_INSTALL_PREFIX=$out \
+      -DLLVM_DIR=$NIX_BUILD_TOP/llvm-sdk/lib/cmake/llvm \
+      -DTRITON_AMD_LLVM_REVISION=${finalAttrs.src.rev}-${toString finalAttrs.llvmBuildNumber}
+    ninja -C codegen-build -j$NIX_BUILD_CORES
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    ninja -C codegen-build install
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Standalone AMDGPU code generation library for triton";
+    homepage = "https://github.com/triton-lang/triton";
+    license = with lib.licenses; [
+      mit
+      asl20
+      llvm-exception
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index e6491e36991f..b01072c8e220 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -12,6 +12,7 @@
   cudaPackages,
 
   # build-system
+  nanobind,
   setuptools,
 
   # nativeBuildInputs
@@ -26,13 +27,13 @@
   libxml2,
   ncurses,
   nlohmann_json,
-  pybind11,
   zlib,
 
   # dependencies
   filelock,
 
   # passthru
+  callPackage,
   python,
   pytestCheckHook,
   torchWithRocm,
@@ -48,7 +49,7 @@ let
 in
 buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "triton";
-  version = "3.8.0";
+  version = "3.9.0";
   pyproject = true;
 
   # Remember to bump triton-llvm as well!
@@ -56,7 +57,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     owner = "triton-lang";
     repo = "triton";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ynBRAtCxAkEmV470rxZ7h6I1MBMEDd5OImH4ZhBAj3Y=";
+    hash = "sha256-ZjOGVWGef4PcHPWOXO88jrT8Pstn+eXGB3BmDcoDlcE=";
   };
 
   patches = [
@@ -87,6 +88,11 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
       substituteInPlace pyproject.toml \
         --replace-fail "cmake>=3.20,<4.0" "cmake>=3.20"
     ''
+    # Upstream pins nanobind to an exact version
+    + ''
+      substituteInPlace pyproject.toml \
+        --replace-fail '"nanobind==2.10.2"' '"nanobind"'
+    ''
     # Avoid downloading dependencies remove any downloads
     + ''
       substituteInPlace setup.py \
@@ -94,7 +100,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     ''
     # `is_git_repo` shells out to `git`, which is absent from the sandbox, and only
     # handles `CalledProcessError`. Upstream already tolerates a missing `git` at the
-    # call site: https://github.com/triton-lang/triton/blob/v3.8.0/setup.py#L84
+    # call site: https://github.com/triton-lang/triton/blob/v3.9.0/setup.py#L82
     + ''
       substituteInPlace setup.py \
         --replace-fail \
@@ -103,6 +109,14 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
           'except (subprocess.CalledProcessError, FileNotFoundError):
               return False'
     ''
+    # DAGBuilder.cpp uses `llvm::MIRParser`, which is only resolved transitively with a static LLVM:
+    # `undefined reference to symbol '_ZN4llvm9MIRParser13parseIRModule...'`
+    + ''
+      substituteInPlace third_party/amd/lib/Target/MIRDAG/CMakeLists.txt \
+        --replace-fail \
+          "LLVMCodeGen" \
+          "LLVMCodeGen LLVMMIRParser"
+    ''
     # Don't fetch googletest
     + ''
       substituteInPlace cmake/AddTritonUnitTest.cmake \
@@ -119,6 +133,15 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
           'cc = os.environ.get("CC", "${lib.getExe' effectiveStdenv.cc "cc"}")'
     ''
 
+    # AMDGPU code generation is dlopened from a standalone library, built separately.
+    # It can still be overridden at runtime with `TRITON_AMD_CODEGEN_PATH`.
+    + ''
+      substituteInPlace third_party/amd/backend/compiler.py \
+        --replace-fail \
+          'return str(Path(__file__).parent / "lib" / library)' \
+          'return "${finalAttrs.passthru.amd-codegen}/lib/libtriton_amd_codegen.so"'
+    ''
+
     # triton will try dlopening libcublas.so at runtime
     + lib.optionalString cudaSupport ''
       substituteInPlace third_party/nvidia/include/cublas_instance.h \
@@ -127,7 +150,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
           '"${lib.getLib cudaPackages.libcublas}/lib/libcublas.so"'
     '';
 
-  build-system = [ setuptools ];
+  build-system = [
+    nanobind
+    setuptools
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -158,7 +184,6 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     gtest
     libxml2.dev
     ncurses
-    pybind11
     zlib
   ];
 
@@ -186,6 +211,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   env = {
     TRITON_BUILD_PROTON = "OFF";
     TRITON_OFFLINE_BUILD = true;
+    # Skip fetching the prebuilt AMDGPU codegen library, see `postPatch`
+    TRITON_AMD_CODEGEN_PATH = "${finalAttrs.passthru.amd-codegen}/lib/libtriton_amd_codegen.so";
   }
   // lib.optionalAttrs cudaSupport {
     NIX_CFLAGS_COMPILE = toString [
@@ -228,6 +255,12 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
   passthru = {
     inherit cudaPackages;
+
+    amd-codegen = callPackage ./amd-codegen.nix {
+      tritonSrc = finalAttrs.src;
+      tritonVersion = finalAttrs.version;
+    };
+
     gpuCheck = effectiveStdenv.mkDerivation {
       pname = "triton-pytest";
       inherit (triton) version src;
