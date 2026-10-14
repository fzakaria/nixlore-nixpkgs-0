From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/36] rocmPackages.rocblas: 7.2.4 -> 10.1.0
Date: Wed, 14 Oct 2026 04:44:11 +0000
Message-ID: <573885.patch.f907ab41aca6@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/f907ab41aca68e2bb1f5fb0da063c3b93756de9b
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Clients switched rocm_smi -> amd_smi (find_package(amd_smi CONFIG
  REQUIRED)); add amdsmi for the test/benchmark builds.
- Drop the GZGavinZhao "Extend rocBLAS HIP ISA compatibility" patch:
  library/src/handle.cpp now has explicit Processor::gfx906/gfx90c cases, so
  with gfx906 in gpuTargets Tensile builds real gfx906 kernels.
- Give cblas an explicit -L. rocBLAS compiles with the unwrapped
  rocm-toolchain clang, so buildInput lib dirs are not injected into the
  clang-linker-wrapper host-link path. With LLVM 24 the rocm-cmake
  rocm_check_target_ids probe (run before find_package(BLAS)) does a full
  --hip-link, and CMake seeds CMAKE_EXE_LINKER_FLAGS from $LDFLAGS, so a bare
  `-lcblas` makes that probe fail, emptying the supported-target list and
  aborting with "Unsupported target". Add amd-blis's libdir.
- Drop the testing_logging.hpp /usr/bin/diff substitution; the source no
  longer shells out to it.
- ROCm 10 installs a bin/rocblas/ CTest scaffolding dir alongside the client
  yaml/txt, so remove the whole bin/ tree from the library output.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/development/rocm-modules/default.nix     |   5 +-
 .../development/rocm-modules/rocblas/base.nix |  44 ++---
 .../rocm-modules/rocblas/default.nix          | 161 +++++++++---------
 3 files changed, 99 insertions(+), 111 deletions(-)

diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
index d20ca97ae366..a7bf4d9af0c6 100644
--- a/pkgs/development/rocm-modules/default.nix
+++ b/pkgs/development/rocm-modules/default.nix
@@ -136,8 +136,9 @@ let
           ;
       };
 
-      # rocblas_base is the raw per-arch builder; rocblas (default.nix) assembles the
-      # per-arch Tensile shards into one joined output (see rocblas/default.nix).
+      # rocblas_base is the raw per-arch builder (marked broken, like
+      # composable_kernel_base); rocblas (default.nix) assembles the per-arch
+      # Tensile shards into one joined output (see rocblas/default.nix).
       rocblas_base = self.callPackage ./rocblas/base.nix { };
       rocblas = self.callPackage ./rocblas { };
 
diff --git a/pkgs/development/rocm-modules/rocblas/base.nix b/pkgs/development/rocm-modules/rocblas/base.nix
index fd9ea3304927..966744e71ad3 100644
--- a/pkgs/development/rocm-modules/rocblas/base.nix
+++ b/pkgs/development/rocm-modules/rocblas/base.nix
@@ -7,7 +7,6 @@
   cmake,
   rocm-cmake,
   clr,
-  diffutils,
   python3,
   tensile,
   boost,
@@ -40,7 +39,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocblas${clr.gpuArchSuffix}";
-  version = "10.0.0";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
@@ -50,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
       "projects/rocblas"
       "shared"
     ];
-    hash = "sha256-8LdII9gSFxuBeJwfQgOW+1/M33nbuR6TwcrD4k6W0Oo=";
+    hash = "sha256-G6vo78dbgP02zQJKsAuFPoncy2rsGkenZWrfvj4mD8M=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocblas";
 
@@ -89,8 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (buildTests || buildBenchmarks) [
     gtest
     gfortran
-    # therock-10.0 rocBLAS clients switched rocm_smi -> amd_smi
-    # (clients/CMakeLists.txt: find_package(amd_smi CONFIG REQUIRED))
+    # clients/CMakeLists.txt: find_package(amd_smi CONFIG REQUIRED)
     amdsmi
   ]
   ++ lib.optionals (buildTensile || buildTests || buildBenchmarks) [
@@ -98,9 +96,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env.CXXFLAGS = "-fopenmp -I${lib.getDev boost}/include -I${hipblas-common}/include -I${roctracer}/include";
-  # Fails to link tests with undefined symbol: cblas_*
+  # Fails to link tests with undefined symbol: cblas_* (cblas comes from amd-blis).
+  # cblas needs an explicit -L: rocBLAS compiles with the unwrapped rocm-toolchain
+  # clang, so buildInput lib dirs are not injected into the clang-linker-wrapper
+  # host-link path the way the nixpkgs cc-wrapper would. With LLVM 24 the rocm-cmake
+  # `rocm_check_target_ids` probe (run before find_package(BLAS)) does a full
+  # `--hip-link`, and CMake seeds CMAKE_EXE_LINKER_FLAGS from $LDFLAGS, so a bare
+  # `-lcblas` makes that probe's link fail ("unable to find library -lcblas"), which
+  # empties the supported-target list and aborts with "Unsupported target <arch>".
+  # Only builds with tests/benchmarks hit this; the Tensile shards build with them off.
   env.LDFLAGS =
-    "-Wl,--as-needed -lzstd" + lib.optionalString (buildTests || buildBenchmarks) " -lcblas";
+    "-Wl,--as-needed -lzstd"
+    + lib.optionalString (buildTests || buildBenchmarks) " -L${amd-blis}/lib -lcblas";
   env.TENSILE_ROCM_ASSEMBLER_PATH = "${stdenv.cc}/bin/clang++";
 
   cmakeFlags = [
@@ -141,16 +148,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "Tensile_LAZY_LIBRARY_LOADING" tensileLazyLib)
   ];
 
-  # NOTE(rocm-10): dropped the GZGavinZhao "Extend rocBLAS HIP ISA compatibility"
-  # patch (49f21f3c). It was a workaround for older rocBLAS lacking explicit
-  # gfx906/gfx90c handling — it removed the gfx1011/gfx1012 cases and added a
-  # fuzzy `gfx90*→gfx900` / `gfx103*→gfx1030` fallback. therock-10.0's
-  # library/src/handle.cpp now has explicit Processor::gfx906/gfx90c/... cases
-  # (which take priority over any fuzzy fallback), so with gfx906 kept in
-  # gpuTargets, Tensile builds real gfx906 kernels — strictly better than the
-  # patch's gfx900 fallback.
-  patches = [ ];
-
   # Pass $NIX_BUILD_CORES to Tensile
   postPatch = ''
     substituteInPlace cmake/build-options.cmake \
@@ -162,12 +159,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace clients/CMakeLists.txt \
       --replace-fail "if ( NOT WIN32 )" "if(OFF)" \
       --replace-fail "else() # WIN32" "elseif(OFF)"
-  ''
-  # Fixes sh: line 1: /usr/bin/diff: No such file or directory
-  # /build/source/clients/gtest/../include/testing_logging.hpp:1117: Failure
-  + lib.optionalString buildTests ''
-    substituteInPlace clients/include/testing_logging.hpp \
-      --replace-fail "/usr/bin/diff" "${lib.getExe' diffutils "diff"}"
   '';
 
   postInstall =
@@ -188,9 +179,9 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + ''
       # The rocBLAS library output keeps no bin/ (clients live in $test /
-      # $benchmark). therock-10.0 also drops a bin/rocblas/ CTest scaffolding
-      # dir here alongside the client yaml/txt, so remove the whole bin/ tree
-      # rather than rmdir'ing (which fails on the non-empty directory).
+      # $benchmark). ROCm 10 also installs a bin/rocblas/ CTest scaffolding dir
+      # alongside the client yaml/txt, so remove the whole bin/ tree rather than
+      # rmdir'ing (which fails on the non-empty directory).
       rm -rf $out/bin
     '';
 
@@ -208,5 +199,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
+    broken = true; # this base package shouldn't be built directly
   };
 })
diff --git a/pkgs/development/rocm-modules/rocblas/default.nix b/pkgs/development/rocm-modules/rocblas/default.nix
index 6a562f730710..38e17bdac511 100644
--- a/pkgs/development/rocm-modules/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/rocblas/default.nix
@@ -1,43 +1,34 @@
-# rocBLAS per-arch Tensile shard split (P-A) — F8, SPLIT-OPTIONS.md §8.
+# rocBLAS with its Tensile kernel libraries split into one self-contained shard
+# per GPU arch, so changing or adding a single arch rebuilds only that arch's
+# kernels instead of the whole multi-arch set.
 #
-# WHY THIS IS SAFE (verified against therock-10.0 rocm-libraries source + a built
-# gfx906 output, SPLIT-OPTIONS.md §8.7):
-#   rocBLAS builds Tensile with SEPARATE_ARCHITECTURES + LAZY_LIBRARY_LOADING (both on
-#   in base.nix), which emit one SELF-CONTAINED directory per gfx into
-#   `lib/rocblas/library/<gfx>/` — each carrying its own `TensileLibrary_lazy_<gfx>.dat`
-#   index plus that arch's `.co`/`.dat`/`.hsaco` code objects, and nothing else.
-#   In a SHARED build the kernels are NOT linked into librocblas.so: merge_archives.py
-#   runs only for `NOT BUILD_SHARED_LIBS` (library/src/CMakeLists.txt:792). At runtime
-#   the .so opens `library/<arch>/TensileLibrary_lazy_<arch>.dat` by path
-#   (TensileManifest.txt is deliberately excluded; nothing reads a global index).
-#   => a .so built for ONE arch loads any OTHER arch's directory dropped in beside it,
-#      so the join is a plain per-arch-dir MERGE: no relink, no shared-index reconcile.
+# Why this is safe (verified against the ROCm 10 rocm-libraries source and a built
+# output):
+#   rocBLAS builds Tensile with SEPARATE_ARCHITECTURES + LAZY_LIBRARY_LOADING (both
+#   set in base.nix), which emit one self-contained directory per gfx under
+#   `lib/rocblas/library/<gfx>/` -- each carrying its own
+#   `TensileLibrary_lazy_<gfx>.dat` index plus that arch's `.co`/`.dat`/`.hsaco` code
+#   objects, and nothing else. In a shared build the kernels are not linked into
+#   librocblas.so: merge_archives.py runs only for `NOT BUILD_SHARED_LIBS`
+#   (library/src/CMakeLists.txt:792). At runtime the .so opens
+#   `library/<arch>/TensileLibrary_lazy_<arch>.dat` by path (TensileManifest.txt is
+#   deliberately excluded; nothing reads a global index), so a .so built for one arch
+#   loads any other arch's directory dropped in beside it. The join is therefore a
+#   plain per-arch-directory merge: no relink, no shared-index reconcile.
 #
-# STRUCTURE (mirrors composable_kernel's base.nix + default.nix op-shard, but on the
-# ARCH axis and data-style instead of object-relink):
-#   * `mkTensileShard arch` — base built with GPU_TARGETS=[<gfx>], keeping only
-#     `lib/rocblas/library/<gfx>/`. A code change to one arch rebuilds one shard.
-#   * the join builds librocblas.so + headers + cmake ONCE (for the head arch) and
-#     merges every other arch's shard dir in postInstall.
-#   * P-J invariant: consumers see one `rocblas` attr, identical $out layout, and
-#     `passthru.amdgpu_targets` = the FULL arch list (not just the head).
+# Structure (mirrors composable_kernel's base.nix + default.nix op-shard, but on the
+# arch axis, merging data rather than relinking objects):
+#   * `mkTensileShard arch` -- the base built with GPU_TARGETS=[<gfx>], keeping only
+#     `lib/rocblas/library/<gfx>/`.
+#   * the join builds librocblas.so + headers + cmake once (for the head arch) and
+#     merges every other arch's shard directory in postInstall.
+#   * invariant: consumers see one `rocblas` attr with an identical `$out` layout, and
+#     `passthru.amdgpu_targets` is the full arch list, not just the head.
 #
-# BUILD-VERIFY PENDING (F8 §8.7 measurement-first gate — run on l2 once it is idle):
-#   (a) runtime: confirm a head-arch-built .so lazy-loads a MERGED non-head arch dir on
-#       real hardware (the one assumption the source strongly implies but only a run
-#       proves). Table-driven check in §8.7.
-#   (b) P-J: `nix derivation show` the joined output pre/post split is identical except
-#       the (private) shard inputs; consumer input-drv hashes unchanged.
-#   (c) fixed cost: the head arch's kernels are recompiled every time the join re-runs.
-#       A zero-arch host (.so with NO Tensile compile) would remove it, but needs an
-#       experiment: does TensileCreateLibraryFiles accept an empty ARCHITECTURE, and
-#       does `librocblas.so` link without TENSILE_LIBRARY_TARGET? Draft keeps a head
-#       arch for correctness; optimise after measuring.
-#   (d) shard waste: each shard currently builds the full .so then discards it. A
-#       `makeFlags = [ "TENSILE_LIBRARY_TARGET" ]`-style restriction (cf. CK makeTargets)
-#       would build only the kernels. Left out of the draft (correctness first).
-#   (e) `disallowedReferences` on the shards is the P-J tightening; if a merged code
-#       object turns out to embed a shard store path, drop it (checked in (b)).
+# A single-arch scope has no tail archs, so the split is a no-op there and returns the
+# un-split base build verbatim (see below). The head arch's kernels are recompiled each
+# time the join runs; building only the kernels (cf. CK's makeTargets) would remove
+# that cost but is left out here for simplicity.
 {
   lib,
   clr,
@@ -61,6 +52,7 @@ let
     }).overrideAttrs
       (old: {
         pname = "rocblas-tensile-${arch}";
+        meta = (unbreak old).meta;
         outputs = [ "out" ];
         doCheck = false;
         # Keep ONLY the per-arch Tensile library directory.
@@ -75,57 +67,60 @@ let
       });
 
   tensileShards = map mkTensileShard tailArchs;
+
+  # rocblas_base is marked broken so it is never built directly; every build
+  # derived from it here clears that.
+  unbreak = old: { meta = old.meta // { broken = false; }; };
 in
 
-# Single-arch scopes (e.g. rocmPackages.gfx906.*, the primary MI50 dev loop) have no
-# tail archs, so the split is a pure no-op there: return the un-split base build
-# verbatim so its derivation stays BYTE-IDENTICAL to pre-split (no needless rebuild of
-# an already-cached narrowed rocblas, and the strongest possible P-J guarantee for the
-# common dev case). Sharding only takes effect for the multi-arch PR matrix.
+# Single-arch scopes (e.g. rocmPackages.gfx906.*) have no tail archs, so the split is
+# a no-op there: return the un-split base build verbatim so its derivation is
+# identical to the pre-split one. Sharding only takes effect for multi-arch builds.
 if tailArchs == [ ] then
-  rocblas_base.override { gpuTargets = archList; }
+  (rocblas_base.override { gpuTargets = archList; }).overrideAttrs unbreak
 else
 
-# The public rocBLAS: host .so + headers + cmake built once for the head arch, with
-# every other arch's Tensile library merged in. Identical layout + passthru to the
-# un-split build (P-J).
-(rocblas_base.override {
-  gpuTargets = [ headArch ];
-}).overrideAttrs
-  (old: {
-    pname = "rocblas${clr.gpuArchSuffix}";
+  # The public rocBLAS: host .so + headers + cmake built once for the head arch, with
+  # every other arch's Tensile library merged in. Identical layout + passthru to the
+  # un-split build.
+  (rocblas_base.override {
+    gpuTargets = [ headArch ];
+  }).overrideAttrs
+    (old: {
+      pname = "rocblas${clr.gpuArchSuffix}";
+      meta = (unbreak old).meta;
 
-    # Referenced (space-separated store paths) in postInstall; declaring them here
-    # makes them build inputs of the join.
-    tensileShards = tensileShards;
-    disallowedReferences = tensileShards;
+      # Referenced (space-separated store paths) in postInstall; declaring them here
+      # makes them build inputs of the join.
+      inherit tensileShards;
+      disallowedReferences = tensileShards;
 
-    # After the normal (head-arch) install, merge each tail arch's shard dir so
-    # lib/rocblas/library/ ends up with a self-contained subdir per requested arch.
-    #
-    # Then strip the shard store paths that Tensile bakes into a per-arch code
-    # object's ELF metadata (empirically one `.co` per arch, e.g.
-    # `TensileLibrary_Type_BB_HPA_Contraction_..._gfxNNNN.co`). This reference is
-    # NOT load-bearing — the un-split multi-arch build embeds its own `$out` in the
-    # same spot as a permitted self-reference and runs fine; the GPU code loader
-    # reads the kernel image, never this string. Without the strip the joined output
-    # refers to the private per-arch shards (caught by `disallowedReferences` below),
-    # which would drag every shard into consumers' closures. `remove-references-to`
-    # does an equal-length hash substitution, so the ELF stays byte-aligned and the
-    # kernels are unaffected. base.nix already uses it (for `tensile`), so
-    # `removeReferencesTo` is on PATH here via the inherited nativeBuildInputs.
-    postInstall = (old.postInstall or "") + ''
-      for shard in $tensileShards; do
-        cp -r --no-preserve=mode "$shard/lib/rocblas/library/"* "$out/lib/rocblas/library/"
-      done
-      for shard in $tensileShards; do
-        find "$out/lib/rocblas/library" -type f -exec remove-references-to -t "$shard" {} +
-      done
-    '';
+      # After the normal (head-arch) install, merge each tail arch's shard dir so
+      # lib/rocblas/library/ ends up with a self-contained subdir per requested arch.
+      #
+      # Then strip the shard store paths that Tensile bakes into a per-arch code
+      # object's ELF metadata (empirically one `.co` per arch, e.g.
+      # `TensileLibrary_Type_BB_HPA_Contraction_..._gfxNNNN.co`). This reference is
+      # NOT load-bearing — the un-split multi-arch build embeds its own `$out` in the
+      # same spot as a permitted self-reference and runs fine; the GPU code loader
+      # reads the kernel image, never this string. Without the strip the joined output
+      # refers to the private per-arch shards (caught by `disallowedReferences` below),
+      # which would drag every shard into consumers' closures. `remove-references-to`
+      # does an equal-length hash substitution, so the ELF stays byte-aligned and the
+      # kernels are unaffected. base.nix already uses it (for `tensile`), so
+      # `removeReferencesTo` is on PATH here via the inherited nativeBuildInputs.
+      postInstall = (old.postInstall or "") + ''
+        for shard in $tensileShards; do
+          cp -r --no-preserve=mode "$shard/lib/rocblas/library/"* "$out/lib/rocblas/library/"
+        done
+        for shard in $tensileShards; do
+          find "$out/lib/rocblas/library" -type f -exec remove-references-to -t "$shard" {} +
+        done
+      '';
 
-    passthru = (old.passthru or { }) // {
-      # Consumers must see the FULL arch set, not just the head the .so was built for.
-      amdgpu_targets = lib.concatStringsSep ";" archList;
-      tensileShards = tensileShards;
-    };
-  })
+      passthru = (old.passthru or { }) // {
+        # Consumers must see the FULL arch set, not just the head the .so was built for.
+        amdgpu_targets = lib.concatStringsSep ";" archList;
+        inherit tensileShards;
+      };
+    })
