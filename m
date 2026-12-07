From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: use dynamic linking
Date: Mon, 07 Dec 2026 04:04:50 +0000
Message-ID: <598590.patch.f1b39a1a1029@nixpkgs.nixlore.dev>
In-Reply-To: <598590@nixpkgs.nixlore.dev>
References: <598590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598590/commits/f1b39a1a102958faacbd6fd7ca3ceffe37847549
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../intel-llvm/native-cpu-option-names.patch  | 38 +++++++++++++++++++
 pkgs/by-name/in/intel-llvm/package.nix        | 24 +++++++++---
 pkgs/by-name/in/intel-llvm/unwrapped.nix      | 24 +++++++++---
 3 files changed, 74 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/in/intel-llvm/native-cpu-option-names.patch

diff --git a/pkgs/by-name/in/intel-llvm/native-cpu-option-names.patch b/pkgs/by-name/in/intel-llvm/native-cpu-option-names.patch
new file mode 100644
index 000000000000..1a28737fedbf
--- /dev/null
+++ b/pkgs/by-name/in/intel-llvm/native-cpu-option-names.patch
@@ -0,0 +1,38 @@
+diff --git a/llvm/lib/SYCLNativeCPUUtils/compiler_passes/compiler_pipeline/include/compiler/utils/pass_machinery.h b/llvm/lib/SYCLNativeCPUUtils/compiler_passes/compiler_pipeline/include/compiler/utils/pass_machinery.h
+index 671cc9baf..0a3c4733e 100644
+--- a/llvm/lib/SYCLNativeCPUUtils/compiler_passes/compiler_pipeline/include/compiler/utils/pass_machinery.h
++++ b/llvm/lib/SYCLNativeCPUUtils/compiler_passes/compiler_pipeline/include/compiler/utils/pass_machinery.h
+@@ -34,8 +34,6 @@ class TargetMachine;
+ 
+ namespace compiler {
+ namespace utils {
+-extern bool VerifyEachIsEnabled;
+-
+ /// @brief Mirror's LLVM's DebugLogging options in its `opt` tool. Clang has
+ /// a boolean on/off version.
+ enum class DebugLogging { None, Normal, Verbose, Quiet };
+diff --git a/llvm/lib/SYCLNativeCPUUtils/compiler_passes/compiler_pipeline/source/pass_machinery.cpp b/llvm/lib/SYCLNativeCPUUtils/compiler_passes/compiler_pipeline/source/pass_machinery.cpp
+index c9d66624d..113617682 100644
+--- a/llvm/lib/SYCLNativeCPUUtils/compiler_passes/compiler_pipeline/source/pass_machinery.cpp
++++ b/llvm/lib/SYCLNativeCPUUtils/compiler_passes/compiler_pipeline/source/pass_machinery.cpp
+@@ -50,7 +50,7 @@ namespace utils {
+ // `debug-pass-manager` form.
+ DebugLogging DebugPasses;
+ static cl::opt<DebugLogging, true> DebugPM(
+-    "debug-pass-manager", cl::location(DebugPasses), cl::Hidden,
++    "vecz-debug-pass-manager", cl::location(DebugPasses), cl::Hidden,
+     cl::ValueOptional, cl::desc("Print pass management debugging information"),
+     cl::init(DebugLogging::None),
+     cl::values(
+@@ -61,11 +61,6 @@ static cl::opt<DebugLogging, true> DebugPM(
+             DebugLogging::Verbose, "verbose",
+             "Print extra information about adaptors and pass managers")));
+ 
+-bool VerifyEachIsEnabled;
+-static cl::opt<bool, true> VerifyEach("verify-each",
+-                                      cl::location(VerifyEachIsEnabled),
+-                                      cl::desc("Verify after each transform"));
+-
+ PassMachinery::PassMachinery(LLVMContext &Ctx, TargetMachine *TM,
+                              bool VerifyEach, DebugLogging debugLogLevel)
+     : TM(TM) {
diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
index 7820fb6a82a8..5b77959d2f35 100644
--- a/pkgs/by-name/in/intel-llvm/package.nix
+++ b/pkgs/by-name/in/intel-llvm/package.nix
@@ -6,6 +6,8 @@
   overrideCC,
   lib,
   fetchFromGitHub,
+  fetchpatch,
+  applyPatches,
   writeShellApplication,
   nix,
   nix-update,
@@ -63,12 +65,22 @@ let
     # as some packages check for this date to decide what features the compiler supports.
     commitDate = "20261014";
 
-    vc-intrinsics-src = fetchFromGitHub {
-      owner = "intel";
-      repo = "vc-intrinsics";
-      # See LLVMGenXIntrinsics_GIT_TAG in llvm/lib/SYCLLowerIR/CMakeLists.txt
-      rev = "4fc83e12979096db72c129bd432238d5ca397e4d";
-      hash = "sha256-2vPGb2phD351DNADFA/oRdnylxc0DBEq2YLk6cszu10=";
+    vc-intrinsics-src = applyPatches {
+      src = fetchFromGitHub {
+        owner = "intel";
+        repo = "vc-intrinsics";
+        # See LLVMGenXIntrinsics_GIT_TAG in llvm/lib/SYCLLowerIR/CMakeLists.txt
+        rev = "4fc83e12979096db72c129bd432238d5ca397e4d";
+        hash = "sha256-2vPGb2phD351DNADFA/oRdnylxc0DBEq2YLk6cszu10=";
+      };
+      patches = [
+        # Breaks a CMake dependency cycle with LLVM_LINK_LLVM_DYLIB.
+        # Remove once intel-llvm pins vc-intrinsics 0c3296b or later.
+        (fetchpatch {
+          url = "https://github.com/intel/vc-intrinsics/commit/0c3296b5fe7ab5a8392197478d0bbd35649dc924.patch";
+          hash = "sha256-DUrpV+rnyn2RoonGcVryzvhqVm7Mp35CpcjTwQpgaGo=";
+        })
+      ];
     };
 
     # ===============================
diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index 6c7164ca1184..9fbc611733c0 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -174,6 +174,23 @@ stdenv.mkDerivation (finalAttrs: {
     # emhash >= 1.2.0 installs its headers under include/emhash/.
     # Upstream PR: https://github.com/intel/llvm/pull/23801
     ./emhash-include-prefix.patch
+
+    # Backport of fixes for LLVM_LINK_LLVM_DYLIB
+    # https://github.com/intel/llvm/pull/23052
+    (fetchpatch {
+      url = "https://github.com/intel/llvm/commit/ceeda068cbdaf3f15bebcf1c8bbdba6a9ba21e94.patch";
+      # This file has merge conflicts, but we don't actually need the changes this commit makes
+      # (it just bumps the vc-intrinsics tag, we vendor the relevant patch above)
+      excludes = [ "llvm/lib/SYCLLowerIR/CMakeLists.txt" ];
+      hash = "sha256-xekMS4dvCoiN9dKl/h52AL1ODU3bWLXpYr1BySwFM6w=";
+    })
+    # https://github.com/intel/llvm/pull/23439
+    (fetchpatch {
+      url = "https://github.com/intel/llvm/commit/fbccb466cc122c294a6c746dcf0d37e45ff70f3c.patch";
+      hash = "sha256-IkPgj9SRlk4LXFZUaETb78JAlhuuqtyfblE0DpGyeDg=";
+    })
+    # See https://github.com/intel/llvm/issues/19060#issuecomment-7450049529
+    ./native-cpu-option-names.patch
   ];
 
   postPatch = ''
@@ -229,6 +246,7 @@ stdenv.mkDerivation (finalAttrs: {
         -t Release \
         --docs \
         --cmake-gen Ninja \
+        --llvm-link-dylib \
         ${lib.optionalString cudaSupport "--cuda"} \
         ${lib.optionalString rocmSupport "--hip"} \
         ${lib.optionalString nativeCpuSupport "--native_cpu"} \
@@ -265,12 +283,6 @@ stdenv.mkDerivation (finalAttrs: {
     # aborts on "LLVM_ENABLE_LLD and LLVM_USE_LINKER can't be set at the same time".
     (lib.cmakeFeature "LLVM_USE_LINKER" "lld")
 
-    # Intels LLVM fork does not support building shared libraries,
-    # see https://github.com/intel/llvm/issues/19060
-    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
-    (lib.cmakeBool "LLVM_LINK_LLVM_DYLIB" false)
-    (lib.cmakeBool "LLVM_BUILD_LLVM_DYLIB" false)
-
     # See https://github.com/intel/llvm/issues/19692
     (lib.cmakeFeature "SYCL_COMPILER_VERSION" commitDate)
 
