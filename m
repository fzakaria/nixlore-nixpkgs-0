From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/36] rocmPackages.llvm: 7.2.4 -> 10.1.0, build LLVM 24 on the llvmPackages_23 base
Date: Wed, 14 Oct 2026 04:43:50 +0000
Message-ID: <573885.patch.72f4d36e426f@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/72f4d36e426f6cad3611635a0d49815b98dde97f
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm 10.1's llvm-project fork is LLVM 24 (LLVMVersion.cmake:
LLVM_VERSION_MAJOR 24), sourced from the therock-10.1 tag. nixpkgs has no
released llvmPackages_24, and the 24.0.0-git snapshot (llvmPackages_git) is
an alias reserved for testing whose package-set splice resolves through
that alias, so it cannot be evaluated with allowAliases = false (as CI
does). Keep the released llvmPackages_23 as the base: it only supplies the
shared compilers/llvm/common packaging and the bootstrap clang/bintools,
while rocmLlvmVersion = "24.0.0-rocm" selects the LLVM 24 patch set for
ROCm's own source. LTO is off, so the base's bitcode version is moot.

Toolchain changes for the LLVM 22 -> 24 jump:
- Drop the LLVM 22 backports (select-ptr-combine, arm64e_x1 bridge, v64i8
  VBMI shuffle, scan-build-py option): all upstream in LLVM 24.
- Drop the CompressedOffloadBundle::decompress postPatch and the EmissaryIds
  postUnpack symlink: ROCm 10.1 uses the raw_ostream* decompress form and
  removed CGEmitEmissaryExec.cpp/EmissaryIds.h (llvm#175265).
- Replace the GZGavinZhao GetBundleIDsInFile fetchpatch (no longer applies)
  with a locally rebased clang-add-getbundleidsinfile.diff; it adds the
  set-returning OffloadBundler::GetBundleIDsInFile the comgr ISA-compat
  patch calls.
- Drop clang-log-jobs.diff: LLVM 24 rewrote Compilation::ExecuteJobs around
  parallel offload job groups, so the patched loop no longer exists; it was
  cosmetic CI-progress logging.
- Put zstd's lib dir on the toolchain default link path: LLVM 24's
  clang-linker-wrapper links libzstd when combining compressed offload images
  (--offload-compress defaults on).
- Rebase rocm-device-libs' cmake.patch and guard rocm-comgr's EnvLLVMPath
  substitution against a null default.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../llvm/clang-add-getbundleidsinfile.diff    |  75 +++++++
 .../rocm-modules/llvm/clang-log-jobs.diff     |  40 ----
 .../development/rocm-modules/llvm/default.nix | 200 ++++--------------
 .../rocm-modules/rocm-device-libs/cmake.patch |  21 +-
 4 files changed, 125 insertions(+), 211 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/llvm/clang-add-getbundleidsinfile.diff
 delete mode 100644 pkgs/development/rocm-modules/llvm/clang-log-jobs.diff

diff --git a/pkgs/development/rocm-modules/llvm/clang-add-getbundleidsinfile.diff b/pkgs/development/rocm-modules/llvm/clang-add-getbundleidsinfile.diff
new file mode 100644
index 000000000000..ea6c9193ef34
--- /dev/null
+++ b/pkgs/development/rocm-modules/llvm/clang-add-getbundleidsinfile.diff
@@ -0,0 +1,75 @@
+--- a/include/clang/Driver/OffloadBundler.h	2026-10-07 22:36:18.030705685 -0700
++++ b/include/clang/Driver/OffloadBundler.h	2026-10-07 22:36:50.353394217 -0700
+@@ -23,6 +23,7 @@
+ #include "llvm/TargetParser/Triple.h"
+ #include <llvm/Support/MemoryBuffer.h>
+ #include <string>
++#include <set>
+ 
+ namespace clang {
+ 
+@@ -64,6 +65,13 @@
+   ListBundleIDsInFile(llvm::StringRef InputFileName,
+                       const OffloadBundlerConfig &BundlerConfig);
+ 
++  // Collect available bundle IDs into a std::set. Return true if an error was
++  // found.
++  static llvm::Error
++  GetBundleIDsInFile(llvm::StringRef InputFileName,
++                     const OffloadBundlerConfig &BundlerConfig,
++                     std::set<std::string> &BundleIds);
++
+   llvm::Error BundleFiles();
+   llvm::Error UnbundleFiles();
+   llvm::Error UnbundleArchive();
+--- a/lib/Driver/OffloadBundler.cpp	2026-10-07 22:36:18.033306744 -0700
++++ b/lib/Driver/OffloadBundler.cpp	2026-10-07 22:36:50.372606013 -0700
+@@ -1087,6 +1087,48 @@
+   return Error::success();
+ }
+ 
++// Collect available bundle IDs into a std::set. Return true if an error was
++// found.
++Error OffloadBundler::GetBundleIDsInFile(StringRef InputFileName,
++                                         const OffloadBundlerConfig &BundlerConfig,
++                                         std::set<std::string> &BundleIDs) {
++  // Open Input file.
++  ErrorOr<std::unique_ptr<MemoryBuffer>> CodeOrErr =
++      MemoryBuffer::getFileOrSTDIN(InputFileName);
++  if (std::error_code EC = CodeOrErr.getError())
++    return createFileError(InputFileName, EC);
++
++  // Decompress the input if necessary.
++  Expected<std::unique_ptr<MemoryBuffer>> DecompressedBufferOrErr =
++      CompressedOffloadBundle::decompress(
++          **CodeOrErr, BundlerConfig.Verbose ? &llvm::errs() : nullptr);
++  if (!DecompressedBufferOrErr)
++    return createStringError(
++        inconvertibleErrorCode(),
++        "Failed to decompress input: " +
++            llvm::toString(DecompressedBufferOrErr.takeError()));
++
++  MemoryBuffer &DecompressedInput = **DecompressedBufferOrErr;
++
++  // Select the right files handler.
++  Expected<std::unique_ptr<FileHandler>> FileHandlerOrErr =
++      CreateFileHandler(DecompressedInput, BundlerConfig);
++  if (!FileHandlerOrErr)
++    return FileHandlerOrErr.takeError();
++
++  std::unique_ptr<FileHandler> &FH = *FileHandlerOrErr;
++  assert(FH);
++
++  std::set<StringRef> BundleIDsRefs;
++  if (auto Error = FH->getBundleIDs(DecompressedInput, BundleIDsRefs))
++    return Error;
++
++  for (auto bundle_id : BundleIDsRefs)
++    BundleIDs.insert(bundle_id.str());
++
++  return Error::success();
++}
++
+ /// @brief Checks if a code object \p CodeObjectInfo is compatible with a given
+ /// target \p TargetInfo.
+ /// @link https://clang.llvm.org/docs/ClangOffloadBundler.html#bundle-entry-id
diff --git a/pkgs/development/rocm-modules/llvm/clang-log-jobs.diff b/pkgs/development/rocm-modules/llvm/clang-log-jobs.diff
deleted file mode 100644
index 3a3a712c8bba..000000000000
--- a/pkgs/development/rocm-modules/llvm/clang-log-jobs.diff
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/clang/lib/Driver/Compilation.cpp b/clang/lib/Driver/Compilation.cpp
-index 06f5e7e7e335..8407d664886a 100644
---- a/lib/Driver/Compilation.cpp
-+++ b/lib/Driver/Compilation.cpp
-@@ -340,6 +340,9 @@ private:
- void Compilation::ExecuteJobs(const JobList &Jobs,
-                               FailingCommandList &FailingCommands,
-                               bool LogOnly) const {
-+  // If >1 job, log as each job finishes so can see progress while building many offloads
-+  const bool logJobs = Jobs.size() > 1;
-+  auto start_time = std::chrono::steady_clock::now();
-   // According to UNIX standard, driver need to continue compiling all the
-   // inputs on the command line even one of them failed.
-   // In all but CLMode, execute all the jobs unless the necessary inputs for the
-@@ -364,11 +367,25 @@ void Compilation::ExecuteJobs(const JobList &Jobs,
- 
-     JS.setJobState(Next, JobScheduler::JS_RUN);
-     auto Work = [&, Next]() {
-+      auto job_start_time = std::chrono::steady_clock::now();
-       const Command *FailingCommand = nullptr;
-       if (int Res = ExecuteCommand(*Next, FailingCommand, LogOnly)) {
-         FailingCommands.push_back(std::make_pair(Res, FailingCommand));
-         JS.setJobState(Next, JobScheduler::JS_FAIL);
-       } else {
-+        if (logJobs && Next) {
-+          auto now = std::chrono::steady_clock::now();
-+          auto job_duration = std::chrono::duration_cast<std::chrono::seconds>(now - job_start_time).count();
-+          auto duration = std::chrono::duration_cast<std::chrono::seconds>(now - start_time).count();
-+          if (duration > 10 && job_duration > 0) {
-+            if (Next->getOutputFilenames().empty())
-+              if (Next->getExecutable()) llvm::errs() << "Job completed: " << Next->getExecutable() << "\n";
-+              else (llvm::errs() << "Job completed: "), Next->Print(llvm::errs(), "\n", true);
-+            else
-+              llvm::errs() << "Job completed: " << Next->getOutputFilenames().front().c_str() << "\n";
-+          }
-+        }
-+
-         JS.setJobState(Next, JobScheduler::JS_DONE);
-       }
-     };
diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix
index 4fbb9fb0d1c9..7034ea8faf1e 100644
--- a/pkgs/development/rocm-modules/llvm/default.nix
+++ b/pkgs/development/rocm-modules/llvm/default.nix
@@ -1,8 +1,15 @@
 {
   lib,
   stdenv,
-  # LLVM version closest to ROCm fork to override
-  llvmPackages_22,
+  # Nixpkgs LLVM package set used as the base to override. ROCm therock-10.1's
+  # llvm-project is LLVM 24 and nixpkgs has no released llvmPackages_24. The base
+  # only supplies the shared packaging in compilers/llvm/common plus the bootstrap
+  # compiler and bintools: ROCm's LLVM is built from ROCm's own source below with
+  # `version = rocmLlvmVersion`, which selects the LLVM 24 patch set. The
+  # 24.0.0-git snapshot (`llvmPackages_git`) is not usable here: it is an alias
+  # reserved for testing, and its package-set splice points at that alias, so it
+  # cannot be evaluated with `allowAliases = false` (as nixpkgs CI does).
+  llvmPackages_23,
   overrideCC,
   lndir,
   rocm-device-libs,
@@ -16,14 +23,13 @@
   libffi,
   libxml2,
   removeReferencesTo,
-  fetchpatch,
   # Build compilers and stdenv suitable for profiling
   # leaving compressed line tables (-g1 -gz) unstripped
   # TODO: Should also apply to downstream packages which use rocmClangStdenv?
   profilableStdenv ? false,
   # FIXME: proper two-stage bootstrap & PGO/BOLT/LTO
-  # LTO currently disabled due to llvm 22 vs 22.1 bitcode mismatch between
-  # llvmPackages_22 (22.1) and ROCm LLVM (22.0). Uses new bitcode attr
+  # LTO currently disabled due to bitcode mismatch between the nixpkgs
+  # llvmPackages_23 and ROCm LLVM (24.0.0git). Uses new bitcode attr
   # 105 nocreateundeforpoison fails to link hipify.
   # Whether to use LTO when building the ROCm toolchain
   # Slows down this toolchain's build, for typical ROCm usecase
@@ -36,12 +42,14 @@
 }:
 
 let
-  version = "7.2.4";
+  version = "10.1.0";
+  # ROCm/TheRock two-component tag (therock-<major>.<minor>) for all monorepo/llvm sources
+  srcTag = "therock-${lib.versions.majorMinor version}";
   # major version of this should be the clang version ROCm forked from
-  rocmLlvmVersion = "22.0.0-rocm";
-  # llvmPackages_base version should match rocmLlvmVersion
-  # so libllvm's bitcode is compatible with the built toolchain
-  llvmPackages_base = llvmPackages_22;
+  rocmLlvmVersion = "24.0.0-rocm";
+  # The base's own libllvm is used only to bootstrap (LTO is off, see withLto),
+  # so a released base one major behind ROCm's LLVM is fine.
+  llvmPackages_base = llvmPackages_23;
   llvmPackagesNoBintools = llvmPackages_base.override {
     bootBintools = null;
     bootBintoolsNoLibc = null;
@@ -117,18 +125,17 @@ let
   llvmSrc = fetchFromGitHub {
     owner = "ROCm";
     repo = "llvm-project";
-    tag = "rocm-${version}";
-    hash = "sha256-TwFvQimbax2E37ZC/52lNkHXCgyBNfSGDBaqmas2x/s=";
+    tag = srcTag;
+    hash = "sha256-WkgJF0D4XsrWKbJO+vKow9CrNIKL/PqOXRwrB3ECsQE=";
   };
   llvmMajorVersion = lib.versions.major rocmLlvmVersion;
   # An llvmPackages (pkgs/development/compilers/llvm/) built from ROCm LLVM's source tree
   llvmPackagesRocm = llvmPackages_base.override (_old: {
     stdenv = stdenvToBuildRocmLlvm;
 
-    # not setting gitRelease = because that causes patch selection logic to use git patches
-    # ROCm LLVM is closer to 20 official
-    # gitRelease = {}; officialRelease = null;
-    officialRelease = { }; # Set but empty because we're overriding everything from it.
+    # Keep the official (not git) patch-selection path: ROCm LLVM tracks official
+    # releases closely. Set but empty because we're overriding everything from it.
+    officialRelease = { };
     # this version determines which patches are applied
     version = rocmLlvmVersion;
     src = llvmSrc;
@@ -212,8 +219,19 @@ let
 
         # Clang config file: redirect resource dir to the sysroot (where compiler-rt
         # lives) and set GCC install prefix for header/library search
+        #
+        # LLVM 24's clang-linker-wrapper links libzstd when it combines offloaded
+        # device images with compression (--offload-compress is on by default here,
+        # and rocBLAS/CK/etc. also request it via BUILD_OFFLOAD_COMPRESS). Nothing
+        # else puts -lzstd on the unwrapped toolchain's link path, so e.g. rocm-cmake's
+        # `rocm_check_target_ids` HIP probe (`clang++ -xhip --offload-arch=... --hip-link`)
+        # fails with "clang-linker-wrapper: error: unable to find library -lzstd".
+        # Put zstd's lib dir on the toolchain's default link path so every
+        # rocmClangStdenv consumer finds it, matching the zstd the toolchain's own
+        # LLVM was linked against.
         cat > $out/bin/${stdenv.hostPlatform.config}.cfg <<CFG
         -resource-dir=$out/lib/clang/${llvmMajorVersion}
+        -L${zstd.out}/lib
         ${lib.optionalString (!withLibcxx) "--gcc-toolchain=${gcc-prefix}"}
         CFG
 
@@ -253,13 +271,13 @@ let
     # error: '__COUNTER__' is a C2y extension [-Werror,-Wc2y-extensions]
     (lib.cmakeBool "LLVM_INCLUDE_BENCHMARKS" false)
     # LLVM tries to call git to embed VCS info if FORCE_VC_ aren't set
-    (lib.cmakeFeature "LLVM_FORCE_VC_REVISION" "rocm-${version}")
+    (lib.cmakeFeature "LLVM_FORCE_VC_REVISION" srcTag)
     (lib.cmakeFeature "LLVM_FORCE_VC_REPOSITORY" "https://github.com/ROCm/llvm-project")
     (lib.cmakeFeature "LLVM_VERSION_SUFFIX" "")
     (lib.cmakeBool "LLVM_ENABLE_LIBCXX" withLibcxx)
     (lib.cmakeFeature "CLANG_DEFAULT_CXX_STDLIB" (if withLibcxx then "libc++" else "libstdc++"))
     (lib.cmakeFeature "CLANG_VENDOR" "nixpkgs-AMD")
-    (lib.cmakeFeature "CLANG_REPOSITORY_STRING" "https://github.com/ROCm/llvm-project/tree/rocm-${version}")
+    (lib.cmakeFeature "CLANG_REPOSITORY_STRING" "https://github.com/ROCm/llvm-project/tree/${srcTag}")
   ]
   ++ lib.optionals withLibcxx [
     (lib.cmakeFeature "CLANG_DEFAULT_RTLIB" "compiler-rt")
@@ -293,82 +311,8 @@ let
 in
 overrideLlvmPackagesRocm (s: {
   libllvm = (s.prev.libllvm.override { }).overrideAttrs (old: {
-    patches = [
-      # Backport select ptr combine fixes so our LLVM 22 sdag fix backport can apply
-      (fetchpatch {
-        name = "amdgpu-add-baseline-load-select-ptr-combine-test.patch";
-        url = "https://github.com/llvm/llvm-project/commit/ac27b2455ad7c89cc1f928de7beb05933a035031.patch";
-        relative = "llvm";
-        hash = "sha256-1mine1h/oqnn2tKDYW4FntyZXu/foyifrKGkqKOHrPg=";
-      })
-      (fetchpatch {
-        name = "amdgpu-fix-treating-divergent-loads-as-uniform.patch";
-        url = "https://github.com/llvm/llvm-project/commit/d3c3c6bab5df051d9db12ea96add2211df9d81be.patch";
-        relative = "llvm";
-        hash = "sha256-9VB77d4d+nwX8s+JBq1PXmbmqT7oD6lRC0uDIrTgjjo=";
-      })
-      (fetchpatch {
-        name = "dag-allow-select-ptr-combine-for-non-0-address-spaces.patch";
-        url = "https://github.com/llvm/llvm-project/commit/0e1cb2de90aafa1d5dbd46fc9e6c4e743700fa8b.patch";
-        relative = "llvm";
-        hash = "sha256-6Pj3pRESaho60YhXWwaQxEKteSuziZseeT4FbZqZANk=";
-      })
-    ]
-    # https://github.com/NixOS/nixpkgs/pull/564039 introduces minimal-arm64e_x1-support.patch that depends on llvm 22.1.0
-    # Patches to clang, compiler-rt-libc, and these patches bridge the gap between llvm 22.0.0 and ~22.1.8
-    # arm64e_x1: Can be removed when upgrading to rocm 10
-    ++ [
-      (fetchpatch {
-        name = "wasm-add-wasm32-linux-muslwali-target.patch";
-        url = "https://github.com/llvm/llvm-project/commit/7e7c923b5890e62f4b5920c2f8a2e51f586a186c.patch";
-        relative = "llvm";
-        hash = "sha256-KbM7M4osxaaxkn5UN+csNm+aKvaWgJ0KQnKHHpI+Qxo=";
-      })
-      (fetchpatch {
-        name = "adt-allow-arbitrary-number-of-cases-in-stringswitch.patch";
-        url = "https://github.com/llvm/llvm-project/commit/8642762ac356f0b8432b78d7a32c1f5213e494b3.patch";
-        relative = "llvm";
-        hash = "sha256-aQBmMSJ+aunE7HLpfIizBH7Be1kmcN6nxUk2sV9d3Qo=";
-      })
-      (fetchpatch {
-        name = "adt-migrate-stringswitch-cases-to-new-overload.patch";
-        url = "https://github.com/llvm/llvm-project/commit/2ed7baafc3bf5b4321e3f77dfb1ce291e62bcadc.patch";
-        relative = "llvm";
-        hash = "sha256-cV9POhuJFCnjCdPL6Lym2cmKLeW/2k34N2rwauxU7MA=";
-      })
-      (fetchpatch {
-        name = "lfi-introduce-aarch64-lfi-target.patch";
-        url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
-        relative = "llvm";
-        hash = "sha256-yxvmZg3BTlIrNeer90cYnF7yuRyraeVg1nbiaRVr+zc=";
-      })
-    ]
-    ++ old.patches
-    ++ [
+    patches = old.patches ++ [
       ./perf-increase-namestring-size.patch
-      # v64i8 shuffle lowering inf loop on VBMI targets, hangs whisper-cpp etc
-      # https://github.com/NixOS/nixpkgs/issues/497745
-      (fetchpatch {
-        # https://github.com/llvm/llvm-project/pull/182832
-        name = "llvm-x86-v64i8-add-test-coverage.patch";
-        url = "https://github.com/llvm/llvm-project/commit/0e3a96d0ec01e3575674d72c4e23bf98affdca28.patch";
-        relative = "llvm";
-        hash = "sha256-qhRkB8Fjz/fNacuGv1OFkiTNOQ0/QQ9p4pLFudwrTzM=";
-      })
-      (fetchpatch {
-        # https://github.com/llvm/llvm-project/pull/182852
-        name = "llvm-x86-v64i8-prefer-vpermv3-on-vbmi.patch";
-        url = "https://github.com/llvm/llvm-project/commit/8f5880d3ae4e5dfc748985d90e5413671028aa3e.patch";
-        relative = "llvm";
-        hash = "sha256-4DU6gu/1+iQpzvVYBlTTUKtw77QSRyTja4hdel4D5Cw=";
-      })
-      (fetchpatch {
-        # https://github.com/llvm/llvm-project/pull/183109
-        name = "llvm-x86-v64i8-skip-repeated-mask-lane-permute-on-vbmi.patch";
-        url = "https://github.com/llvm/llvm-project/commit/1b9fea021840f17c41ea980300d0fc45e7285909.patch";
-        relative = "llvm";
-        hash = "sha256-9Akm78QQr8BIMrVWwDG3poWS1HuQ0hpIQWfke3oADgg=";
-      })
       # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
       # it was reverted as it's a pessimization for non-GPU archs, but this compiler
       # is used mostly for amdgpu
@@ -428,64 +372,18 @@ overrideLlvmPackagesRocm (s: {
         passthru = old.passthru // {
           inherit gcc-prefix;
         };
-        patches = [
-          (fetchpatch {
-            # [clang][cmake] Add option to control scan-build-py installation (#172727)
-            name = "clang-scan-build-py-configurable.patch";
-            url = "https://github.com/llvm/llvm-project/commit/f5759eeb63a3a5ce7d555c13c3126cea84e0c7b1.patch";
-            relative = "clang";
-            hash = "sha256-73IDPGZWKX4vny3x5FJ3/NQw8XRad9UNwfYkvQdMB4s=";
-          })
-        ]
-        # arm64e_x1: Can be removed when upgrading to rocm 10
-        ++ [
-          (fetchpatch {
-            name = "wasm-add-wasm32-linux-muslwali-target.patch";
-            url = "https://github.com/llvm/llvm-project/commit/7e7c923b5890e62f4b5920c2f8a2e51f586a186c.patch";
-            relative = "clang";
-            hash = "sha256-QGqil4rs9wFFa8J25ghWKTE8YG2+AbGG81dt5ReAw9k=";
-          })
-          (fetchpatch {
-            name = "adt-migrate-stringswitch-cases-to-new-overload.patch";
-            url = "https://github.com/llvm/llvm-project/commit/2ed7baafc3bf5b4321e3f77dfb1ce291e62bcadc.patch";
-            relative = "clang";
-            hash = "sha256-w9sS+pwawHqxGkTAWMinzF1r9ZyWMTmI119X/NdQoc8=";
-          })
-          (fetchpatch {
-            name = "lfi-introduce-aarch64-lfi-target.patch";
-            url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
-            relative = "clang";
-            hash = "sha256-CcwqLvhDAJSr3dkRDqJKe3pVD2G+w5JMgtGkUx6pUPc=";
-          })
-        ]
-        ++ old.patches
-        ++ [
+        patches = old.patches ++ [
           # Never add FHS include paths
           ./clang-bodge-ignore-systemwide-incls.diff
-          # Prevents builds timing out if a single compiler invocation is very slow but
-          # per-arch jobs are completing by ensuring there's terminal output
-          ./clang-log-jobs.diff
           ./opt-offload-compress-on-by-default.patch
           ./perf-shorten-gcclib-include-paths.patch
-          (fetchpatch {
-            # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
-            hash = "sha256-OsarDZXuJ5vAXTP4i0NBUeK/r6tQPumaqmMWkf29UtM=";
-            url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch";
-            relative = "clang";
-          })
+          # Adds a public, set-returning OffloadBundler::GetBundleIDsInFile. The
+          # rocm-comgr ISA-compat patch (comgr-isa-compat-ccob.patch) calls it, while
+          # upstream clang only has the print-only ListBundleIDsInFile. Rebased from
+          # GZGavinZhao/rocm-llvm-project c7de294b onto LLVM 24, whose
+          # ListBundleIDsInFile and CompressedOffloadBundle::decompress changed shape.
+          ./clang-add-getbundleidsinfile.diff
         ];
-        # ROCm 7.2 commits 4dda51261a6 "Replace hostexec with upstream rpc"
-        # and 2ca1509d6d2 "Put the RTL, Back!", added CGEmitEmissaryExec.cpp which
-        # includes ../../openmp/device/include/EmissaryIds.h, breaking
-        # standalone clang builds. The upstream PR llvm/llvm-project#175265
-        # ("[OpenMP] support for Emissary APIs") moves EmissaryIds.h into
-        # clang/lib/Headers/ so this should not be needed once that lands
-        # and ROCm rebases onto it.
-        postUnpack = ''
-          ${old.postUnpack or ""}
-          mkdir -p "''${sourceRoot}/openmp/device/include"
-          ln -s "${llvmSrc}/openmp/device/include/EmissaryIds.h" "''${sourceRoot}/openmp/device/include/"
-        '';
         hardeningDisable = [ "all" ];
         nativeBuildInputs = old.nativeBuildInputs ++ [
           removeReferencesTo
@@ -559,16 +457,6 @@ overrideLlvmPackagesRocm (s: {
       isGNU = false;
     };
   compiler-rt-libc = s.prev.compiler-rt-libc.overrideAttrs (old: {
-    patches = [
-      # arm64e_x1: Can be removed when upgrading to rocm 10
-      (fetchpatch {
-        name = "lfi-introduce-aarch64-lfi-target.patch";
-        url = "https://github.com/llvm/llvm-project/commit/2c05ae4b8f85927d55f862fdf61bea564e2ea944.patch";
-        relative = "compiler-rt";
-        hash = "sha256-xgvVXG+IGa9qwv60ioER6N5nC7XPRPEDHVUrQ5n9RBI=";
-      })
-    ]
-    ++ old.patches;
     meta = old.meta // llvmMeta;
   });
   compiler-rt = s.final.compiler-rt-libc;
diff --git a/pkgs/development/rocm-modules/rocm-device-libs/cmake.patch b/pkgs/development/rocm-modules/rocm-device-libs/cmake.patch
index 500ff37a9905..89160e66970e 100644
--- a/pkgs/development/rocm-modules/rocm-device-libs/cmake.patch
+++ b/pkgs/development/rocm-modules/rocm-device-libs/cmake.patch
@@ -1,8 +1,6 @@
-diff --git a/cmake/Packages.cmake b/cmake/Packages.cmake
-index 07c60eb..c736b3e 100644
---- a/cmake/Packages.cmake
-+++ b/cmake/Packages.cmake
-@@ -12,24 +12,29 @@ set_target_properties(${target} PROPERTIES
+--- a/cmake/Packages.cmake	2026-09-20 19:45:16.236395164 -0700
++++ b/cmake/Packages.cmake	2026-09-20 19:45:16.252171984 -0700
+@@ -12,21 +12,25 @@
    IMPORTED_LOCATION \"${target_path}\")")
  endforeach()
  configure_file(AMDDeviceLibsConfig.cmake.in
@@ -10,20 +8,14 @@ index 07c60eb..c736b3e 100644
 +  lib/cmake/AMDDeviceLibs/AMDDeviceLibsConfig.cmake
    @ONLY)
  
- 
- set(install_path_suffix "amdgcn/bitcode")
- 
  # Generate the install-tree package.
--# We do not know the absolute path to the intall tree until we are installed,
--# so we calculate it dynamically in AMD_DEVICE_LIBS_PREFIX_CODE and use
--# relative paths in the target imports in AMD_DEVICE_LIBS_TARGET_CODE.
+ # We do not know the absolute path to the intall tree until we are installed,
+ # so we calculate it dynamically in AMD_DEVICE_LIBS_PREFIX_CODE and use
+ # relative paths in the target imports in AMD_DEVICE_LIBS_TARGET_CODE.
 -set(AMD_DEVICE_LIBS_PREFIX_CODE "
 +if(IS_ABSOLUTE "${CMAKE_INSTALL_PREFIX}")
 +  set(AMD_DEVICE_LIBS_PREFIX_CODE "set(AMD_DEVICE_LIBS_PREFIX \"${CMAKE_INSTALL_PREFIX}\")")
 +else()
-+  # We do not know the absolute path to the install tree until we are installed,
-+  # so we calculate it dynamically in AMD_DEVICE_LIBS_PREFIX_CODE and use
-+  # relative paths in the target imports in AMD_DEVICE_LIBS_TARGET_CODE.
 +  set(AMD_DEVICE_LIBS_PREFIX_CODE "
  # Derive absolute install prefix from config file path.
  get_filename_component(AMD_DEVICE_LIBS_PREFIX \"\${CMAKE_CURRENT_LIST_FILE}\" PATH)")
@@ -37,7 +29,6 @@ index 07c60eb..c736b3e 100644
 -endforeach()
 +  endforeach()
 +endif()
-+
  set(AMD_DEVICE_LIBS_TARGET_CODE)
  foreach(target ${AMDGCN_LIB_LIST})
    get_target_property(target_name ${target} ARCHIVE_OUTPUT_NAME)
