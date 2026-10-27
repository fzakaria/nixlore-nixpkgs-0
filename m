From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/78] rocmPackages_10: copy MIGraphX, RPP, MIVisionX from rocmPackages
Date: Tue, 27 Oct 2026 04:27:06 +0000
Message-ID: <579527.patch.64a4ff2a2aa7@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/64a4ff2a2aa746728edfbe78226e1e15712f09be
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verbatim copies of the rocmPackages (ROCm 7.2.4) expressions for
migraphx, rpp, not yet part of the rocmPackages_10 scope. The following
commits update each one to ROCm 10.1, so their diffs read against 7.2.4.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../rocm-modules/10/migraphx/default.nix      | 208 ++++++++++++++++++
 .../10/migraphx/test-migraphx-driver.nix      |  47 ++++
 .../rocm-modules/10/rpp/default.nix           |  77 +++++++
 3 files changed, 332 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/10/migraphx/default.nix
 create mode 100644 pkgs/development/rocm-modules/10/migraphx/test-migraphx-driver.nix
 create mode 100644 pkgs/development/rocm-modules/10/rpp/default.nix

diff --git a/pkgs/development/rocm-modules/10/migraphx/default.nix b/pkgs/development/rocm-modules/10/migraphx/default.nix
new file mode 100644
index 000000000000..dfa8bd5ea457
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/migraphx/default.nix
@@ -0,0 +1,208 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  pkg-config,
+  cmake,
+  rocm-cmake,
+  clr,
+  openmp,
+  rocblas,
+  hipblas-common,
+  hipblas,
+  hipblaslt,
+  rocmlir,
+  miopen,
+  protobuf,
+  abseil-cpp,
+  half,
+  nlohmann_json,
+  boost,
+  msgpack-cxx,
+  sqlite,
+  # TODO(@LunNova): Swap to `onednn` once v3 is supported
+  # Upstream issue: https://github.com/ROCm/AMDMIGraphX/issues/4351
+  onednn_2,
+  blaze,
+  texliveSmall,
+  doxygen,
+  sphinx,
+  docutils,
+  ghostscript,
+  python3Packages,
+  writableTmpDirAsHomeHook,
+  buildDocs ? false,
+  buildTests ? false,
+  gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
+}:
+
+let
+  # this standard version needs to match the version that migraphx pins, or
+  # compilation fails if the pinned version is not the same as the compiler's
+  # default.
+  # https://github.com/ROCm/AMDMIGraphX/blob/07ef4ba4f9ef95d241b7be165e60ad148f3344ee/CMakeLists.txt#L143-L148
+  abseil-cpp' = abseil-cpp.override { cxxStandard = "17"; };
+
+  latex = lib.optionalAttrs buildDocs (
+    texliveSmall.withPackages (
+      ps: with ps; [
+        latexmk
+        tex-gyre
+        fncychap
+        wrapfig
+        capt-of
+        framed
+        needspace
+        tabulary
+        varwidth
+        titlesec
+        epstopdf
+      ]
+    )
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "migraphx";
+  version = "7.2.4";
+
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals buildDocs [
+    "doc"
+  ]
+  ++ lib.optionals buildTests [
+    "test"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "AMDMIGraphX";
+    tag = "rocm-${finalAttrs.version}";
+    hash = "sha256-oDVJn2vwSoLxrA5ynRduZ3uRR8XhBa0pAf3Vyx7o3HE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    rocm-cmake
+    clr
+    python3Packages.python
+  ]
+  ++ lib.optionals buildDocs [
+    latex
+    doxygen
+    sphinx
+    docutils
+    ghostscript
+    python3Packages.sphinx-rtd-theme
+    python3Packages.breathe
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    openmp
+    rocblas
+    hipblas-common
+    hipblas
+    hipblaslt
+    rocmlir
+    miopen
+    protobuf
+    half
+    nlohmann_json
+    boost
+    msgpack-cxx
+    sqlite
+    onednn_2
+    blaze
+    python3Packages.pybind11
+    python3Packages.onnx
+  ];
+
+  env.LDFLAGS = "-Wl,--allow-shlib-undefined";
+
+  cmakeFlags = [
+    "-DMIGRAPHX_ENABLE_GPU=ON"
+    "-DMIGRAPHX_ENABLE_CPU=ON"
+    "-DMIGRAPHX_ENABLE_FPGA=ON"
+    "-DMIGRAPHX_ENABLE_MLIR=ON"
+    "-DCMAKE_C_COMPILER=amdclang"
+    "-DCMAKE_CXX_COMPILER=amdclang++"
+    "-DCMAKE_VERBOSE_MAKEFILE=ON"
+    "-DEMBED_USE=CArrays" # Fixes error with lld
+    "-DDMIGRAPHX_ENABLE_PYTHON=ON"
+    "-DROCM_PATH=${clr}"
+    "-DHIP_ROOT_DIR=${clr}"
+    # migraphx relies on an incompatible fork of composable_kernel
+    # migraphxs relies on miopen which relies on current composable_kernel
+    # impossible to build with this ON; we can't link both of them even if we package both
+    "-DMIGRAPHX_USE_COMPOSABLEKERNEL=OFF"
+    # Manually define CMAKE_INSTALL_<DIR>
+    # See: https://github.com/NixOS/nixpkgs/pull/197838
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
+  ];
+
+  postPatch = ''
+    export CXXFLAGS+=" -w -isystem${rocmlir}/include/rocmlir -I${half}/include -I${lib.getInclude abseil-cpp'}/include -I${hipblas-common}/include -I${lib.getInclude protobuf}/include"
+    patchShebangs tools
+
+    # `error: '__clang_hip_runtime_wrapper.h' file not found [clang-diagnostic-error]`
+    substituteInPlace CMakeLists.txt \
+      --replace "set(MIGRAPHX_TIDY_ERRORS ALL)" ""
+
+    # Fix Unicode minus sign (U+2212) in comment that breaks EMBED_USE=CArrays
+    # The embed mechanism generates char[] arrays that can't store unicode −
+    # which has values >127
+    substituteInPlace src/targets/gpu/kernels/include/migraphx/kernels/bit.hpp \
+      --replace-fail "// popcount(~(x | −x))" "// popcount(~(x | -x))"
+  ''
+  + lib.optionalString (!buildDocs) ''
+    substituteInPlace CMakeLists.txt \
+      --replace "add_subdirectory(doc)" ""
+  ''
+  + lib.optionalString (!buildTests) ''
+    substituteInPlace CMakeLists.txt \
+      --replace "add_subdirectory(test)" ""
+  '';
+
+  # Unfortunately, it seems like we have to call make on this manually
+  preInstall = lib.optionalString buildDocs ''
+    make -j$NIX_BUILD_CORES doc
+    cd ../doc/pdf
+    make -j$NIX_BUILD_CORES
+    cd -
+  '';
+
+  postInstall =
+    lib.optionalString buildDocs ''
+      mv ../doc/html $out/share/doc/migraphx
+      mv ../doc/pdf/MIGraphX.pdf $out/share/doc/migraphx
+    ''
+    + lib.optionalString buildTests ''
+      mkdir -p $test/bin
+      mv bin/test_* $test/bin
+      patchelf $test/bin/test_* --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE"
+    '';
+
+  passthru.impureTests = {
+    # NIXPKGS_ALLOW_UNFREE=1 bash $(nix-build -A rocmPackages.migraphx.impureTests.migraphx-driver)
+    migraphx-driver = callPackage ./test-migraphx-driver.nix {
+      migraphx = finalAttrs.finalPackage;
+    };
+  };
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "AMD's graph optimization engine";
+    homepage = "https://github.com/ROCm/AMDMIGraphX";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/migraphx/test-migraphx-driver.nix b/pkgs/development/rocm-modules/10/migraphx/test-migraphx-driver.nix
new file mode 100644
index 000000000000..c34c5a8a71d4
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/migraphx/test-migraphx-driver.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchurl,
+  makeImpureTest,
+  writableTmpDirAsHomeHook,
+  migraphx,
+  clr,
+  rocm-smi,
+}:
+
+# Verify that a ≈50MiB resnet onnx can run with migraphx
+let
+  resnet18 = fetchurl {
+    url = "https://huggingface.co/onnxmodelzoo/resnet18_Opset18_timm/resolve/main/resnet18_Opset18_timm.onnx";
+    hash = "sha256-u2Io20n72qoA9atRsFIWb0zHF1WdJYgHQdMWfJhJGHA=";
+    meta.license = lib.licenses.unfree;
+  };
+in
+makeImpureTest {
+  name = "migraphx-driver";
+  testedPackage = "rocmPackages.migraphx";
+
+  sandboxPaths = [
+    "/sys"
+    "/dev/dri"
+    "/dev/kfd"
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+    migraphx
+    clr
+    rocm-smi
+  ];
+
+  # FIXME(@LunNova): tol values are set too high - was seeing high divergence on iGPU
+  # want this test to be useful for verifying workloads run at all
+  # and will investigate what's broken for accuracy
+  testScript = ''
+    rocm-smi
+    migraphx-driver verify -O --rms-tol 0.03 --atol 1.0 --rtol 0.01 ${resnet18}
+  '';
+
+  meta = {
+    teams = [ lib.teams.rocm ];
+  };
+}
diff --git a/pkgs/development/rocm-modules/10/rpp/default.nix b/pkgs/development/rocm-modules/10/rpp/default.nix
new file mode 100644
index 000000000000..f43c630e470e
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rpp/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rocmUpdateScript,
+  cmake,
+  rocm-cmake,
+  rocm-docs-core,
+  half,
+  clr,
+  openmp,
+  boost,
+  python3Packages,
+  buildDocs ? false, # Needs internet
+  useCPU ? false,
+  gpuTargets ? clr.localGpuTargets or [ ],
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rpp-${if useCPU then "cpu" else "hip"}";
+
+  version = "7.2.4";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rpp";
+    tag = "rocm-${finalAttrs.version}";
+    hash = "sha256-6e4JHKFC2dvtSGo9xbQKzIdUwlHB09pr5C/5xHwP3l4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    rocm-cmake
+    clr
+  ]
+  ++ lib.optionals buildDocs [
+    rocm-docs-core
+    python3Packages.python
+  ];
+
+  buildInputs = [
+    half
+    openmp
+    boost
+  ];
+
+  cmakeFlags = [
+    "-DROCM_PATH=${clr}"
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DBACKEND=${if useCPU then "CPU" else "HIP"}"
+  ]
+  ++ lib.optionals (gpuTargets != [ ]) [
+    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
+  ];
+
+  postPatch = lib.optionalString (!useCPU) ''
+    # Bad path
+    substituteInPlace CMakeLists.txt \
+      --replace "COMPILER_FOR_HIP \''${ROCM_PATH}/llvm/bin/clang++" "COMPILER_FOR_HIP ${clr}/bin/hipcc"
+  '';
+
+  postBuild = lib.optionalString buildDocs ''
+    python3 -m sphinx -T -E -b html -d _build/doctrees -D language=en ../docs _build/html
+  '';
+
+  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+
+  meta = {
+    description = "Comprehensive high-performance computer vision library for AMD processors";
+    homepage = "https://github.com/ROCm/rpp";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+  };
+})
