From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/59] rocmPackages_10.rocblas: init at 10.1
Date: Tue, 27 Oct 2026 04:26:37 +0000
Message-ID: <579523.patch.e90983c1e713@nixpkgs.nixlore.dev>
In-Reply-To: <579523@nixpkgs.nixlore.dev>
References: <579523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579523/commits/e90983c1e713670de65fd208c06895b1cee9b56d
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocblas copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.rocblas: split Tensile kernels into per-arch shards":

Introduce a per-architecture Tensile "shard" split for rocBLAS: base.nix
is the raw single-/multi-arch builder (the former default.nix), and
default.nix now assembles one joined output from per-arch shards.

For a multi-arch build the host librocblas.so + headers + cmake are
built once for the head arch, and every other arch's self-contained
lib/rocblas/library/<gfx>/ Tensile directory is built as a separate
minimal shard and merged in postInstall. rocBLAS builds Tensile with
SEPARATE_ARCHITECTURES + LAZY_LIBRARY_LOADING, so in a shared build the
kernels are not linked into librocblas.so; each per-arch dir is loaded
by path at runtime, making the join a plain per-arch-dir merge with no
relink.

Single-arch scopes (e.g. rocmPackages.gfx906.*) have no tail archs and
return the base build verbatim, so their derivation stays byte-identical
to before the split.

The merge strips the shard store path that Tensile bakes into a per-arch
code object's ELF metadata (remove-references-to). That reference is not
load-bearing -- the unsplit multi-arch build self-references $out in the
same spot and runs fine -- and disallowedReferences guards against a
regression.

Validated on a gfx1102 (Radeon Pro W7500): a [gfx906-head,
gfx1102-shard] join runs a correct rocBLAS SGEMM on the gfx1102
hardware, loading the merged gfx1102 Tensile directory from the joined
output.

From "rocmPackages.rocblas: 7.2.4 -> 10.1.0":

- Clients switched rocm_smi -> amd_smi (find_package(amd_smi CONFIG
  REQUIRED)); add amdsmi for the test/benchmark builds.
- Drop the GZGavinZhao "Extend rocBLAS HIP ISA compatibility" patch:
  library/src/handle.cpp now has explicit Processor::gfx906/gfx90c
  cases, so with gfx906 in gpuTargets Tensile builds real gfx906
  kernels.
- Give cblas an explicit -L. rocBLAS compiles with the unwrapped
  rocm-toolchain clang, so buildInput lib dirs are not injected into the
  clang-linker-wrapper host-link path. With LLVM 24 the rocm-cmake
  rocm_check_target_ids probe (run before find_package(BLAS)) does a
  full --hip-link, and CMake seeds CMAKE_EXE_LINKER_FLAGS from $LDFLAGS,
  so a bare `-lcblas` makes that probe fail, emptying the
  supported-target list and aborting with "Unsupported target". Add
  amd-blis's libdir.
- Drop the testing_logging.hpp /usr/bin/diff substitution; the source no
  longer shells out to it.
- ROCm 10 installs a bin/rocblas/ CTest scaffolding dir alongside the
  client yaml/txt, so remove the whole bin/ tree from the library
  output.

Revised during the split review:

Forward package overrides to base.nix and read the effective settings
from its passthru. Shard only builds whose Tensile libraries are
separate-architecture and lazily loaded; use the base build otherwise.
Omit -lzstd and the Tensile reference removal when Tensile is disabled.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |   6 +
 .../rocm-modules/10/rocblas/base.nix          | 212 ++++++++++++++
 .../rocm-modules/10/rocblas/default.nix       | 277 ++++++------------
 3 files changed, 300 insertions(+), 195 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rocblas/base.nix

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 4ed29774a59a..3154983f16e3 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -130,6 +130,12 @@ let
           ;
       };
 
+      # rocblas_base is the raw per-arch builder (marked broken, like
+      # composable_kernel_base); rocblas (default.nix) assembles the per-arch
+      # Tensile shards into one joined output (see rocblas/default.nix).
+      rocblas_base = self.callPackage ./rocblas/base.nix { };
+      rocblas = self.callPackage ./rocblas { };
+
       hipblas-common = self.callPackage ./hipblas-common { };
 
       hipblaslt = self.callPackage ./hipblaslt { };
diff --git a/pkgs/development/rocm-modules/10/rocblas/base.nix b/pkgs/development/rocm-modules/10/rocblas/base.nix
new file mode 100644
index 000000000000..478616b76bab
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocblas/base.nix
@@ -0,0 +1,212 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  rocmUpdateScript,
+  cmake,
+  rocm-cmake,
+  clr,
+  python3,
+  tensile,
+  boost,
+  msgpack-cxx,
+  libxml2,
+  gtest,
+  gfortran,
+  openmp,
+  gitMinimal,
+  amd-blis,
+  zstd,
+  roctracer,
+  hipblas-common,
+  hipblaslt,
+  python3Packages,
+  amdsmi,
+  pkg-config,
+  removeReferencesTo,
+  buildTensile ? true,
+  buildTests ? true,
+  buildBenchmarks ? true,
+  tensileSepArch ? true,
+  tensileLazyLib ? true,
+  withHipBlasLt ? true,
+  gpuTargets ? (clr.localGpuTargets or clr.gpuTargets),
+}:
+
+let
+  gpuTargets' = lib.concatStringsSep ";" gpuTargets;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rocblas${clr.gpuArchSuffix}";
+  version = "10.1";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-libraries";
+    rev = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocblas"
+      "shared"
+    ];
+    hash = "sha256-G6vo78dbgP02zQJKsAuFPoncy2rsGkenZWrfvj4mD8M=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocblas";
+
+  outputs = [ "out" ] ++ lib.optional buildBenchmarks "benchmark" ++ lib.optional buildTests "test";
+
+  nativeBuildInputs = [
+    cmake
+    # no ninja, it buffers console output and nix times out long periods of no output
+    rocm-cmake
+    clr
+    gitMinimal
+    pkg-config
+    removeReferencesTo
+  ]
+  ++ lib.optionals buildTensile [
+    tensile
+  ];
+
+  buildInputs = [
+    python3
+    hipblas-common
+    roctracer
+    openmp
+    amd-blis
+  ]
+  ++ lib.optionals withHipBlasLt [
+    hipblaslt
+  ]
+  ++ lib.optionals buildTensile [
+    zstd
+    msgpack-cxx
+    libxml2
+    python3Packages.msgpack
+    python3Packages.zstandard
+  ]
+  ++ lib.optionals (buildTests || buildBenchmarks) [
+    gtest
+    gfortran
+    # clients/CMakeLists.txt: find_package(amd_smi CONFIG REQUIRED)
+    amdsmi
+  ]
+  ++ lib.optionals (buildTensile || buildTests || buildBenchmarks) [
+    python3Packages.pyyaml
+  ];
+
+  env.CXXFLAGS = "-fopenmp -I${lib.getDev boost}/include -I${hipblas-common}/include -I${roctracer}/include";
+  # Fails to link tests with undefined symbol: cblas_* (cblas comes from amd-blis).
+  # cblas needs an explicit -L: rocBLAS compiles with the unwrapped rocm-toolchain
+  # clang, so buildInput lib dirs are not injected into the clang-linker-wrapper
+  # host-link path the way the nixpkgs cc-wrapper would. With LLVM 24 the rocm-cmake
+  # `rocm_check_target_ids` probe (run before find_package(BLAS)) does a full
+  # `--hip-link`, and CMake seeds CMAKE_EXE_LINKER_FLAGS from $LDFLAGS, so a bare
+  # `-lcblas` makes that probe's link fail ("unable to find library -lcblas"), which
+  # empties the supported-target list and aborts with "Unsupported target <arch>".
+  # Only builds with tests/benchmarks hit this; the Tensile shards build with them off.
+  env.LDFLAGS =
+    "-Wl,--as-needed"
+    + lib.optionalString buildTensile " -lzstd"
+    + lib.optionalString (buildTests || buildBenchmarks) " -L${amd-blis}/lib -lcblas";
+  env.TENSILE_ROCM_ASSEMBLER_PATH = "${stdenv.cc}/bin/clang++";
+
+  cmakeFlags = [
+    (lib.cmakeFeature "Boost_INCLUDE_DIR" "${lib.getDev boost}/include") # msgpack FindBoost fails to find boost
+    (lib.cmakeFeature "CMAKE_EXECUTE_PROCESS_COMMAND_ECHO" "STDERR")
+    (lib.cmakeFeature "CMAKE_Fortran_COMPILER" "${lib.getBin gfortran}/bin/gfortran")
+    (lib.cmakeFeature "CMAKE_Fortran_COMPILER_AR" "${lib.getBin gfortran}/bin/ar")
+    (lib.cmakeFeature "CMAKE_Fortran_COMPILER_RANLIB" "${lib.getBin gfortran}/bin/ranlib")
+    (lib.cmakeFeature "python" "python3")
+    (lib.cmakeFeature "SUPPORTED_TARGETS" gpuTargets')
+    (lib.cmakeFeature "AMDGPU_TARGETS" gpuTargets')
+    (lib.cmakeFeature "GPU_TARGETS" gpuTargets')
+    (lib.cmakeBool "BUILD_WITH_TENSILE" buildTensile)
+    (lib.cmakeBool "ROCM_SYMLINK_LIBS" false)
+    (lib.cmakeFeature "ROCBLAS_TENSILE_LIBRARY_DIR" "lib/rocblas")
+    (lib.cmakeBool "BUILD_WITH_HIPBLASLT" withHipBlasLt)
+    (lib.cmakeBool "BUILD_CLIENTS_TESTS" buildTests)
+    (lib.cmakeBool "BUILD_CLIENTS_BENCHMARKS" buildBenchmarks)
+    (lib.cmakeBool "BUILD_CLIENTS_SAMPLES" buildBenchmarks)
+    (lib.cmakeBool "BUILD_OFFLOAD_COMPRESS" true)
+    # # Temporarily set variables to work around upstream CMakeLists issue
+    # # Can be removed once https://github.com/ROCm/rocm-cmake/issues/121 is fixed
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ]
+  ++ lib.optionals buildTensile [
+    "-DCPACK_SET_DESTDIR=OFF"
+    "-DLINK_BLIS=ON"
+    "-DBLAS_LIBRARY=${amd-blis}/lib/libblis-mt.so"
+    "-DBLIS_INCLUDE_DIR=${amd-blis}/include/blis/"
+    "-DBLA_PREFER_PKGCONFIG=ON"
+    "-DTensile_CODE_OBJECT_VERSION=default"
+    "-DTensile_LOGIC=asm_full"
+    "-DTensile_LIBRARY_FORMAT=msgpack"
+    (lib.cmakeBool "BUILD_WITH_PIP" false)
+    (lib.cmakeBool "Tensile_SEPARATE_ARCHITECTURES" tensileSepArch)
+    (lib.cmakeBool "Tensile_LAZY_LIBRARY_LOADING" tensileLazyLib)
+  ];
+
+  # Pass $NIX_BUILD_CORES to Tensile
+  postPatch = ''
+    substituteInPlace cmake/build-options.cmake \
+      --replace-fail 'Tensile_CPU_THREADS ""' 'Tensile_CPU_THREADS "$ENV{NIX_BUILD_CORES}"'
+  ''
+  # Workaround: libblis detection uses broken absolute paths
+  # TODO: upstream a proper fix
+  + ''
+    substituteInPlace clients/CMakeLists.txt \
+      --replace-fail "if ( NOT WIN32 )" "if(OFF)" \
+      --replace-fail "else() # WIN32" "elseif(OFF)"
+  '';
+
+  postInstall =
+    # Tensile is only needed while generating kernels.
+    lib.optionalString buildTensile ''
+      remove-references-to -t ${tensile} \
+        "$out/lib/librocblas.so."*
+    ''
+    + lib.optionalString buildBenchmarks ''
+      moveToOutput "bin/*-tune" "$benchmark"
+      moveToOutput "bin/*-bench" "$benchmark"
+      moveToOutput "bin/*example*" "$benchmark"
+      cp "$out/bin/"*.{yaml,txt} "$benchmark/bin"
+    ''
+    + lib.optionalString buildTests ''
+      moveToOutput "bin/*test*" "$test"
+      cp "$out/bin/"*.{yaml,txt} "$test/bin"
+    ''
+    + ''
+      # The rocBLAS library output keeps no bin/ (clients live in $test /
+      # $benchmark). ROCm 10 also installs a bin/rocblas/ CTest scaffolding dir
+      # alongside the client yaml/txt, so remove the whole bin/ tree rather than
+      # rmdir'ing (which fails on the non-empty directory).
+      rm -rf $out/bin
+    '';
+
+  passthru = {
+    # Read by ./default.nix to decide whether the build can be sharded.
+    inherit
+      buildTensile
+      tensileSepArch
+      tensileLazyLib
+      gpuTargets
+      ;
+    amdgpu_targets = gpuTargets';
+    updateScript = rocmUpdateScript { inherit finalAttrs; };
+  };
+
+  enableParallelBuilding = true;
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  meta = {
+    description = "BLAS implementation for ROCm platform";
+    homepage = "https://github.com/ROCm/rocm-libraries/tree/develop/projects/rocblas";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
+    platforms = lib.platforms.linux;
+    broken = true; # this base package shouldn't be built directly
+  };
+})
diff --git a/pkgs/development/rocm-modules/10/rocblas/default.nix b/pkgs/development/rocm-modules/10/rocblas/default.nix
index 0e9d0485a2c6..bd731d100bcc 100644
--- a/pkgs/development/rocm-modules/10/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/10/rocblas/default.nix
@@ -1,208 +1,95 @@
+# One Tensile shard per GPU architecture. With separate architectures and lazy
+# loading, librocblas.so opens lib/rocblas/library/<gfx>/ at runtime, so the
+# shards join by directory merge. Other layouts use ./base.nix directly.
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  rocmUpdateScript,
-  cmake,
-  rocm-cmake,
   clr,
-  diffutils,
-  python3,
-  tensile,
-  boost,
-  msgpack-cxx,
-  libxml2,
-  gtest,
-  gfortran,
-  openmp,
-  gitMinimal,
-  amd-blis,
-  zstd,
-  roctracer,
-  hipblas-common,
-  hipblaslt,
-  python3Packages,
-  rocm-smi,
-  pkg-config,
-  removeReferencesTo,
-  buildTensile ? true,
-  buildTests ? true,
-  buildBenchmarks ? true,
-  tensileSepArch ? true,
-  tensileLazyLib ? true,
-  withHipBlasLt ? true,
-  gpuTargets ? (clr.localGpuTargets or clr.gpuTargets),
-}:
+  rocblas_base,
+  ...
+}@args:
 
 let
-  gpuTargets' = lib.concatStringsSep ";" gpuTargets;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rocblas${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  base = rocblas_base.override (
+    builtins.removeAttrs args [
+      "lib"
+      "clr"
+      "rocblas_base"
+    ]
+  );
+  inherit (base.passthru)
+    buildTensile
+    tensileSepArch
+    tensileLazyLib
+    gpuTargets
+    ;
+  archList = gpuTargets;
+  headArch = lib.head archList;
+  tailArchs = lib.drop 1 archList;
+  shardTensile = buildTensile && tensileSepArch && tensileLazyLib && lib.length archList > 1;
 
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
-    sparseCheckout = [
-      "projects/rocblas"
-      "shared"
-    ];
-    hash = "sha256-wrjcr2ASSF+bk5atjvKfIYSbg+vevo/a2W2ca9Nft/4=";
-  };
-  sourceRoot = "${finalAttrs.src.name}/projects/rocblas";
+  # One architecture's lazy Tensile library; everything else is dropped.
+  mkTensileShard =
+    arch:
+    (base.override {
+      gpuTargets = [ arch ];
+      buildTests = false;
+      buildBenchmarks = false;
+    }).overrideAttrs
+      (old: {
+        pname = "rocblas-tensile-${arch}";
+        meta = (unbreak old).meta;
+        outputs = [ "out" ];
+        doCheck = false;
+        postInstall = (old.postInstall or "") + ''
+          keep="$(mktemp -d)"
+          cp -r "$out/lib/rocblas/library" "$keep/library"
+          rm -rf "$out"/*
+          mkdir -p "$out/lib/rocblas"
+          mv "$keep/library" "$out/lib/rocblas/library"
+          rm -rf "$keep"
+        '';
+      });
 
-  outputs = [ "out" ] ++ lib.optional buildBenchmarks "benchmark" ++ lib.optional buildTests "test";
+  tensileShards = map mkTensileShard tailArchs;
 
-  nativeBuildInputs = [
-    cmake
-    # no ninja, it buffers console output and nix times out long periods of no output
-    rocm-cmake
-    clr
-    gitMinimal
-    pkg-config
-    removeReferencesTo
-  ]
-  ++ lib.optionals buildTensile [
-    tensile
-  ];
+  # The base is hidden from Hydra; the configured public builds are usable.
+  unbreak = old: {
+    meta = old.meta // {
+      broken = false;
+    };
+  };
+in
 
-  buildInputs = [
-    python3
-    hipblas-common
-    roctracer
-    openmp
-    amd-blis
-  ]
-  ++ lib.optionals withHipBlasLt [
-    hipblaslt
-  ]
-  ++ lib.optionals buildTensile [
-    zstd
-    msgpack-cxx
-    libxml2
-    python3Packages.msgpack
-    python3Packages.zstandard
-  ]
-  ++ lib.optionals (buildTests || buildBenchmarks) [
-    gtest
-    gfortran
-    rocm-smi
-  ]
-  ++ lib.optionals (buildTensile || buildTests || buildBenchmarks) [
-    python3Packages.pyyaml
-  ];
+# Other Tensile layouts cannot be merged by copying architecture directories.
+if !shardTensile then
+  base.overrideAttrs unbreak
+else
+  (base.override {
+    gpuTargets = [ headArch ];
+  }).overrideAttrs
+    (old: {
+      pname = "rocblas${clr.gpuArchSuffix}";
+      meta = (unbreak old).meta;
 
-  env.CXXFLAGS = "-fopenmp -I${lib.getDev boost}/include -I${hipblas-common}/include -I${roctracer}/include";
-  # Fails to link tests with undefined symbol: cblas_*
-  env.LDFLAGS =
-    "-Wl,--as-needed -lzstd" + lib.optionalString (buildTests || buildBenchmarks) " -lcblas";
-  env.TENSILE_ROCM_ASSEMBLER_PATH = "${stdenv.cc}/bin/clang++";
+      inherit tensileShards;
+      disallowedReferences = tensileShards;
 
-  cmakeFlags = [
-    (lib.cmakeFeature "Boost_INCLUDE_DIR" "${lib.getDev boost}/include") # msgpack FindBoost fails to find boost
-    (lib.cmakeFeature "CMAKE_EXECUTE_PROCESS_COMMAND_ECHO" "STDERR")
-    (lib.cmakeFeature "CMAKE_Fortran_COMPILER" "${lib.getBin gfortran}/bin/gfortran")
-    (lib.cmakeFeature "CMAKE_Fortran_COMPILER_AR" "${lib.getBin gfortran}/bin/ar")
-    (lib.cmakeFeature "CMAKE_Fortran_COMPILER_RANLIB" "${lib.getBin gfortran}/bin/ranlib")
-    (lib.cmakeFeature "python" "python3")
-    (lib.cmakeFeature "SUPPORTED_TARGETS" gpuTargets')
-    (lib.cmakeFeature "AMDGPU_TARGETS" gpuTargets')
-    (lib.cmakeFeature "GPU_TARGETS" gpuTargets')
-    (lib.cmakeBool "BUILD_WITH_TENSILE" buildTensile)
-    (lib.cmakeBool "ROCM_SYMLINK_LIBS" false)
-    (lib.cmakeFeature "ROCBLAS_TENSILE_LIBRARY_DIR" "lib/rocblas")
-    (lib.cmakeBool "BUILD_WITH_HIPBLASLT" withHipBlasLt)
-    (lib.cmakeBool "BUILD_CLIENTS_TESTS" buildTests)
-    (lib.cmakeBool "BUILD_CLIENTS_BENCHMARKS" buildBenchmarks)
-    (lib.cmakeBool "BUILD_CLIENTS_SAMPLES" buildBenchmarks)
-    (lib.cmakeBool "BUILD_OFFLOAD_COMPRESS" true)
-    # # Temporarily set variables to work around upstream CMakeLists issue
-    # # Can be removed once https://github.com/ROCm/rocm-cmake/issues/121 is fixed
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ]
-  ++ lib.optionals buildTensile [
-    "-DCPACK_SET_DESTDIR=OFF"
-    "-DLINK_BLIS=ON"
-    "-DBLAS_LIBRARY=${amd-blis}/lib/libblis-mt.so"
-    "-DBLIS_INCLUDE_DIR=${amd-blis}/include/blis/"
-    "-DBLA_PREFER_PKGCONFIG=ON"
-    "-DTensile_CODE_OBJECT_VERSION=default"
-    "-DTensile_LOGIC=asm_full"
-    "-DTensile_LIBRARY_FORMAT=msgpack"
-    (lib.cmakeBool "BUILD_WITH_PIP" false)
-    (lib.cmakeBool "Tensile_SEPARATE_ARCHITECTURES" tensileSepArch)
-    (lib.cmakeBool "Tensile_LAZY_LIBRARY_LOADING" tensileLazyLib)
-  ];
+      # Merge the shard directories, then strip the shard store path that Tensile
+      # embeds in one code object's ELF metadata per architecture. It is not
+      # load-bearing (the unsplit build embeds its own $out in the same place),
+      # and remove-references-to keeps the ELF layout. disallowedReferences
+      # keeps the private shards out of consumers' closures.
+      postInstall = (old.postInstall or "") + ''
+        for shard in $tensileShards; do
+          cp -r --no-preserve=mode "$shard/lib/rocblas/library/"* "$out/lib/rocblas/library/"
+        done
+        for shard in $tensileShards; do
+          find "$out/lib/rocblas/library" -type f -exec remove-references-to -t "$shard" {} +
+        done
+      '';
 
-  patches = [
-    (fetchpatch {
-      name = "Extend-rocBLAS-HIP-ISA-compatibility.patch";
-      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/49f21f3cfe7eb4b8ac724eef81fa2cae97a3c22e.patch";
-      hash = "sha256-vAVVpTwt49lGHu2YopR1X68v5LwFOjUYuSC4ucBpFGg=";
-      relative = "projects/rocblas";
+      passthru = (old.passthru or { }) // {
+        amdgpu_targets = lib.concatStringsSep ";" archList;
+        inherit tensileShards;
+      };
     })
-  ];
-
-  # Pass $NIX_BUILD_CORES to Tensile
-  postPatch = ''
-    substituteInPlace cmake/build-options.cmake \
-      --replace-fail 'Tensile_CPU_THREADS ""' 'Tensile_CPU_THREADS "$ENV{NIX_BUILD_CORES}"'
-  ''
-  # Workaround: libblis detection uses broken absolute paths
-  # TODO: upstream a proper fix
-  + ''
-    substituteInPlace clients/CMakeLists.txt \
-      --replace-fail "if ( NOT WIN32 )" "if(OFF)" \
-      --replace-fail "else() # WIN32" "elseif(OFF)"
-  ''
-  # Fixes sh: line 1: /usr/bin/diff: No such file or directory
-  # /build/source/clients/gtest/../include/testing_logging.hpp:1117: Failure
-  + lib.optionalString buildTests ''
-    substituteInPlace clients/include/testing_logging.hpp \
-      --replace-fail "/usr/bin/diff" "${lib.getExe' diffutils "diff"}"
-  '';
-
-  postInstall =
-    # tensile isn't needed at runtime and pulls in ~400MB of python deps
-    ''
-      remove-references-to -t ${tensile} \
-        "$out/lib/librocblas.so."*
-    ''
-    + lib.optionalString buildBenchmarks ''
-      moveToOutput "bin/*-tune" "$benchmark"
-      moveToOutput "bin/*-bench" "$benchmark"
-      moveToOutput "bin/*example*" "$benchmark"
-      cp "$out/bin/"*.{yaml,txt} "$benchmark/bin"
-    ''
-    + lib.optionalString buildTests ''
-      moveToOutput "bin/*test*" "$test"
-      cp "$out/bin/"*.{yaml,txt} "$test/bin"
-    ''
-    + ''
-      if [ -d $out/bin ]; then
-        rm $out/bin/*.{yaml,txt} || true
-        rmdir $out/bin
-      fi
-    '';
-
-  passthru = {
-    amdgpu_targets = gpuTargets';
-    updateScript = rocmUpdateScript { inherit finalAttrs; };
-  };
-
-  enableParallelBuilding = true;
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  meta = {
-    description = "BLAS implementation for ROCm platform";
-    homepage = "https://github.com/ROCm/rocm-libraries/tree/develop/projects/rocblas";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.rocm ];
-    platforms = lib.platforms.linux;
-  };
-})
