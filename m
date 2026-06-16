From: "Daniel Poelzleithner" <git@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: build libLLVM with LTO by default (GCC fat-LTO)
Date: Tue, 16 Jun 2026 22:01:22 +0000
Message-ID: <532479.patch.a901843fcabc@nixpkgs.nixlore.dev>
In-Reply-To: <532479@nixpkgs.nixlore.dev>
References: <532479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532479/commits/a901843fcabc8de848dd4e151c3cc28e95e7ed56
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an `enableLTO` option to the libLLVM derivation (on by default on Linux
with a GCC stdenv) so every libLLVM consumer in the tree — clang, rustc, mesa,
… — links a link-time-optimized library.

The build uses GCC full LTO with *fat* LTO objects
(`-flto=auto -ffat-lto-objects`). Fat objects keep the ordinary ELF symbols
next to the bitcode, so LLVM's cmake feature tests and plain `ar`/`nm` keep
working even though nixpkgs' binutils still does not ship the GCC LTO plugin
(the plugin that #188544 tried to install and which plain `-flto` needs).
Every link is driven through the gcc driver with `-flto=auto` so that the
bitcode in those fat objects is actually optimized; a fat object linked
without it would silently fall back to its precompiled ELF half and produce
no LTO at all.

Because this is a GCC build there is no clang -> libLLVM -> clang bootstrap
cycle, so it can be applied to the *baseline* libLLVM that clang itself links.
`doLTO` deliberately checks `stdenv.hostPlatform.useLLVM` before `stdenv.cc`:
in `useLLVM` package sets `stdenv.cc` is this LLVM's own clang, and forcing it
here would make clang-unwrapped's `cmakeFlags` evaluate libllvm, which
evaluates `stdenv.cc` again — infinite recursion in `pkgsCross.wasi32` & co.

Only the LTO-relevant attributes are gated on `doLTO`, so non-LTO builds keep
byte-identical derivations (Darwin does not rebuild). GCC LTO turns the
`llvm::Any::TypeId` statics from GNU-unique into strong exported data symbols,
but `class LLVM_ABI Any` already forces their default visibility, so they stay
exported from libLLVM.so and `Any` type identity is preserved across the dylib
boundary with no source patch needed.

- Size comparison:
  - LTO: 166M
  - non-LTO: 180M

Performance
- opt default<O2>, 12 runs on one generated workload: LTO faster by 4.04%
- opt default<O2>, 10 generated seeds: LTO faster by 2.26%
- opt default<O3>, 10 runs: LTO faster by 3.00%
- llc -O3 on raw stress IR, 7 runs: LTO slower by 6.89%
So the LTO build is measurably faster for optimizer-heavy opt workloads, but
not universally faster across LLVM tools; this llc workload regressed.

Assisted-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
Assisted-By: Opencode ChatGPT 5.5 xHigh
---
 .../compilers/llvm/common/llvm/default.nix    | 54 +++++++++++++++++--
 1 file changed, 51 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 74badbfbd169..9f68ed91c16c 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -33,6 +33,17 @@
     && !stdenv.hostPlatform.isAarch,
   enablePolly ? true,
   enableTerminfo ? true,
+  # Build libLLVM with link-time optimization. Uses GCC full LTO with *fat* LTO
+  # objects (`-flto=auto -ffat-lto-objects`): the fat objects keep normal symbols,
+  # so LLVM's cmake feature tests and `ar`/`nm` still work — the two things plain
+  # GCC `-flto` breaks. Crucially this is a GCC build, so there is no
+  # clang -> libLLVM -> clang bootstrap cycle, and it can therefore be applied to
+  # the *baseline* libLLVM that clang itself links. Only takes effect for a GCC
+  # stdenv on Linux and never for the Darwin bootstrap or `useLLVM` package sets
+  # (see `doLTO`); a no-op otherwise. Much heavier to build. On by default so
+  # every libLLVM consumer in this tree (clang, rustc, mesa, …) links the
+  # optimized library; set to false to opt a build out.
+  enableLTO ? true,
   devExtraCmakeFlags ? [ ],
   getVersionFile,
   fetchpatch,
@@ -47,6 +58,28 @@ let
   # LLVM rebuild, but overriding doesn’t work when building libc++, libc++abi,
   # and libunwind. It also wants to disable LTO in the first rebuild.
   isDarwinBootstrap = lib.getName stdenv == "bootstrap-stage-xclang-stdenv-darwin";
+
+  # GCC fat LTO only: clang LTO would re-introduce the libLLVM<->clang cycle, and
+  # the Darwin bootstrap explicitly cannot LTO. `-flto=auto` parallelises the LTO.
+  #
+  # The `useLLVM` check has to come before the `stdenv.cc` one and cannot be
+  # dropped: in `useLLVM` package sets `stdenv.cc` *is* this LLVM's own clang, so
+  # looking at it here makes clang-unwrapped's `cmakeFlags` (which reference
+  # libllvm) evaluate libllvm, which evaluates `stdenv.cc` again — infinite
+  # recursion. `&&` is lazy, so gating on the platform first keeps `stdenv.cc`
+  # unforced in exactly those package sets.
+  doLTO =
+    enableLTO
+    && stdenv.hostPlatform.isLinux
+    && !isDarwinBootstrap
+    && !(stdenv.hostPlatform.useLLVM or false)
+    && (stdenv.cc.isGNU or false);
+  addBuildId = enableSharedLibraries && !stdenv.hostPlatform.isDarwin;
+  buildIdLinkerFlag = "-Wl,--build-id=sha1";
+  ltoCompileFlags = "-flto=auto -ffat-lto-objects";
+  ltoLinkFlags = lib.concatStringsSep " " (
+    lib.optional addBuildId buildIdLinkerFlag ++ [ "-flto=auto" ]
+  );
 in
 
 stdenv.mkDerivation (
@@ -409,10 +442,21 @@ stdenv.mkDerivation (
         patchShebangs test/BugPoint/compile-custom.ll.py
       '';
 
-    # Workaround for configure flags that need to have spaces
+    # Workaround for configure flags that need to have spaces.
     preConfigure = ''
       cmakeFlagsArray+=(
         -DLLVM_LIT_ARGS="--verbose -j''${NIX_BUILD_CORES}"
+    ''
+    + lib.optionalString doLTO ''
+      # Drive the LTO link through the gcc driver on every linked artifact,
+      # so the bitcode in the fat objects is actually optimized. These
+      # explicit CMake values must also carry the build-id flag because they
+      # replace CMake's LDFLAGS-derived defaults.
+      -DCMAKE_EXE_LINKER_FLAGS="${ltoLinkFlags}"
+      -DCMAKE_SHARED_LINKER_FLAGS="${ltoLinkFlags}"
+      -DCMAKE_MODULE_LINKER_FLAGS="${ltoLinkFlags}"
+    ''
+    + ''
       )
     '';
 
@@ -452,8 +496,8 @@ stdenv.mkDerivation (
 
     env =
       # E.g. Mesa uses the build-id as a cache key (see #93946):
-      lib.optionalAttrs (enableSharedLibraries && !stdenv.hostPlatform.isDarwin) {
-        LDFLAGS = "-Wl,--build-id=sha1";
+      lib.optionalAttrs addBuildId {
+        LDFLAGS = buildIdLinkerFlag;
       }
       // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
         # This test was introduced by https://github.com/llvm/llvm-project/pull/158719 to check
@@ -466,6 +510,10 @@ stdenv.mkDerivation (
         # Unfortunately "fixing" the test to pass just `DYLD_LIBRARY_PATH` would void the purpose
         # of the test itself, so we skip it instead.
         GTEST_FILTER = "-ProgramEnvTest.TestExecuteEmptyEnvironment";
+      }
+      // lib.optionalAttrs doLTO {
+        # Compile every TU as a fat LTO object (link flags added in preConfigure).
+        NIX_CFLAGS_COMPILE = ltoCompileFlags;
       };
 
     cmakeBuildType = "Release";
