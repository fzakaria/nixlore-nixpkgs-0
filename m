From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/61] rocmPackages_10.rocmlir-triton: init at 10.1
Date: Tue, 27 Oct 2026 04:26:53 +0000
Message-ID: <579524.patch.316bb835ef81@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/316bb835ef819ede9a0fe004d71dffa8c82aca0d
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocmlirTriton is the fork of rocMLIR that AMDMIGraphX 10.1 pins
(requirements.txt: ROCm/rocmlirTriton@release/rocm-rel-10.1, a branch;
the repository has no tags). ROCm/rocMLIR has no ROCm 10 release, so
rocmPackages_10 has no rocmlir; with aliases enabled, rocmlir and
rocmlir-rock throw with that explanation. The expression starts from
rocmPackages.rocmlir.

From "rocmPackages.rocmlir: track rocmlirTriton for therock-10.1":

ROCm 10.1's AMDMIGraphX (rocm-10.1) moved its rocMLIR pin to a new
upstream repo: requirements.txt pins
ROCm/rocmlirTriton@release/rocm-rel-10.1. It has no ROCm 10.x tag, so
track the branch-head commit directly, as the old ROCm/rocMLIR pin did.

Build fixes for the new source:
- pybind11 for the Rock Python bindings' find_package(pybind11).
- LLVM_TARGETS_TO_BUILD: append the native target unconditionally.
  Triton's librockcompiler_deps.cmake bundles host codegen
  (LLVMX86AsmParser/CodeGen/ Desc/Disassembler/Info) into the
  librockCompiler fat archive, which failed to link with AMDGPU-only.
- MLIR_INCLUDE_TESTS=false: the check-rocmlir lit suite DEPENDS on
  ci-performance-scripts, a target only created when
  MLIR_ENABLE_ROCM_RUNNER is on (off for the rock-compiler build), so
  Generate failed.
- preConfigure: give the build a writable HOME and TRITON_CACHE_PATH.
  Triton's build_helpers.py symlinks the in-tree LLVM into $HOME/.triton
  at configure time, which failed against the read-only
  /homeless-shelter.
- postPatch: patchShebangs the whole external/llvm-project/mlir subtree
  and drop the BufferDependencyAnalysis.cpp enum-class fix (file no
  longer ships).

Revised during the split review:

Package it as rocmlir-triton instead of replacing rocmlir. Point the
homepage at rocmlirTriton and remove the generic tag updater: the
revision must move together with MIGraphX's pin.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |   5 +
 .../10/rocmlir-triton/default.nix             | 176 ++++++++++++++++++
 2 files changed, 181 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/10/rocmlir-triton/default.nix

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 5c966e60298b..035dde57e92d 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -148,6 +148,11 @@ let
 
       rocalution = self.callPackage ./rocalution { };
 
+      # ROCm/rocMLIR has no ROCm 10 release; MIGraphX 10.1 pins this fork.
+      rocmlir-triton = self.callPackage ./rocmlir-triton {
+        buildRockCompiler = true;
+      };
+
       hipsolver = self.callPackage ./hipsolver { };
 
       hipblas-common = self.callPackage ./hipblas-common { };
diff --git a/pkgs/development/rocm-modules/10/rocmlir-triton/default.nix b/pkgs/development/rocm-modules/10/rocmlir-triton/default.nix
new file mode 100644
index 000000000000..68fcfc3eece2
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocmlir-triton/default.nix
@@ -0,0 +1,176 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  rocm-cmake,
+  clr,
+  libxml2,
+  libedit,
+  rocm-comgr,
+  rocm-device-libs,
+  rocm-runtime,
+  zstd,
+  zlib,
+  ncurses,
+  python3Packages,
+  buildRockCompiler ? false,
+  buildTests ? false, # `argument of type 'NoneType' is not iterable`
+}:
+
+# FIXME: rocmlir has an entire separate LLVM build in a subdirectory this is silly
+# It seems to be forked from AMD's own LLVM
+# If possible reusing the rocmPackages.llvm build would be better
+# Would have to confirm it is compatible with ROCm's tagged LLVM.
+# Fairly likely it's not given AMD's track record with forking their own software in incompatible ways
+# in subdirs
+
+# Theoretically, we could have our MLIR have an output
+# with the source and built objects so that we can just
+# use it as the external LLVM repo for this
+let
+  suffix = if buildRockCompiler then "-rock" else "";
+
+  llvmNativeTarget =
+    if stdenv.hostPlatform.isx86_64 then
+      "X86"
+    else if stdenv.hostPlatform.isAarch64 then
+      "AArch64"
+    else
+      throw "Unsupported ROCm LLVM platform";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocmlir-triton${suffix}";
+  version = "10.1";
+
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals (!buildRockCompiler) [
+    "external"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    # Snapshot of release/rocm-rel-10.1, the branch required by MIGraphX 10.1.
+    # Update this revision together with MIGraphX; the repository has no release tags.
+    repo = "rocmlirTriton";
+    rev = "f347064fea12aa0ab325e1244b65766652a2530c";
+    hash = "sha256-w/eGFiXDfmY9Yog+U037mIG7wEQ9nD/m8z/2sErSuE8=";
+  };
+
+  nativeBuildInputs = [
+    clr
+    cmake
+    rocm-cmake
+    python3Packages.python
+    python3Packages.tomli
+    # mlir/lib/Dialect/Rock/utility/Bindings/CMakeLists.txt does find_package(pybind11);
+    # without this the (buildRockCompiler) configure fails.
+    python3Packages.pybind11
+  ];
+
+  buildInputs = [
+    libxml2
+    libedit
+    rocm-comgr
+    rocm-runtime
+    rocm-device-libs
+  ];
+
+  propagatedBuildInputs = [
+    zstd
+    zlib
+    ncurses
+  ];
+
+  cmakeFlags = [
+    # The rock-compiler build must build the native (host) target too, not only
+    # AMDGPU: rocmlirTriton's librockcompiler_deps.cmake bundles the host codegen
+    # members (LLVMX86AsmParser/CodeGen/Desc/Disassembler/Info; Triton does host
+    # JIT) into the librockCompiler fat archive, so with LLVM_TARGETS_TO_BUILD=AMDGPU
+    # only the archive step fails with `No rule to make target '.../LLVMX86AsmParser'`.
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" "AMDGPU;${llvmNativeTarget}")
+    (lib.cmakeFeature "LLVM_USE_LINKER" "lld")
+    (lib.cmakeFeature "LLVM_ENABLE_ZSTD" "FORCE_ON")
+    (lib.cmakeFeature "LLVM_ENABLE_ZLIB" "FORCE_ON")
+    (lib.cmakeBool "LLVM_ENABLE_LIBCXX" true)
+    (lib.cmakeBool "LLVM_ENABLE_TERMINFO" true)
+    (lib.cmakeFeature "ROCM_PATH" "${clr}")
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeBool "MLIR_ENABLE_ROCM_RUNNER" (!buildRockCompiler))
+    (lib.cmakeBool "BUILD_FAT_LIBROCKCOMPILER" buildRockCompiler)
+  ]
+  ++ lib.optionals buildRockCompiler [
+    (lib.cmakeBool "LLVM_INCLUDE_TESTS" false)
+    # mlir/test declares the `check-rocmlir` lit suite with a DEPENDS on
+    # `ci-performance-scripts`, a target only created by mlir/utils/performance,
+    # which is gated behind MLIR_ENABLE_ROCM_RUNNER (= !buildRockCompiler, i.e. OFF
+    # here). With MLIR tests left ON, CMake's Generate step fails with `The
+    # dependency target "ci-performance-scripts" ... does not exist`. The
+    # rock-compiler build only needs librockCompiler, so turn MLIR tests off
+    # (LLVM_INCLUDE_TESTS above governs a different variable).
+    (lib.cmakeBool "MLIR_INCLUDE_TESTS" false)
+  ]
+  ++ lib.optionals (!buildRockCompiler) [
+    (lib.cmakeFeature "ROCM_TEST_CHIPSET" "gfx900")
+  ];
+
+  postPatch = ''
+    patchShebangs mlir
+    patchShebangs external/llvm-project/mlir
+
+    substituteInPlace mlir/utils/performance/common/CMakeLists.txt \
+      --replace-fail " PATHS /opt/rocm" ""
+  '';
+
+  # The source bundles Triton, whose external/triton/python/build_helpers.py
+  # symlinks the pinned in-tree LLVM into $TRITON_CACHE_PATH (= $HOME/.triton) at
+  # configure time. The sandbox HOME is the read-only /homeless-shelter, so give
+  # the build a writable HOME (and point TRITON_CACHE_PATH at it explicitly).
+  preConfigure = ''
+    export HOME="$(mktemp -d)"
+    export TRITON_CACHE_PATH="$HOME/.triton"
+  '';
+
+  dontBuild = true;
+  doCheck = true;
+
+  # Certain libs aren't being generated, try enabling tests next update
+  checkTarget =
+    if buildRockCompiler then
+      "librockCompiler"
+    else if buildTests then
+      "check-rocmlir"
+    else
+      "check-rocmlir-build-only";
+
+  postInstall =
+    let
+      libPath = lib.makeLibraryPath [
+        zstd
+        zlib
+        ncurses
+        clr
+        stdenv.cc.cc
+      ];
+    in
+    lib.optionalString (!buildRockCompiler) ''
+      mkdir -p $external/lib
+      cp -a external/llvm-project/llvm/lib/{*.a*,*.so*} $external/lib
+      patchelf --set-rpath $external/lib:$out/lib:${libPath} $external/lib/*.so*
+      patchelf --set-rpath $out/lib:$external/lib:${libPath} $out/{bin/*,lib/*.so*}
+    '';
+
+  meta = {
+    description = "Fork of rocMLIR, the MLIR-based convolution and GEMM kernel generator, used by MIGraphX";
+    homepage = "https://github.com/ROCm/rocmlirTriton";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
