From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/46] rocmPackages_10.rocm-comgr: init at 24.0.0-rocm
Date: Tue, 27 Oct 2026 04:25:53 +0000
Message-ID: <579520.patch.e1ebfaf94cb3@nixpkgs.nixlore.dev>
In-Reply-To: <579520@nixpkgs.nixlore.dev>
References: <579520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579520/commits/e1ebfaf94cb3148a6330877fee11f56a28754a1d
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocm-comgr copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.rocm-comgr: rebase ISA-compat CCOB patch for LLVM
24":

The "[Comgr] Extend ISA compatibility for CCOB" change (GZGavinZhao
2c1e44fc) no longer applies as a fetchpatch: LLVM 24's comgr inserted
comgr-unpackage-command.h into comgr-compiler.cpp's include block
(shifting the comgr-metadata.h include past patch's default fuzz) and
moved the unbundle() body ~477 lines down. Rebase it locally as
comgr-isa-compat-ccob.patch against therock-10.1. The
OffloadBundler::GetBundleIDsInFile it calls is provided clang-side by
clang-add-getbundleidsinfile.diff in the llvm module.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 +
 .../10/rocm-comgr/comgr-isa-compat-ccob.patch | 97 +++++++++++++++++++
 .../rocm-modules/10/rocm-comgr/default.nix    | 14 +--
 3 files changed, 106 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/10/rocm-comgr/comgr-isa-compat-ccob.patch

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index a4b612431bb5..16120eabf283 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -47,6 +47,8 @@ let
         stdenv = origStdenv;
       };
 
+      rocm-comgr = self.callPackage ./rocm-comgr { };
+
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
 
       hipcc = self.callPackage ../hipcc { stdenv = origStdenv; };
diff --git a/pkgs/development/rocm-modules/10/rocm-comgr/comgr-isa-compat-ccob.patch b/pkgs/development/rocm-modules/10/rocm-comgr/comgr-isa-compat-ccob.patch
new file mode 100644
index 000000000000..f2c93adf45a2
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocm-comgr/comgr-isa-compat-ccob.patch
@@ -0,0 +1,97 @@
+--- a/src/comgr-compiler.cpp
++++ b/src/comgr-compiler.cpp
+@@ -20,6 +20,7 @@
+ #include "comgr-diagnostic-handler.h"
+ #include "comgr-env.h"
+ #include "comgr-libcxx-headers.h"
++#include "comgr-metadata.h"
+ #include "comgr-resource-directory.h"
+ #include "comgr-spirv-command.h"
+ #include "comgr-unbundle-command.h"
+@@ -1855,17 +1856,72 @@
+     size_t Index = OutputPrefix.find_last_of(".");
+     OutputPrefix = OutputPrefix.substr(0, Index);
+ 
++    std::set<std::string> CoEntryIds;
++    if (auto Error = OffloadBundler::GetBundleIDsInFile(InputFilePath, BundlerConfig, CoEntryIds)) {
++      if (env::shouldEmitVerboseLogs()) {
++        LogS << "Failed to get bundle IDs in "
++             << InputFilePath
++             << ", not trying to coerce compatible archs\n";
++        LogS.flush();
++      }
++    }
++    std::set<std::pair<std::string, std::string>> entry_ids_with_idents;
++    for (const auto& CoEntryId : CoEntryIds) {
++      std::string TargetIdent;
++      size_t Pos = std::string::npos;
++      for (const auto& Prefix : {"hipv4-", "hip-"}) {
++        if ((Pos = CoEntryId.find(Prefix)) == 0) {
++          TargetIdent = CoEntryId.substr(std::char_traits<char>::length(Prefix));
++          break;
++        }
++      }
++
++      if (TargetIdent.empty()) {
++        continue;
++      }
++
++      entry_ids_with_idents.emplace(CoEntryId, TargetIdent);
++    }
++
++    // Bundler target and output names
+     for (StringRef Entry : ActionInfo->BundleEntryIDs) {
++      std::string CompatEntry = Entry.str();
++
++      std::string EntryIdent;
++      size_t Pos = std::string::npos;
++      for (const auto& Prefix : {"hipv4-", "hip-"}) {
++        if ((Pos = Entry.find(Prefix)) == 0) {
++          EntryIdent = Entry.substr(std::char_traits<char>::length(Prefix));
++          break;
++        }
++      }
++
++      if (!EntryIdent.empty()) {
++        std::string BestEntry;
++        for (const auto& [CoEntry, CoIdent] : entry_ids_with_idents) {
++          if (EntryIdent == CoIdent) {
++            BestEntry = CoEntry;
++            break;
++          } else if (metadata::isCompatibleIsaName(EntryIdent, CoIdent)) {
++            BestEntry = CoEntry;
++          }
++        }
++
++        if (!BestEntry.empty()) {
++          CompatEntry = BestEntry;
++        }
++      }
++
+       // Add an output file for each target
+       SmallString<128> OutputFilePath = OutputDir;
+       sys::path::append(OutputFilePath,
+-                        OutputPrefix + "-" + Entry + "." + FileExtension);
++                        OutputPrefix + "-" + CompatEntry + "." + FileExtension);
+ 
+-      BundlerConfig.TargetNames.emplace_back(Entry);
++      BundlerConfig.TargetNames.emplace_back(CompatEntry);
+       BundlerConfig.OutputFileNames.emplace_back(OutputFilePath);
+ 
+       if (env::shouldEmitVerboseLogs()) {
+-        LogS << "\tBundle Entry ID: " << Entry << "\n"
++        LogS << "\tBundle (Compat)Entry ID: " << CompatEntry << "\n"
+              << "\tOutput Filename: " << OutputFilePath << "\n";
+         LogS.flush();
+       }
+--- a/src/comgr-metadata.h
++++ b/src/comgr-metadata.h
+@@ -37,6 +37,8 @@
+ 
+ bool isValidIsaName(llvm::StringRef IsaName);
+ 
++bool isCompatibleIsaName(llvm::StringRef IsaName, llvm::StringRef CodeObjectIsaName);
++
+ amd_comgr_status_t getElfIsaName(DataObject *DataP, std::string &IsaName);
+ 
+ amd_comgr_status_t lookUpCodeObject(DataObject *DataP,
diff --git a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
index e7663a1f7130..fa6640d5c1f3 100644
--- a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
@@ -34,12 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch";
       relative = "amd/comgr";
     })
-    # [Comgr] Extend ISA compatibility for CCOB
-    (fetchpatch {
-      hash = "sha256-/50I+PqxL3oaQMqg5vR7+ibUcXO1SvfXBdw/sybRt1o=";
-      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch";
-      relative = "amd/comgr";
-    })
+    # [Comgr] Extend ISA compatibility for CCOB.
+    # Rebased from GZGavinZhao/rocm-llvm-project 2c1e44fc onto the LLVM 24 comgr
+    # (comgr-compiler.cpp's include block and unbundle() body moved). The
+    # OffloadBundler::GetBundleIDsInFile it calls is provided by the clang-side
+    # clang-add-getbundleidsinfile.diff in the llvm module.
+    ./comgr-isa-compat-ccob.patch
     # Fix: CCOB compat patch used coerced (featureless) name for output filename,
     # causing CLR's code_obj_map key to miss when looking up device ISA with features
     ./fix-ccob-compat-output-filename.patch
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     + ''
       substituteInPlace src/comgr-env.cpp \
         --replace-fail \
-          'return EnvLLVMPath;' \
+          'return EnvLLVMPath ? EnvLLVMPath : "";' \
           'return EnvLLVMPath ? EnvLLVMPath : "${llvm.rocm-toolchain}";'
     '';
 
