From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] llvmPackages.llvm-libgcc: fix build under pkgsLLVM
Date: Mon, 15 Sep 2025 05:03:03 +0000
Message-ID: <443065.patch.d8a8c77afdc2@nixpkgs.nixlore.dev>
In-Reply-To: <443065@nixpkgs.nixlore.dev>
References: <443065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443065/commits/d8a8c77afdc23db1a54ec5c1b8890feefa87fb9a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use clangWithLibcAndBasicRt (the same bootstrap compiler libunwind uses)
instead of libcxxClang.  This breaks the circular dependency where
llvm-libgcc needs a compiler that doesn't already depend on libgcc.

Additionally:
- Skip CMake's compiler link test with CMAKE_*_COMPILER_WORKS, since the
  bootstrap compiler cannot link executables without the libgcc_s we are
  building.
- Disable sanitizer/profiler/xray/fuzzer builds, which need C++ headers
  unavailable at this bootstrap stage.  The full compiler-rt with
  sanitizers is built separately as compiler-rt-libc.
---
 .../development/compilers/llvm/common/default.nix |  8 +++-----
 .../compilers/llvm/common/llvm-libgcc/default.nix | 15 +++++++++++++++
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 85e4f916b05d..3e431456b6fb 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -468,11 +468,9 @@ makeScopeWithSplicing' {
       };
 
       llvm-libgcc = callPackage ./llvm-libgcc {
-        stdenv = overrideCC stdenv (
-          buildLlvmPackages.libcxxClang.override {
-            bintools = buildLlvmPackages.bintools;
-          }
-        );
+        # Use the same bootstrap compiler as libunwind — has libc and
+        # compiler-rt crt files, but no libunwind/libgcc dependency.
+        stdenv = overrideCC stdenv buildLlvmPackages.clangWithLibcAndBasicRt;
       };
 
       openmp = callPackage ./openmp { };
diff --git a/pkgs/development/compilers/llvm/common/llvm-libgcc/default.nix b/pkgs/development/compilers/llvm/common/llvm-libgcc/default.nix
index affbf2edb668..0f450d8fef3e 100644
--- a/pkgs/development/compilers/llvm/common/llvm-libgcc/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm-libgcc/default.nix
@@ -35,6 +35,21 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "LLVM_LIBGCC_EXPLICIT_OPT_IN" true)
     (lib.cmakeBool "COMPILER_RT_USE_LLVM_UNWINDER" stdenv.hostPlatform.useLLVM)
+    # Skip CMake's compiler link test — the bootstrap compiler may not be
+    # able to link executables yet (no libgcc_s), which is what we're building.
+    (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
+    (lib.cmakeBool "CMAKE_CXX_COMPILER_WORKS" true)
+    (lib.cmakeBool "CMAKE_ASM_COMPILER_WORKS" true)
+    # Only build builtins — sanitizers need C++ headers (libc++) which are
+    # not available at this bootstrap stage.  The full compiler-rt with
+    # sanitizers is built separately as compiler-rt-libc.
+    (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
   ];
 
   outputs = [
