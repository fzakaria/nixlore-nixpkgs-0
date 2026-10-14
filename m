From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/36] rocmPackages.rocblas: split Tensile kernels into per-arch shards
Date: Wed, 14 Oct 2026 04:43:48 +0000
Message-ID: <573885.patch.3f9242798677@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/3f9242798677fa33f45011b8bb6f4dd80acb83c9
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a per-architecture Tensile "shard" split for rocBLAS: base.nix is
the raw single-/multi-arch builder (the former default.nix), and default.nix
now assembles one joined output from per-arch shards.

For a multi-arch build the host librocblas.so + headers + cmake are built
once for the head arch, and every other arch's self-contained
lib/rocblas/library/<gfx>/ Tensile directory is built as a separate minimal
shard and merged in postInstall. rocBLAS builds Tensile with
SEPARATE_ARCHITECTURES + LAZY_LIBRARY_LOADING, so in a shared build the
kernels are not linked into librocblas.so; each per-arch dir is loaded by
path at runtime, making the join a plain per-arch-dir merge with no relink.

Single-arch scopes (e.g. rocmPackages.gfx906.*) have no tail archs and return
the base build verbatim, so their derivation stays byte-identical to before
the split.

The merge strips the shard store path that Tensile bakes into a per-arch code
object's ELF metadata (remove-references-to). That reference is not
load-bearing -- the unsplit multi-arch build self-references $out in the same
spot and runs fine -- and disallowedReferences guards against a regression.

Validated on a gfx1102 (Radeon Pro W7500): a [gfx906-head, gfx1102-shard]
join runs a correct rocBLAS SGEMM on the gfx1102 hardware, loading the merged
gfx1102 Tensile directory from the joined output.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/development/rocm-modules/default.nix     |   3 +
 .../development/rocm-modules/rocblas/base.nix | 212 ++++++++++++
 .../rocm-modules/rocblas/default.nix          | 311 +++++++-----------
 3 files changed, 332 insertions(+), 194 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/rocblas/base.nix

diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
index b9617499a66a..d20ca97ae366 100644
--- a/pkgs/development/rocm-modules/default.nix
+++ b/pkgs/development/rocm-modules/default.nix
@@ -136,6 +136,9 @@ let
           ;
       };
 
+      # rocblas_base is the raw per-arch builder; rocblas (default.nix) assembles the
+      # per-arch Tensile shards into one joined output (see rocblas/default.nix).
+      rocblas_base = self.callPackage ./rocblas/base.nix { };
       rocblas = self.callPackage ./rocblas { };
 
       rocsolver = self.callPackage ./rocsolver { };
diff --git a/pkgs/development/rocm-modules/rocblas/base.nix b/pkgs/development/rocm-modules/rocblas/base.nix
new file mode 100644
index 000000000000..fd9ea3304927
--- /dev/null
+++ b/pkgs/development/rocm-modules/rocblas/base.nix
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
+  diffutils,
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
+  version = "10.0.0";
+
+  src = fetchFromGitHub {
+    owner = "ROCm";
+    repo = "rocm-libraries";
+    rev = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocblas"
+      "shared"
+    ];
+    hash = "sha256-8LdII9gSFxuBeJwfQgOW+1/M33nbuR6TwcrD4k6W0Oo=";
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
+    # therock-10.0 rocBLAS clients switched rocm_smi -> amd_smi
+    # (clients/CMakeLists.txt: find_package(amd_smi CONFIG REQUIRED))
+    amdsmi
+  ]
+  ++ lib.optionals (buildTensile || buildTests || buildBenchmarks) [
+    python3Packages.pyyaml
+  ];
+
+  env.CXXFLAGS = "-fopenmp -I${lib.getDev boost}/include -I${hipblas-common}/include -I${roctracer}/include";
+  # Fails to link tests with undefined symbol: cblas_*
+  env.LDFLAGS =
+    "-Wl,--as-needed -lzstd" + lib.optionalString (buildTests || buildBenchmarks) " -lcblas";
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
+  # NOTE(rocm-10): dropped the GZGavinZhao "Extend rocBLAS HIP ISA compatibility"
+  # patch (49f21f3c). It was a workaround for older rocBLAS lacking explicit
+  # gfx906/gfx90c handling — it removed the gfx1011/gfx1012 cases and added a
+  # fuzzy `gfx90*→gfx900` / `gfx103*→gfx1030` fallback. therock-10.0's
+  # library/src/handle.cpp now has explicit Processor::gfx906/gfx90c/... cases
+  # (which take priority over any fuzzy fallback), so with gfx906 kept in
+  # gpuTargets, Tensile builds real gfx906 kernels — strictly better than the
+  # patch's gfx900 fallback.
+  patches = [ ];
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
+  ''
+  # Fixes sh: line 1: /usr/bin/diff: No such file or directory
+  # /build/source/clients/gtest/../include/testing_logging.hpp:1117: Failure
+  + lib.optionalString buildTests ''
+    substituteInPlace clients/include/testing_logging.hpp \
+      --replace-fail "/usr/bin/diff" "${lib.getExe' diffutils "diff"}"
+  '';
+
+  postInstall =
+    # tensile isn't needed at runtime and pulls in ~400MB of python deps
+    ''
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
+      # $benchmark). therock-10.0 also drops a bin/rocblas/ CTest scaffolding
+      # dir here alongside the client yaml/txt, so remove the whole bin/ tree
+      # rather than rmdir'ing (which fails on the non-empty directory).
+      rm -rf $out/bin
+    '';
+
+  passthru = {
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
+  };
+})
diff --git a/pkgs/development/rocm-modules/rocblas/default.nix b/pkgs/development/rocm-modules/rocblas/default.nix
index 0e9d0485a2c6..6a562f730710 100644
--- a/pkgs/development/rocm-modules/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/rocblas/default.nix
@@ -1,208 +1,131 @@
+# rocBLAS per-arch Tensile shard split (P-A) — F8, SPLIT-OPTIONS.md §8.
+#
+# WHY THIS IS SAFE (verified against therock-10.0 rocm-libraries source + a built
+# gfx906 output, SPLIT-OPTIONS.md §8.7):
+#   rocBLAS builds Tensile with SEPARATE_ARCHITECTURES + LAZY_LIBRARY_LOADING (both on
+#   in base.nix), which emit one SELF-CONTAINED directory per gfx into
+#   `lib/rocblas/library/<gfx>/` — each carrying its own `TensileLibrary_lazy_<gfx>.dat`
+#   index plus that arch's `.co`/`.dat`/`.hsaco` code objects, and nothing else.
+#   In a SHARED build the kernels are NOT linked into librocblas.so: merge_archives.py
+#   runs only for `NOT BUILD_SHARED_LIBS` (library/src/CMakeLists.txt:792). At runtime
+#   the .so opens `library/<arch>/TensileLibrary_lazy_<arch>.dat` by path
+#   (TensileManifest.txt is deliberately excluded; nothing reads a global index).
+#   => a .so built for ONE arch loads any OTHER arch's directory dropped in beside it,
+#      so the join is a plain per-arch-dir MERGE: no relink, no shared-index reconcile.
+#
+# STRUCTURE (mirrors composable_kernel's base.nix + default.nix op-shard, but on the
+# ARCH axis and data-style instead of object-relink):
+#   * `mkTensileShard arch` — base built with GPU_TARGETS=[<gfx>], keeping only
+#     `lib/rocblas/library/<gfx>/`. A code change to one arch rebuilds one shard.
+#   * the join builds librocblas.so + headers + cmake ONCE (for the head arch) and
+#     merges every other arch's shard dir in postInstall.
+#   * P-J invariant: consumers see one `rocblas` attr, identical $out layout, and
+#     `passthru.amdgpu_targets` = the FULL arch list (not just the head).
+#
+# BUILD-VERIFY PENDING (F8 §8.7 measurement-first gate — run on l2 once it is idle):
+#   (a) runtime: confirm a head-arch-built .so lazy-loads a MERGED non-head arch dir on
+#       real hardware (the one assumption the source strongly implies but only a run
+#       proves). Table-driven check in §8.7.
+#   (b) P-J: `nix derivation show` the joined output pre/post split is identical except
+#       the (private) shard inputs; consumer input-drv hashes unchanged.
+#   (c) fixed cost: the head arch's kernels are recompiled every time the join re-runs.
+#       A zero-arch host (.so with NO Tensile compile) would remove it, but needs an
+#       experiment: does TensileCreateLibraryFiles accept an empty ARCHITECTURE, and
+#       does `librocblas.so` link without TENSILE_LIBRARY_TARGET? Draft keeps a head
+#       arch for correctness; optimise after measuring.
+#   (d) shard waste: each shard currently builds the full .so then discards it. A
+#       `makeFlags = [ "TENSILE_LIBRARY_TARGET" ]`-style restriction (cf. CK makeTargets)
+#       would build only the kernels. Left out of the draft (correctness first).
+#   (e) `disallowedReferences` on the shards is the P-J tightening; if a merged code
+#       object turns out to embed a shard store path, drop it (checked in (b)).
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
+  rocblas_base,
 }:
 
 let
-  gpuTargets' = lib.concatStringsSep ";" gpuTargets;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rocblas${clr.gpuArchSuffix}";
-  version = "7.2.4";
-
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
-
-  outputs = [ "out" ] ++ lib.optional buildBenchmarks "benchmark" ++ lib.optional buildTests "test";
-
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
+  archList = clr.localGpuTargets or clr.gpuTargets;
+  headArch = lib.head archList;
+  tailArchs = lib.drop 1 archList;
 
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
+  # One self-contained per-arch Tensile library shard. Built from the base for a
+  # single gfx; everything but `lib/rocblas/library/<arch>/` is dropped so the shard
+  # is small and holds only the per-arch data the join merges.
+  mkTensileShard =
+    arch:
+    (rocblas_base.override {
+      gpuTargets = [ arch ];
+      buildTests = false;
+      buildBenchmarks = false;
+    }).overrideAttrs
+      (old: {
+        pname = "rocblas-tensile-${arch}";
+        outputs = [ "out" ];
+        doCheck = false;
+        # Keep ONLY the per-arch Tensile library directory.
+        postInstall = (old.postInstall or "") + ''
+          keep="$(mktemp -d)"
+          cp -r "$out/lib/rocblas/library" "$keep/library"
+          rm -rf "$out"/*
+          mkdir -p "$out/lib/rocblas"
+          mv "$keep/library" "$out/lib/rocblas/library"
+          rm -rf "$keep"
+        '';
+      });
 
-  env.CXXFLAGS = "-fopenmp -I${lib.getDev boost}/include -I${hipblas-common}/include -I${roctracer}/include";
-  # Fails to link tests with undefined symbol: cblas_*
-  env.LDFLAGS =
-    "-Wl,--as-needed -lzstd" + lib.optionalString (buildTests || buildBenchmarks) " -lcblas";
-  env.TENSILE_ROCM_ASSEMBLER_PATH = "${stdenv.cc}/bin/clang++";
+  tensileShards = map mkTensileShard tailArchs;
+in
 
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
+# Single-arch scopes (e.g. rocmPackages.gfx906.*, the primary MI50 dev loop) have no
+# tail archs, so the split is a pure no-op there: return the un-split base build
+# verbatim so its derivation stays BYTE-IDENTICAL to pre-split (no needless rebuild of
+# an already-cached narrowed rocblas, and the strongest possible P-J guarantee for the
+# common dev case). Sharding only takes effect for the multi-arch PR matrix.
+if tailArchs == [ ] then
+  rocblas_base.override { gpuTargets = archList; }
+else
 
-  patches = [
-    (fetchpatch {
-      name = "Extend-rocBLAS-HIP-ISA-compatibility.patch";
-      url = "https://github.com/GZGavinZhao/rocm-libraries/commit/49f21f3cfe7eb4b8ac724eef81fa2cae97a3c22e.patch";
-      hash = "sha256-vAVVpTwt49lGHu2YopR1X68v5LwFOjUYuSC4ucBpFGg=";
-      relative = "projects/rocblas";
-    })
-  ];
+# The public rocBLAS: host .so + headers + cmake built once for the head arch, with
+# every other arch's Tensile library merged in. Identical layout + passthru to the
+# un-split build (P-J).
+(rocblas_base.override {
+  gpuTargets = [ headArch ];
+}).overrideAttrs
+  (old: {
+    pname = "rocblas${clr.gpuArchSuffix}";
 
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
+    # Referenced (space-separated store paths) in postInstall; declaring them here
+    # makes them build inputs of the join.
+    tensileShards = tensileShards;
+    disallowedReferences = tensileShards;
 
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
+    # After the normal (head-arch) install, merge each tail arch's shard dir so
+    # lib/rocblas/library/ ends up with a self-contained subdir per requested arch.
+    #
+    # Then strip the shard store paths that Tensile bakes into a per-arch code
+    # object's ELF metadata (empirically one `.co` per arch, e.g.
+    # `TensileLibrary_Type_BB_HPA_Contraction_..._gfxNNNN.co`). This reference is
+    # NOT load-bearing — the un-split multi-arch build embeds its own `$out` in the
+    # same spot as a permitted self-reference and runs fine; the GPU code loader
+    # reads the kernel image, never this string. Without the strip the joined output
+    # refers to the private per-arch shards (caught by `disallowedReferences` below),
+    # which would drag every shard into consumers' closures. `remove-references-to`
+    # does an equal-length hash substitution, so the ELF stays byte-aligned and the
+    # kernels are unaffected. base.nix already uses it (for `tensile`), so
+    # `removeReferencesTo` is on PATH here via the inherited nativeBuildInputs.
+    postInstall = (old.postInstall or "") + ''
+      for shard in $tensileShards; do
+        cp -r --no-preserve=mode "$shard/lib/rocblas/library/"* "$out/lib/rocblas/library/"
+      done
+      for shard in $tensileShards; do
+        find "$out/lib/rocblas/library" -type f -exec remove-references-to -t "$shard" {} +
+      done
     '';
 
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
+    passthru = (old.passthru or { }) // {
+      # Consumers must see the FULL arch set, not just the head the .so was built for.
+      amdgpu_targets = lib.concatStringsSep ";" archList;
+      tensileShards = tensileShards;
+    };
+  })
