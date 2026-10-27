From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/56] rocmPackages_10.llvm: init at 10.1 (LLVM 24)
Date: Tue, 27 Oct 2026 04:25:49 +0000
Message-ID: <579521.patch.e624da8fe040@nixpkgs.nixlore.dev>
In-Reply-To: <579521@nixpkgs.nixlore.dev>
References: <579521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579521/commits/e624da8fe0400249c6bd96dc3e48fa69525efe59
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.llvm copy from the previous commit to ROCm 10.1
and add it to the rocmPackages_10 scope.

From "rocmPackages.llvm: 7.2.4 -> 10.1.0, build LLVM 24 on the
llvmPackages_23 base":

ROCm 10.1's llvm-project fork is LLVM 24 (LLVMVersion.cmake:
LLVM_VERSION_MAJOR 24), sourced from the therock-10.1 tag. nixpkgs has
no released llvmPackages_24, and the 24.0.0-git snapshot
(llvmPackages_git) is an alias reserved for testing whose package-set
splice resolves through that alias, so it cannot be evaluated with
allowAliases = false (as CI does). Keep the released llvmPackages_23 as
the base: it only supplies the shared compilers/llvm/common packaging
and the bootstrap clang/bintools, while rocmLlvmVersion = "24.0.0-rocm"
selects the LLVM 24 patch set for ROCm's own source. LTO is off, so the
base's bitcode version is moot.

Toolchain changes for the LLVM 22 -> 24 jump:
- Drop the LLVM 22 backports (select-ptr-combine, arm64e_x1 bridge,
  v64i8 VBMI shuffle, scan-build-py option): all upstream in LLVM 24.
- Drop the CompressedOffloadBundle::decompress postPatch and the
  EmissaryIds postUnpack symlink: ROCm 10.1 uses the raw_ostream*
  decompress form and removed CGEmitEmissaryExec.cpp/EmissaryIds.h
  (llvm#175265).
- Replace the GZGavinZhao GetBundleIDsInFile fetchpatch (no longer
  applies) with a locally rebased clang-add-getbundleidsinfile.diff; it
  adds the set-returning OffloadBundler::GetBundleIDsInFile the comgr
  ISA-compat patch calls.
- Drop clang-log-jobs.diff: LLVM 24 rewrote Compilation::ExecuteJobs
  around parallel offload job groups, so the patched loop no longer
  exists; it was cosmetic CI-progress logging.
- Put zstd's lib dir on the toolchain default link path: LLVM 24's
  clang-linker-wrapper links libzstd when combining compressed offload
  images (--offload-compress defaults on).
- Rebase rocm-device-libs' cmake.patch and guard rocm-comgr's
  EnvLLVMPath substitution against a null default.
- Keep the pre-24 llvm-lit-cfg-add-libs-to-dylib-path.patch through
  patchesFn: ROCm's fork reports 24.0.0 but predates upstream's 24.x
  lit.cfg change, so the LLVM 24 version of the patch does not apply.

Revised during the split review:

Set LIBOMP_COPY_EXPORTS to FALSE for openmp: ROCm's llvm-project
defaults it to TRUE (upstream LLVM: FALSE), which copies libomp and its
generated headers into the source tree. The generic LLVM >= 23 runtimes
build of openmp (upstream PR 575569, now in master) then needs no
writable copy of the source.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  36 +++-
 .../10/llvm/clang-add-getbundleidsinfile.diff |  75 +++++++
 .../rocm-modules/10/llvm/clang-log-jobs.diff  |  40 ----
 .../rocm-modules/10/llvm/default.nix          | 195 ++++--------------
 4 files changed, 139 insertions(+), 207 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/llvm/clang-add-getbundleidsinfile.diff
 delete mode 100644 pkgs/development/rocm-modules/10/llvm/clang-log-jobs.diff

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 47b10a6e9e7f..a82d45132733 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -1,19 +1,35 @@
 {
   lib,
+  callPackage,
   newScope,
 }:
 
 let
-  outer = lib.makeScope newScope (self: {
+  outer = lib.makeScope newScope (
+    self:
+    let
+      inherit (self) llvm;
+    in
+    {
 
-    rocmUpdateScript = self.callPackage ../update.nix {
-      maxMajor = 10;
-      tagPrefixes = [
-        "rocm"
-        "therock"
-      ];
-      setName = "rocmPackages_10";
-    };
-  });
+      rocmUpdateScript = self.callPackage ../update.nix {
+        maxMajor = 10;
+        tagPrefixes = [
+          "rocm"
+          "therock"
+        ];
+        setName = "rocmPackages_10";
+      };
+
+      ## ROCm ##
+      llvm = lib.recurseIntoAttrs (
+        callPackage ./llvm/default.nix {
+          # rocm-device-libs is used for .src only
+          # otherwise would cause infinite recursion
+          inherit (self) rocm-device-libs;
+        }
+      );
+    }
+  );
 in
 outer
diff --git a/pkgs/development/rocm-modules/10/llvm/clang-add-getbundleidsinfile.diff b/pkgs/development/rocm-modules/10/llvm/clang-add-getbundleidsinfile.diff
new file mode 100644
index 000000000000..ea6c9193ef34
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/llvm/clang-add-getbundleidsinfile.diff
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
diff --git a/pkgs/development/rocm-modules/10/llvm/clang-log-jobs.diff b/pkgs/development/rocm-modules/10/llvm/clang-log-jobs.diff
deleted file mode 100644
index 3a3a712c8bba..000000000000
--- a/pkgs/development/rocm-modules/10/llvm/clang-log-jobs.diff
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
diff --git a/pkgs/development/rocm-modules/10/llvm/default.nix b/pkgs/development/rocm-modules/10/llvm/default.nix
index 4fbb9fb0d1c9..e9c52a85e094 100644
--- a/pkgs/development/rocm-modules/10/llvm/default.nix
+++ b/pkgs/development/rocm-modules/10/llvm/default.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
-  # LLVM version closest to ROCm fork to override
-  llvmPackages_22,
+  # Packaging base only; there is no llvmPackages_24, and the llvmPackages_git
+  # alias fails with allowAliases = false.
+  llvmPackages_23,
   overrideCC,
   lndir,
   rocm-device-libs,
@@ -16,14 +17,13 @@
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
@@ -36,12 +36,14 @@
 }:
 
 let
-  version = "7.2.4";
+  version = "10.1";
+  # ROCm/TheRock two-component tag (therock-<major>.<minor>) for all monorepo/llvm sources
+  srcTag = "therock-${version}";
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
@@ -117,20 +119,27 @@ let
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
+    # ROCm LLVM reports 24.0.0 but predates upstream's 24.x lit.cfg change,
+    # so it still needs the pre-24 version of this patch.
+    patchesFn =
+      patches:
+      patches
+      // {
+        "llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch" = [ { path = ../../../compilers/llvm/18; } ];
+      };
     src = llvmSrc;
     monorepoSrc = llvmSrc;
     doCheck = false;
@@ -212,8 +221,10 @@ let
 
         # Clang config file: redirect resource dir to the sysroot (where compiler-rt
         # lives) and set GCC install prefix for header/library search
+        # -L zstd: clang-linker-wrapper links -lzstd for compressed offload images.
         cat > $out/bin/${stdenv.hostPlatform.config}.cfg <<CFG
         -resource-dir=$out/lib/clang/${llvmMajorVersion}
+        -L${zstd.out}/lib
         ${lib.optionalString (!withLibcxx) "--gcc-toolchain=${gcc-prefix}"}
         CFG
 
@@ -253,13 +264,13 @@ let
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
@@ -293,82 +304,8 @@ let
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
@@ -428,64 +365,15 @@ overrideLlvmPackagesRocm (s: {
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
+          # For comgr-isa-compat-ccob.patch; rebased from
+          # GZGavinZhao/rocm-llvm-project c7de294b.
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
@@ -559,16 +447,6 @@ overrideLlvmPackagesRocm (s: {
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
@@ -596,6 +474,9 @@ overrideLlvmPackagesRocm (s: {
             # OMPD support is broken in ROCm 6.3+ Haven't investigated why.
             "-DLIBOMP_OMPD_SUPPORT:BOOL=FALSE"
             "-DLIBOMP_OMPD_GDB_SUPPORT:BOOL=FALSE"
+            # ROCm's fork defaults this to TRUE (upstream: FALSE), which copies
+            # the built library and headers into the read-only source tree.
+            "-DLIBOMP_COPY_EXPORTS:BOOL=FALSE"
           ];
         buildInputs = old.buildInputs ++ [
           clang-unwrapped
@@ -608,7 +489,7 @@ overrideLlvmPackagesRocm (s: {
           ln -s $out/lib/libomp.so $dev/lib/libomp.so
         '';
       });
-  # AMD has a separate MLIR impl which we package under rocmPackages.rocmlir
+  # AMD has a separate MLIR impl which we package under rocmPackages.rocmlir-triton
   # It would be an error to rely on the original mlir package from this scope
   mlir = null;
 })
