From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] llvm: preserve initialized state and target runtime contracts
Date: Fri, 24 Jul 2026 02:02:44 +0000
Message-ID: <545092.patch.9b1a50cff664@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/9b1a50cff664b2eba283b77aa59d05c36d237304
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initialize copied iterator, resource and SFrame state, retain freestanding assertions, and bound exegesis discovery. Share the source corrections with Triton LLVM.

Assisted-by: Codex
---
 pkgs/by-name/tr/triton-llvm/package.nix       |  10 ++
 pkgs/by-name/tr/triton-llvm/tests/README.md   |   3 +
 .../llvm/common/compiler-rt/default.nix       |  36 +++---
 .../common/compiler-rt/no-libc-assert.patch   |  52 ++++++++
 .../compiler-rt/no-libc-static-assert.patch   |  27 ++++
 .../llvm/common/compiler-rt/tests.nix         |  99 +++++++++++++++
 .../common/llvm/bound-exegesis-probe.patch    |  43 +++++++
 .../compilers/llvm/common/llvm/default.nix    |  52 +++++++-
 .../llvm/initialize-count-copy-and-move.patch |  20 +++
 ...itialize-iterator-and-resource-state.patch |  30 +++++
 .../common/llvm/initialize-sframe-cache.patch |  19 +++
 .../llvm/common/llvm/tests/README.md          |  29 +++++
 .../llvm/common/llvm/tests/initialization.cpp | 112 ++++++++++++++++
 .../llvm/common/llvm/tests/initialization.py  | 120 ++++++++++++++++++
 14 files changed, 633 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/tr/triton-llvm/tests/README.md
 create mode 100644 pkgs/development/compilers/llvm/common/compiler-rt/no-libc-assert.patch
 create mode 100644 pkgs/development/compilers/llvm/common/compiler-rt/no-libc-static-assert.patch
 create mode 100644 pkgs/development/compilers/llvm/common/compiler-rt/tests.nix
 create mode 100644 pkgs/development/compilers/llvm/common/llvm/bound-exegesis-probe.patch
 create mode 100644 pkgs/development/compilers/llvm/common/llvm/initialize-count-copy-and-move.patch
 create mode 100644 pkgs/development/compilers/llvm/common/llvm/initialize-iterator-and-resource-state.patch
 create mode 100644 pkgs/development/compilers/llvm/common/llvm/initialize-sframe-cache.patch
 create mode 100644 pkgs/development/compilers/llvm/common/llvm/tests/README.md
 create mode 100644 pkgs/development/compilers/llvm/common/llvm/tests/initialization.cpp
 create mode 100644 pkgs/development/compilers/llvm/common/llvm/tests/initialization.py

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 4fdad06ae334..0a21d737a44a 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -20,6 +20,8 @@
   which,
   sysctl,
   python3Packages,
+  # Supplies the repairs shared with LLVM; see tests/README.md.
+  llvmPackages_23,
   buildDocs ? true,
   buildMan ? true,
   buildTests ? true,
@@ -97,6 +99,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1sWaezAmvrPbrYVh2CLgtPEjkDiZBQkNymp18Eosbd0=";
   };
 
+  patches = llvmPackages_23.llvm.initializationPatches;
+
+  patchFlags = [
+    "-p1"
+    "-d"
+    "llvm"
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
diff --git a/pkgs/by-name/tr/triton-llvm/tests/README.md b/pkgs/by-name/tr/triton-llvm/tests/README.md
new file mode 100644
index 000000000000..66b3a7fa2d3a
--- /dev/null
+++ b/pkgs/by-name/tr/triton-llvm/tests/README.md
@@ -0,0 +1,3 @@
+The shared LLVM initialization regression is maintained in
+[common/llvm/tests](../../../../development/compilers/llvm/common/llvm/tests/README.md).
+It checks the same patches used by LLVM and Triton LLVM against their pinned sources.
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 5f5fdaa44fa6..34e15c0dc1ac 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -7,6 +7,7 @@
   src ? null,
   monorepoSrc ? null,
   runCommand,
+  callPackage,
   cmake,
   ninja,
   python3,
@@ -68,6 +69,10 @@ let
     &&
       # mingw patches only apply to Python 3.11 currently
       !stdenv.hostPlatform.isWindows;
+  noLibcAssertPatches = [
+    ./no-libc-assert.patch
+  ]
+  ++ lib.optional (lib.versionOlder release_version "22") ./no-libc-static-assert.patch;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -110,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     # See: https://github.com/NixOS/nixpkgs/pull/186575
     ./darwin-plistbuddy-workaround.patch
   ]
+  ++ lib.optionals (!haveLibc) noLibcAssertPatches
   ++ [
     (getVersionFile "compiler-rt/armv6-scudo-libatomic.patch")
   ]
@@ -154,11 +160,9 @@ stdenv.mkDerivation (finalAttrs: {
         "-DSCUDO_DEFAULT_OPTIONS=delete_size_mismatch=false:dealloc_type_mismatch=false"
       ]
       ++ lib.optionals (!haveLibc) [
-        # The compiler got stricter about this, and there is a usellvm patch below
-        # which patches out the assert include causing an implicit definition of
-        # assert. It would be nicer to understand why compiler-rt thinks it should
-        # be able to #include <assert.h> in the first place; perhaps it's in the
-        # wrong, or perhaps there is a way to provide an assert.h.
+        # Keep the bootstrap allowance for missing libc declarations, including
+        # Windows int_util.c's abort() after postPatch removes stdlib.h.
+        # Assertions use compiler-rt's internal utilities instead.
         "-Wno-error=implicit-function-declaration"
       ]
     );
@@ -295,17 +299,6 @@ stdenv.mkDerivation (finalAttrs: {
             substituteInPlace lib/builtins/cpu_model/aarch64.c \
               --replace-fail "#elif defined(__linux__)" "#elif defined(__linux__) && __has_include(<sys/auxv.h>)"
           ''
-      + (lib.optionalString (!stdenv.hostPlatform.isFreeBSD)
-        # On FreeBSD, assert/static_assert are macros and allowing them to be implicitly declared causes link errors.
-        # see description above for why we're nuking assert.h normally but that doesn't work here.
-        # instead, we add the freebsd.include dependency explicitly
-        ''
-          substituteInPlace lib/builtins/clear_cache.c \
-            --replace-fail "#include <assert.h>" ""
-          substituteInPlace lib/builtins/cpu_model/x86.c \
-            --replace-fail "#include <assert.h>" ""
-        ''
-      )
     )
     +
       lib.optionalString (lib.versionAtLeast release_version "19")
@@ -363,6 +356,17 @@ stdenv.mkDerivation (finalAttrs: {
       ''
     );
 
+  passthru.tests =
+    lib.optionalAttrs (!haveLibc && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86)
+      {
+        assertions = callPackage ./tests.nix {
+          compiler-rt = finalAttrs.finalPackage;
+          noLibcCompiler = stdenv.cc;
+          inherit (finalAttrs) src;
+          patches = noLibcAssertPatches;
+        };
+      };
+
   __structuredAttrs = true;
 
   meta = llvm_meta // {
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-assert.patch b/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-assert.patch
new file mode 100644
index 000000000000..434cc1502578
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-assert.patch
@@ -0,0 +1,52 @@
+From 555a15f6384f77ad73b739dd9559aa850fbac3cd Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:30:18 -0700
+Subject: [PATCH] [compiler-rt] Preserve assertions in freestanding builtins
+
+Use the builtins abort implementation when an assertion fails, retaining
+NDEBUG behavior without depending on a libc assert header or symbol.
+---
+ lib/builtins/clear_cache.c   | 7 ++-----
+ lib/builtins/cpu_model/x86.c | 8 ++++----
+ lib/builtins/int_util.h      | 6 ++++++
+ 3 files changed, 12 insertions(+), 9 deletions(-)
+
+diff --git a/lib/builtins/clear_cache.c b/lib/builtins/clear_cache.c
+index eb58452..27c644f 100644
+--- a/lib/builtins/clear_cache.c
++++ b/lib/builtins/clear_cache.c
+@@ -10,3 +9,0 @@
+-#if defined(__linux__)
+-#include <assert.h>
+-#endif
+@@ -93 +90 @@ void __clear_cache(void *start, void *end) {
+-  assert(start_reg == 0 && "Cache flush syscall failed.");
++  COMPILER_RT_ASSERT(start_reg == 0 && "Cache flush syscall failed.");
+@@ -197 +194 @@ void __clear_cache(void *start, void *end) {
+-  assert(start_reg == 0 && "Cache flush syscall failed.");
++  COMPILER_RT_ASSERT(start_reg == 0 && "Cache flush syscall failed.");
+diff --git a/lib/builtins/cpu_model/x86.c b/lib/builtins/cpu_model/x86.c
+index 606571d..3877e4e 100644
+--- a/lib/builtins/cpu_model/x86.c
++++ b/lib/builtins/cpu_model/x86.c
+@@ -24 +24 @@
+-#include <assert.h>
++#include "../int_lib.h"
+@@ -1198,3 +1198,3 @@ int CONSTRUCTOR_ATTRIBUTE __cpu_indicator_init(void) {
+-  assert(__cpu_model.__cpu_vendor < VENDOR_MAX);
+-  assert(__cpu_model.__cpu_type < CPU_TYPE_MAX);
+-  assert(__cpu_model.__cpu_subtype < CPU_SUBTYPE_MAX);
++  COMPILER_RT_ASSERT(__cpu_model.__cpu_vendor < VENDOR_MAX);
++  COMPILER_RT_ASSERT(__cpu_model.__cpu_type < CPU_TYPE_MAX);
++  COMPILER_RT_ASSERT(__cpu_model.__cpu_subtype < CPU_SUBTYPE_MAX);
+diff --git a/lib/builtins/int_util.h b/lib/builtins/int_util.h
+index c372c2e..8ccbdbc 100644
+--- a/lib/builtins/int_util.h
++++ b/lib/builtins/int_util.h
+@@ -25,0 +26,6 @@ NORETURN void __compilerrt_abort_impl(const char *file, int line,
++#ifdef NDEBUG
++#define COMPILER_RT_ASSERT(expr) ((void)0)
++#else
++#define COMPILER_RT_ASSERT(expr) ((expr) ? (void)0 : compilerrt_abort())
++#endif
++
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-static-assert.patch b/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-static-assert.patch
new file mode 100644
index 000000000000..afa8b5cb79b2
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/no-libc-static-assert.patch
@@ -0,0 +1,27 @@
+From 778aad47e1a45638c6e1be807822c6f0ac96d93b Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:30:18 -0700
+Subject: [PATCH] [compiler-rt] Use internal compile-time assertions for CPU
+ features
+
+The freestanding CPU model implementation cannot rely on assert.h to
+provide static_assert. Use the existing internal compile-time helper.
+---
+ lib/builtins/cpu_model/x86.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/lib/builtins/cpu_model/x86.c b/lib/builtins/cpu_model/x86.c
+index 3877e4e..7d9b468 100644
+--- a/lib/builtins/cpu_model/x86.c
++++ b/lib/builtins/cpu_model/x86.c
+@@ -1157,8 +1157,8 @@ int CONSTRUCTOR_ATTRIBUTE __cpu_indicator_init(void) {
+   unsigned Vendor;
+   unsigned Model, Family;
+   unsigned Features[(CPU_FEATURE_MAX + 31) / 32] = {0};
+-  static_assert(sizeof(Features) / sizeof(Features[0]) == 4, "");
+-  static_assert(sizeof(__cpu_features2) / sizeof(__cpu_features2[0]) == 3, "");
++  COMPILE_TIME_ASSERT(sizeof(Features) / sizeof(Features[0]) == 4);
++  COMPILE_TIME_ASSERT(sizeof(__cpu_features2) / sizeof(__cpu_features2[0]) == 3);
+ 
+   // This function needs to run just once.
+   if (__cpu_model.__cpu_vendor)
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/tests.nix b/pkgs/development/compilers/llvm/common/compiler-rt/tests.nix
new file mode 100644
index 000000000000..540d627e9a4f
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/tests.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  runCommandCC,
+  compiler-rt,
+  noLibcCompiler,
+  src,
+  patches,
+}:
+runCommandCC "${compiler-rt.name}-assertions"
+  {
+    strictDeps = true;
+  }
+  ''
+    cp -r ${src}/compiler-rt/lib/builtins source
+    chmod -R u+w source
+    for patchFile in ${lib.escapeShellArgs (map (patch: "${patch}") patches)}; do
+      patch --fuzz=0 -d source -p3 < "$patchFile"
+    done
+
+    archives=( ${compiler-rt}/lib/linux/libclang_rt.builtins-*.a )
+    test "''${#archives[@]}" = 1
+    archive="''${archives[0]}"
+
+    # Explicitly link this archive: the driver's default runtime may instead
+    # select the separate libc-enabled compiler-rt and hide the regression.
+    cat > cpu.c <<'SOURCE'
+    int main(void) {
+      __builtin_cpu_init();
+      volatile int features = __builtin_cpu_supports("sse2");
+      return features < 0;
+    }
+    SOURCE
+    $CC cpu.c "$archive" -o cpu
+
+    for mode in debug release; do
+      flags=()
+      if [[ $mode = release ]]; then flags+=( -DNDEBUG ); fi
+      for input in cpu_model/x86.c clear_cache.c; do
+        ${noLibcCompiler}/bin/${noLibcCompiler.targetPrefix}cc \
+          -std=c11 -nodefaultlibs -Werror=implicit-function-declaration \
+          "''${flags[@]}" -c "source/$input" -o "$(basename "$input").o"
+      done
+    done
+
+    cat > semantics.c <<'SOURCE'
+    #ifdef __cplusplus
+    extern "C" {
+    #endif
+    #include "int_lib.h"
+    #ifdef __cplusplus
+    }
+    #endif
+    COMPILE_TIME_ASSERT(sizeof(int) >= 2);
+    int main(void) {
+      int count = 0;
+      COMPILER_RT_ASSERT(++count == 1);
+    #ifdef NDEBUG
+      return count != 0;
+    #else
+      return count != 1;
+    #endif
+    }
+    SOURCE
+    echo '#include "int_lib.h"' > false.c
+    echo 'COMPILE_TIME_ASSERT(0);' >> false.c
+    for language in c c++; do
+      for mode in debug release; do
+        flags=()
+        if [[ $mode = release ]]; then flags+=( -DNDEBUG ); fi
+        $CXX -x "$language" -Isource "''${flags[@]}" semantics.c \
+          -x none "$archive" -o "$language-$mode"
+      done
+      if $CXX -x "$language" -Isource -c false.c -o false.o; then
+        echo "false compile-time assertion was accepted" >&2
+        exit 1
+      fi
+    done
+
+    cat > runtime-false.c <<'SOURCE'
+    #include "int_lib.h"
+    int main(void) { COMPILER_RT_ASSERT(0); return 0; }
+    SOURCE
+    $CC -Isource runtime-false.c "$archive" -o runtime-false
+
+    ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      ./cpu
+      ulimit -c 0
+      if ./runtime-false; then
+        echo "false runtime assertion was accepted" >&2
+        exit 1
+      fi
+      for consumer in c-debug c-release c++-debug c++-release; do
+        ./"$consumer"
+      done
+    ''}
+    mkdir "$out"
+    cp cpu c-debug c-release c++-debug c++-release "$out/"
+  ''
diff --git a/pkgs/development/compilers/llvm/common/llvm/bound-exegesis-probe.patch b/pkgs/development/compilers/llvm/common/llvm/bound-exegesis-probe.patch
new file mode 100644
index 000000000000..6d525d4c20f0
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm/bound-exegesis-probe.patch
@@ -0,0 +1,43 @@
+From 70f2512dc438de4528b35bb47843de6f7ef0fad5 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 3 Oct 2026 08:32:14 -0700
+Subject: [PATCH] [llvm-exegesis] Bound LLVM 19 test discovery probes
+
+Backport the lit.local.cfg part of upstream commit
+48d00593530dbfd90c4fdb027ae260868f39925f (PR #218102), retaining
+LLVM 19's -snippets-file /dev/null probe instead of the newer
+-opcode-name=ADD64rr invocation. The C++ fix is fetched separately.
+
+Upstream: https://github.com/llvm/llvm-project/pull/218102
+---
+ test/tools/llvm-exegesis/lit.local.cfg | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/test/tools/llvm-exegesis/lit.local.cfg b/test/tools/llvm-exegesis/lit.local.cfg
+index a51a2d7..3d312e1 100644
+--- a/test/tools/llvm-exegesis/lit.local.cfg
++++ b/test/tools/llvm-exegesis/lit.local.cfg
+@@ -19,13 +19,20 @@ def can_use_perf_counters(mode, extra_options=[]):
+         print("could not find llvm-exegesis")
+         return False
+     try:
++        # This runs during test discovery, so a hung llvm-exegesis would stall the
++        # whole lit invocation before a single test starts. A probe takes well
++        # under a second when it works at all.
+         return_code = subprocess.call(
+             [llvm_exegesis_exe, "-mode", mode, "-snippets-file", "/dev/null"]
+             + extra_options,
+             stdout=subprocess.DEVNULL,
+             stderr=subprocess.DEVNULL,
++            timeout=1,
+         )
+         return return_code == 0
++    except subprocess.TimeoutExpired:
++        print("llvm-exegesis timed out")
++        return False
+     except OSError:
+         print("could not exec llvm-exegesis")
+         return False
+-- 
+2.43.0
+
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 9328b051301e..394b094bd45d 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -47,6 +47,41 @@ let
   # LLVM rebuild, but overriding doesn’t work when building libc++, libc++abi,
   # and libunwind. It also wants to disable LTO in the first rebuild.
   isDarwinBootstrap = lib.getName stdenv == "bootstrap-stage-xclang-stdenv-darwin";
+
+  # triton-llvm applies these too; see tests/README.md.
+  initializationPatches = [
+    ./initialize-iterator-and-resource-state.patch
+  ]
+  ++ optionals (lib.versionAtLeast release_version "19") [
+    ./initialize-count-copy-and-move.patch
+  ]
+  ++ optionals (lib.versionAtLeast release_version "22") [
+    ./initialize-sframe-cache.patch
+  ];
+
+  # Triton's pinned LLVM also runs the exegesis discovery probes.
+  exegesisProbePatches =
+    optionals (lib.versionAtLeast release_version "19" && lib.versionOlder release_version "24")
+      (
+        [
+          (fetchpatch (
+            {
+              url = "https://github.com/llvm/llvm-project/commit/48d00593530dbfd90c4fdb027ae260868f39925f.patch";
+              stripLen = 1;
+              hash =
+                if lib.versionOlder release_version "21" then
+                  "sha256-qT7llvGZq2EPr7UUtys1Gc8GxICYLqT3Vd+bXg2sWtA="
+                else
+                  "sha256-y63Ei7fSe4HTbHN5GDq7fUWKH8K6UCVIUuvdh62CKs8=";
+            }
+            // lib.optionalAttrs (lib.versionOlder release_version "21") {
+              # LLVM 19/20 use a different probe invocation; adapt that hunk below.
+              excludes = [ "test/tools/llvm-exegesis/lit.local.cfg" ];
+            }
+          ))
+        ]
+        ++ optional (lib.versionOlder release_version "21") ./bound-exegesis-probe.patch
+      );
 in
 
 stdenv.mkDerivation (
@@ -181,6 +216,15 @@ stdenv.mkDerivation (
         # on macOS (nothing about this _seems_ nix specific)..
         (getVersionFile "llvm/lit-shell-script-runner-set-dyld-library-path.patch")
       ]
+      ++ lib.optional (lib.versionOlder release_version "23") (
+        # Preserve empty quoted arguments in GNU-style response files.
+        # https://github.com/llvm/llvm-project/pull/187566
+        fetchpatch {
+          url = "https://github.com/llvm/llvm-project/commit/1c55313f344ff2189500f87c89cec2a3cf2eb5c9.patch";
+          stripLen = 1;
+          hash = "sha256-yMY+sT8qfMUhLwkg/HW1SS2jKMxyxA9ngaa+AeeU/Zo=";
+        }
+      )
       ++
         lib.optional (lib.versionOlder release_version "19")
           # Add missing include headers to build against gcc-15:
@@ -221,6 +265,7 @@ stdenv.mkDerivation (
           stripLen = 1;
         })
       ]
+      ++ exegesisProbePatches
       ++ lib.optionals enablePolly [
         # Just like the `gnu-install-dirs` patch, but for `polly`.
         (getVersionFile "llvm/gnu-install-dirs-polly.patch")
@@ -294,7 +339,8 @@ stdenv.mkDerivation (
         # While ld64 does align them correctly, they are misaligned by LLVM’s `strip`.
         # See: https://github.com/llvm/llvm-project/issues/203678
         (getVersionFile "llvm/align-__linkedit-entries-to-pointer-size.patch")
-      ];
+      ]
+      ++ initializationPatches;
 
     nativeBuildInputs = [
       cmake
@@ -647,14 +693,14 @@ stdenv.mkDerivation (
         !stdenv.hostPlatform.isx86_32 # TODO: why
       )
       && (!stdenv.hostPlatform.isMusl)
-      && !(stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian)
-      && (stdenv.hostPlatform == stdenv.buildPlatform);
+      && !(stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian);
 
     checkTarget = "check-all";
 
     passthru = {
       # For the update script:
       inherit monorepoSrc;
+      inherit initializationPatches exegesisProbePatches;
       tests.withoutOptionalFeatures = libllvm.override {
         enablePFM = false;
         enablePolly = false;
diff --git a/pkgs/development/compilers/llvm/common/llvm/initialize-count-copy-and-move.patch b/pkgs/development/compilers/llvm/common/llvm/initialize-count-copy-and-move.patch
new file mode 100644
index 000000000000..2309989c17ad
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm/initialize-count-copy-and-move.patch
@@ -0,0 +1,20 @@
+From 2db7a8af9367390df3e6efa2bd1ea22ad8c3a264 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:41 -0700
+Subject: [PATCH] [LLVM] Initialize CountCopyAndMove test state
+
+Default-constructed test values are copied and moved before callers
+necessarily assign val. Give that state a defined initial value.
+---
+ unittests/ADT/CountCopyAndMove.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/unittests/ADT/CountCopyAndMove.h b/unittests/ADT/CountCopyAndMove.h
+index c91d34b..5497af5 100644
+--- a/unittests/ADT/CountCopyAndMove.h
++++ b/unittests/ADT/CountCopyAndMove.h
+@@ -21,3 +21,3 @@ struct CountCopyAndMove {
+   static int Destructions;
+-  int val;
++  int val = 0;
+ 
diff --git a/pkgs/development/compilers/llvm/common/llvm/initialize-iterator-and-resource-state.patch b/pkgs/development/compilers/llvm/common/llvm/initialize-iterator-and-resource-state.patch
new file mode 100644
index 000000000000..d746fbf0e4ad
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm/initialize-iterator-and-resource-state.patch
@@ -0,0 +1,30 @@
+From c9cc078e0eb0069672be982264858f19dd8d17e3 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:29:41 -0700
+Subject: [PATCH] [LLVM] Initialize cached iterator and resource tracker state
+
+Value-initialize cached iterator pointers and displaced resource records
+before memberwise copies or swaps can read their scalar state.
+---
+ include/llvm/ADT/iterator.h                           | 2 +-
+ unittests/ExecutionEngine/Orc/ResourceTrackerTest.cpp | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/include/llvm/ADT/iterator.h b/include/llvm/ADT/iterator.h
+index 6f0c42f..5ef3d1c 100644
+--- a/include/llvm/ADT/iterator.h
++++ b/include/llvm/ADT/iterator.h
+@@ -348,3 +348,3 @@ class pointer_iterator
+           T> {
+-  mutable T Ptr;
++  mutable T Ptr{};
+ 
+diff --git a/unittests/ExecutionEngine/Orc/ResourceTrackerTest.cpp b/unittests/ExecutionEngine/Orc/ResourceTrackerTest.cpp
+index 0e5d151..7f1859c 100644
+--- a/unittests/ExecutionEngine/Orc/ResourceTrackerTest.cpp
++++ b/unittests/ExecutionEngine/Orc/ResourceTrackerTest.cpp
+@@ -80,3 +80,3 @@ public:
+     auto &DstResourceRef = Resources[DstKey];
+-    ResourceT DstResources;
++    ResourceT DstResources{};
+     std::swap(DstResourceRef, DstResources);
diff --git a/pkgs/development/compilers/llvm/common/llvm/initialize-sframe-cache.patch b/pkgs/development/compilers/llvm/common/llvm/initialize-sframe-cache.patch
new file mode 100644
index 000000000000..0e208cefb07f
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm/initialize-sframe-cache.patch
@@ -0,0 +1,19 @@
+From 0c6d22159359283d2294a48d0831b3339598b2e3 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Sat, 26 Sep 2026 14:30:04 -0700
+Subject: [PATCH] [LLVM] Initialize the SFrame iterator cache
+
+Value-initialize the cached frame row before iterator copies can read it.
+---
+ include/llvm/Object/SFrameParser.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/include/llvm/Object/SFrameParser.h b/include/llvm/Object/SFrameParser.h
+index 2329835..a96885a 100644
+--- a/include/llvm/Object/SFrameParser.h
++++ b/include/llvm/Object/SFrameParser.h
+@@ -110,3 +110,3 @@ private:
+   uint64_t Offset;
+-  FrameRowEntry FRE;
++  FrameRowEntry FRE{};
+ };
diff --git a/pkgs/development/compilers/llvm/common/llvm/tests/README.md b/pkgs/development/compilers/llvm/common/llvm/tests/README.md
new file mode 100644
index 000000000000..a43b5b1a160f
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm/tests/README.md
@@ -0,0 +1,29 @@
+This shared regression covers the initialization patches used by LLVM and Triton
+LLVM. It compiles the pinned ResourceTracker, FunctionExtras and Iterator unit
+test translation units, plus SFrameParser.cpp on versions containing SFrame.
+A small executable checks a pointer iterator wrapping a std::function-backed
+filtered iterator, copies and moves before dereference, default/explicit test
+helper values, and empty/nonempty SFrame ranges in both endiannesses.
+Compile-time traits ensure that the filtered iterator is nontrivially copied and
+moved. The plain-pointer iterator remains a separate behavior control; its
+trivial-copy case alone is not evidence of an invalid scalar evaluation.
+
+Use an unpatched llvm-project source tree and matching installed LLVM for
+generated headers and libLLVMSupport. llvm-config supplies the include and library
+locations, including split Nix outputs. The compiler, llvm-config, and compiled
+executables must run on the test machine:
+
+```sh
+python3 initialization.py \
+  --source-root /path/to/llvm-source \
+  --llvm-config /path/to/matching-installed-llvm/bin/llvm-config \
+  --cxx /path/to/c++ --output /tmp/llvm-initialization
+```
+
+LLVM18 has no CountCopyAndMove header; LLVM18–21 have no SFrame implementation.
+The script records these absent features rather than inventing replacement tests.
+Add `--unpatched` with another output directory for a baseline control. Exact
+commands and source, patch, fixture and runner hashes are recorded. Indeterminate
+copies need not produce a visible numerical failure; compare diagnostics as well
+as runtime status. Passing this focused test does not prove the absence of every
+uninitialized read, execute the full LLVM suite, or sanitize the installed library.
diff --git a/pkgs/development/compilers/llvm/common/llvm/tests/initialization.cpp b/pkgs/development/compilers/llvm/common/llvm/tests/initialization.cpp
new file mode 100644
index 000000000000..e8a778b7a590
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm/tests/initialization.cpp
@@ -0,0 +1,112 @@
+// Exercise actual LLVM headers and, when present, SFrameParser.cpp. No JIT.
+#include "llvm/ADT/iterator.h"
+#include "llvm/ADT/STLExtras.h"
+#if HAVE_SFRAME
+#include "llvm/Object/SFrameParser.h"
+#endif
+#if HAVE_COUNT_COPY_AND_MOVE
+#include "CountCopyAndMove.h"
+#endif
+#include <cassert>
+#include <cstring>
+#include <functional>
+#include <type_traits>
+#include <utility>
+#include <vector>
+
+using namespace llvm;
+
+#if HAVE_COUNT_COPY_AND_MOVE
+#if HAVE_CONSTRUCTION_COUNTERS
+int CountCopyAndMove::DefaultConstructions = 0;
+int CountCopyAndMove::ValueConstructions = 0;
+#endif
+int CountCopyAndMove::CopyConstructions = 0;
+int CountCopyAndMove::CopyAssignments = 0;
+int CountCopyAndMove::MoveConstructions = 0;
+int CountCopyAndMove::MoveAssignments = 0;
+int CountCopyAndMove::Destructions = 0;
+#endif
+
+#if HAVE_SFRAME
+template <endianness E> static void checkSFrame(unsigned Count) {
+  sframe::Header<E> Header{};
+  Header.Preamble.Magic = sframe::Magic;
+  Header.Preamble.Version = sframe::Version::V2;
+  Header.NumFDEs = 1;
+  Header.NumFREs = Count;
+  Header.FRELen = Count * 3;
+  sframe::FuncDescEntry<E> FDE{};
+  FDE.NumFREs = Count;
+  FDE.Info.setFREType(sframe::FREType::Addr1);
+  std::vector<uint8_t> Data(sizeof(Header) + sizeof(FDE) + Count * 3);
+  std::memcpy(Data.data(), &Header, sizeof(Header));
+  std::memcpy(Data.data() + sizeof(Header), &FDE, sizeof(FDE));
+  for (unsigned I = 0; I != Count; ++I) {
+    auto *Row = Data.data() + sizeof(Header) + sizeof(FDE) + I * 3;
+    Row[0] = I * 7;
+    Row[1] = 3; // one byte CFA offset, SP base register
+    Row[2] = 8 * (I + 1);
+  }
+  auto Parser = cantFail(object::SFrameParser<E>::create(Data, 0));
+  auto FDEs = cantFail(Parser.fdes());
+  Error Err = Error::success();
+  auto Rows = Parser.fres(FDEs[0], Err);
+  auto Copy = Rows.begin();
+  auto Moved = std::move(Copy);
+  unsigned Seen = 0;
+  for (; Moved != Rows.end(); ++Moved, ++Seen) {
+    assert((*Moved).StartAddress == Seen * 7);
+    assert(Parser.getCFAOffset(*Moved) == 8 * (Seen + 1));
+  }
+  assert(Seen == Count);
+  cantFail(std::move(Err));
+}
+
+#endif
+
+int main() {
+  int Values[] = {11, 29};
+  static_assert(std::is_trivially_copy_constructible_v<pointer_iterator<int *>>);
+  static_assert(std::is_trivially_move_constructible_v<pointer_iterator<int *>>);
+  pointer_iterator<int *> Original(Values);
+  auto Copy = Original; // copy and move before populating the pointer cache
+  auto Moved = std::move(Copy);
+  assert(*Moved == &Values[0]);
+  ++Moved;
+  assert(*Moved == &Values[1]);
+  assert(*Original == &Values[0]);
+
+  // A std::function predicate makes the wrapped iterator nontrivially copied.
+  // This exercises memberwise copying of Ptr before dereference initializes it.
+  std::function<bool(int)> Keep = [](int Value) { return Value != 29; };
+  int FilteredValues[] = {11, 29, 47};
+  auto Range = make_filter_range(FilteredValues, Keep);
+  using Filtered = pointer_iterator<decltype(Range.begin())>;
+  static_assert(!std::is_trivially_copy_constructible_v<Filtered>);
+  static_assert(!std::is_trivially_move_constructible_v<Filtered>);
+  Filtered FilteredOriginal(Range.begin());
+  auto FilteredCopy = FilteredOriginal;
+  auto FilteredMoved = std::move(FilteredCopy);
+  assert(*FilteredMoved == &FilteredValues[0]);
+  ++FilteredMoved;
+  assert(*FilteredMoved == &FilteredValues[2]);
+  assert(*FilteredOriginal == &FilteredValues[0]);
+
+#if HAVE_COUNT_COPY_AND_MOVE
+  CountCopyAndMove Default;
+  assert(Default.val == 0);
+  CountCopyAndMove Copied(Default), MovedValue(std::move(Copied));
+  assert(MovedValue.val == 0);
+  CountCopyAndMove Explicit(42);
+  MovedValue = std::move(Explicit);
+  assert(MovedValue.val == 42);
+
+#endif
+#if HAVE_SFRAME
+  for (unsigned Count : {0, 1, 2}) {
+    checkSFrame<endianness::little>(Count);
+    checkSFrame<endianness::big>(Count);
+  }
+#endif
+}
diff --git a/pkgs/development/compilers/llvm/common/llvm/tests/initialization.py b/pkgs/development/compilers/llvm/common/llvm/tests/initialization.py
new file mode 100644
index 000000000000..16ee3d07aad3
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm/tests/initialization.py
@@ -0,0 +1,120 @@
+#!/usr/bin/env python3
+"""Compile the shared initialization repairs against matching installed LLVM.
+
+The source root is an unpatched llvm-project checkout. LLVM 18 lacks the Count
+helper and LLVM before 22 lacks SFrame; their absent checks are recorded. This
+compiles selected unit-test translation units, not the complete LLVM test suite.
+The compiler and llvm-config must execute on this machine, and their outputs
+must also target this machine.
+"""
+
+import argparse
+import hashlib
+import json
+import os
+from pathlib import Path
+import shutil
+import subprocess
+
+parser = argparse.ArgumentParser(description=__doc__)
+parser.add_argument("--source-root", required=True, type=Path)
+parser.add_argument("--llvm-config", required=True, type=Path)
+parser.add_argument("--cxx", required=True)
+parser.add_argument("--output", required=True, type=Path)
+parser.add_argument("--unpatched", action="store_true")
+args = parser.parse_args()
+args.output = args.output.resolve()
+args.source_root = args.source_root.resolve()
+args.output.mkdir(parents=True, exist_ok=True)
+fixture = Path(__file__).resolve()
+overlay = args.output / "source"
+environment = dict(os.environ, LC_ALL="C")
+
+
+def digest(path):
+    return hashlib.sha256(path.read_bytes()).hexdigest()
+
+
+count = args.source_root / "llvm/unittests/ADT/CountCopyAndMove.h"
+sframe = args.source_root / "llvm/include/llvm/Object/SFrameParser.h"
+features = {"count_copy_and_move": count.exists(), "sframe": sframe.exists(),
+            "construction_counters": count.exists() and "DefaultConstructions" in count.read_text()}
+patches = [fixture.parent.parent / "initialize-iterator-and-resource-state.patch"]
+if features["count_copy_and_move"]:
+    patches.append(fixture.parent.parent / "initialize-count-copy-and-move.patch")
+if features["sframe"]:
+    patches.append(fixture.parent.parent / "initialize-sframe-cache.patch")
+files = ["llvm/include/llvm/ADT/iterator.h",
+         "llvm/unittests/ExecutionEngine/Orc/ResourceTrackerTest.cpp",
+         "llvm/unittests/ADT/FunctionExtrasTest.cpp",
+         "llvm/unittests/ADT/IteratorTest.cpp"]
+if features["count_copy_and_move"]:
+    files.append("llvm/unittests/ADT/CountCopyAndMove.h")
+if features["sframe"]:
+    files += ["llvm/include/llvm/Object/SFrameParser.h",
+              "llvm/lib/Object/SFrameParser.cpp", "llvm/lib/Object/Error.cpp"]
+evidence = {"source_root": str(args.source_root), "llvm_config": str(args.llvm_config),
+            "patches": {p.name: digest(p) for p in patches},
+            "fixture_sha256": digest(fixture.with_suffix(".cpp")),
+            "runner_sha256": digest(fixture), "features": features,
+            "unpatched": args.unpatched, "source_sha256": {}, "commands": []}
+for relative in files:
+    src, dest = args.source_root / relative, overlay / relative
+    dest.parent.mkdir(parents=True, exist_ok=True)
+    shutil.copyfile(src, dest)
+    evidence["source_sha256"][relative] = digest(src)
+
+
+def run(name, command, **kwargs):
+    command = [str(arg) for arg in command]
+    result = subprocess.run(command, env=environment, text=True,
+                            errors="backslashreplace", capture_output=True, **kwargs)
+    log = result.stdout + result.stderr
+    (args.output / f"{name}.log").write_text(log)
+    evidence["commands"].append({"name": name, "argv": command,
+                                 "status": result.returncode,
+                                 "uninitialized_warnings": log.count("[-Wuninitialized]")
+                                 + log.count("[-Wmaybe-uninitialized]")})
+    (args.output / "results.json").write_text(json.dumps(evidence, indent=2) + "\n")
+    if result.returncode:
+        raise SystemExit(f"{name} failed; see {args.output / (name + '.log')}")
+    return result.stdout.strip()
+
+
+if not args.unpatched:
+    for patch in patches:
+        run(patch.stem, ["patch", "--fuzz=0", "-p1", "-i", patch], cwd=overlay / "llvm")
+
+# llvm-config resolves split dev/lib outputs as well as Triton's single output.
+include_dir = run("includedir", [args.llvm_config, "--includedir"])
+lib_dir = run("libdir", [args.llvm_config, "--libdir"])
+has_rtti = run("has-rtti", [args.llvm_config, "--has-rtti"])
+includes = [overlay / "llvm/include", Path(include_dir),
+            overlay / "llvm/unittests/ADT", args.source_root / "llvm/unittests/ADT",
+            args.source_root / "llvm/unittests/ExecutionEngine/Orc",
+            args.source_root / "third-party/unittest/googletest/include",
+            args.source_root / "third-party/unittest/googlemock/include"]
+common = [args.cxx, "-std=c++17", "-O2", "-Wall", "-Wextra", "-Wuninitialized"]
+if has_rtti == "NO":
+    common += ["-fno-rtti"]
+common += ["-I" + str(path) for path in includes]
+for name, enabled in features.items():
+    common.append(f"-DHAVE_{name.upper()}={int(enabled)}")
+units = [("resource-tracker", "llvm/unittests/ExecutionEngine/Orc/ResourceTrackerTest.cpp"),
+         ("function-extras", "llvm/unittests/ADT/FunctionExtrasTest.cpp"),
+         ("iterator", "llvm/unittests/ADT/IteratorTest.cpp")]
+if features["sframe"]:
+    units += [("sframe", "llvm/lib/Object/SFrameParser.cpp"),
+              ("object-error", "llvm/lib/Object/Error.cpp")]
+for name, relative in units:
+    run(name, [*common, "-DNDEBUG", "-c", overlay / relative,
+               "-o", args.output / f"{name}.o"])
+
+executable = args.output / "initialization"
+link = []
+if features["sframe"]:
+    link += [args.output / "sframe.o", args.output / "object-error.o"]
+link += ["-L" + lib_dir, "-Wl,-rpath," + lib_dir, "-lLLVMSupport"]
+run("compile-runtime", [*common, fixture.with_suffix(".cpp"), *link, "-o", executable])
+run("runtime", [executable])
+print(json.dumps(evidence, indent=2))
