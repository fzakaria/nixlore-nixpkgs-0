From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] darwin.dyld: 1241.17 -> 1286.10
Date: Wed, 22 Oct 2025 00:37:31 +0000
Message-ID: <454402.patch.f01a6b3deee6@nixpkgs.nixlore.dev>
In-Reply-To: <454402@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402/commits/f01a6b3deee6ad43366889e0764170e2a1d4149f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/dyld/compare/dyld-1241.17...dyld-1286.10
---
 .../apple-source-releases/dyld/meson.build.in | 111 +++++++++++++-----
 .../apple-source-releases/dyld/package.nix    |  13 +-
 ...002-Provide-startsWith-for-dyld_info.patch |  20 ----
 .../0004-Fix-llvm-op-info-callback-args.patch |   4 +-
 .../0007-Fix-missing-writeChainEntry.patch    |  13 ++
 .../apple-source-releases/versions.json       |   4 +-
 6 files changed, 110 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0002-Provide-startsWith-for-dyld_info.patch
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0007-Fix-missing-writeChainEntry.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in
index 71b4ec7dc606..b3c095cc5499 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in
@@ -40,6 +40,7 @@ common_inc = [
     'dyld',
     'include',
     'mach_o',
+    'include/mach-o',
 ]
 
 
@@ -86,6 +87,79 @@ lsl_dep = declare_dependency(
     link_with : lsl,
 )
 
+libmach_o = static_library(
+    'mach_o',
+    dependencies : [ lsl_dep ],
+    include_directories : [
+        common_inc,
+        'mach_o',
+    ],
+    sources : [
+        'mach_o/Architecture.cpp',
+        'mach_o/Archive.cpp',
+        'mach_o/BindOpcodes.cpp',
+        'mach_o/ChainedFixups.cpp',
+        'mach_o/CompactUnwind.cpp',
+        'mach_o/DataInCode.cpp',
+        'mach_o/DwarfDebug.cpp',
+        'mach_o/Error.cpp',
+        'mach_o/ExportsTrie.cpp',
+        'mach_o/Fixups.cpp',
+        'mach_o/FunctionStarts.cpp',
+        'mach_o/FunctionVariants.cpp',
+        'mach_o/GradedArchitectures.cpp',
+        'mach_o/Header.cpp',
+        'mach_o/Image.cpp',
+        'mach_o/Instructions.cpp',
+        # 'mach_o/LinkerOptimizationHints.cpp',
+        'mach_o/LoggingStub.cpp',
+        'mach_o/Misc.cpp',
+        'mach_o/NListSymbolTable.cpp',
+        'mach_o/ObjC.cpp',
+        'mach_o/Platform.cpp',
+        'mach_o/Policy.cpp',
+        'mach_o/RebaseOpcodes.cpp',
+        'mach_o/SplitSeg.cpp',
+        'mach_o/Symbol.cpp',
+        'mach_o/Universal.cpp',
+        'mach_o/Version32.cpp',
+        'mach_o/Version64.cpp',
+    ],
+)
+libmach_o_dep = declare_dependency(
+    include_directories : [ 'mach_o' ],
+    link_with : libmach_o,
+)
+
+libmach_o_writer = static_library(
+    'mach_o_writer',
+    dependencies : [ lsl_dep ],
+    include_directories : [
+        common_inc,
+        'mach_o_writer',
+    ],
+    sources : [
+        'mach_o_writer/ArchiveWriter.cpp',
+        'mach_o_writer/BindOpcodesWriter.cpp',
+        'mach_o_writer/ChainedFixupsWriter.cpp',
+        'mach_o_writer/ChunkBumpAllocator.cpp',
+        'mach_o_writer/CompactUnwindWriter.cpp',
+        'mach_o_writer/DataInCodeWriter.cpp',
+        'mach_o_writer/ExportsTrieWriter.cpp',
+        'mach_o_writer/FunctionStartsWriter.cpp',
+        'mach_o_writer/FunctionVariantsWriter.cpp',
+        'mach_o_writer/HeaderWriter.cpp',
+        'mach_o_writer/LinkerOptimizationHintsWriter.cpp',
+        'mach_o_writer/NListSymbolTableWriter.cpp',
+        'mach_o_writer/RebaseOpcodesWriter.cpp',
+        'mach_o_writer/SplitSegWriter.cpp',
+        'mach_o_writer/UniversalWriter.cpp',
+    ],
+)
+libmach_o_writer_dep = declare_dependency(
+    include_directories : [ 'mach_o_writer' ],
+    link_with : libmach_o_writer,
+)
 
 # These files need to be built with `BUILDING_LIBDYLD` not `BUILDING_DYLDINFO`.
 # `dyld_info` can’t just link against `libdyld` because the symbols it needs are not publicly exported.
@@ -110,15 +184,17 @@ libminidyld = static_library(
         'common/MachOLayout.cpp',
         'common/MachOLoaded.cpp',
         'libdyld/CrashReporterAnnotations.c',
-        'mach_o/ChainedFixups.cpp',
-        'mach_o/GradedArchitectures.cpp',
     ],
 )
 
 libdsc_extractor = shared_library(
     'dsc_extractor',
     cpp_args : [ '-DBUILDING_SHARED_CACHE_EXTRACTOR=1' ],
-    dependencies : [ corecrypto_dep, lsl_dep ],
+    dependencies : [
+        corecrypto_dep,
+        libmach_o_dep,
+        lsl_dep
+    ],
     include_directories : [
         common_inc,
         'cache-builder',
@@ -132,6 +208,7 @@ libdsc_extractor = shared_library(
     sources : [
         'common/DyldSharedCache.cpp',
         'common/MachOFile.cpp',
+        'common/TargetPolicy.cpp',
         'other-tools/dsc_extractor.cpp',
         'other-tools/dsc_iterator.cpp',
         'common/MachOLayout.cpp',
@@ -156,6 +233,7 @@ executable(
     ],
     dependencies : [
         corecrypto_dep,
+        libmach_o_dep,
         llvm_dep,
         lsl_dep,
     ],
@@ -175,31 +253,10 @@ executable(
         'common/MachOFile.cpp',
         'common/MetadataVisitor.cpp',
         'common/SwiftVisitor.cpp',
-        'mach_o/Architecture.cpp',
-        'mach_o/Archive.cpp',
-        'mach_o/BindOpcodes.cpp',
-        'mach_o/ChainedFixups.cpp',
-        'mach_o/CompactUnwind.cpp',
-        'mach_o/Error.cpp',
-        'mach_o/ExportsTrie.cpp',
-        'mach_o/Fixups.cpp',
-        'mach_o/FunctionStarts.cpp',
-        'mach_o/Header.cpp',
-        'mach_o/Image.cpp',
-        'mach_o/Instructions.cpp',
-        'mach_o/LoggingStub.cpp',
-        'mach_o/Misc.cpp',
-        'mach_o/NListSymbolTable.cpp',
-        'mach_o/ObjC.cpp',
-        'mach_o/Platform.cpp',
-        'mach_o/Policy.cpp',
-        'mach_o/RebaseOpcodes.cpp',
-        'mach_o/SplitSeg.cpp',
-        'mach_o/Symbol.cpp',
-        'mach_o/Universal.cpp',
-        'mach_o/Version32.cpp',
-        'mach_o/Version64.cpp',
+        'common/TargetPolicy.cpp',
         'other-tools/dyld_info.cpp',
+        'other-tools/MiscFileUtils.cpp',
+        'other-tools/SymbolicatedImage.cpp',
     ],
 )
 install_man('doc/man/man1/dyld_info.1')
diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix b/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
index c2e50c4f8a2d..8cc3eaa2071a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/dyld/package.nix
@@ -44,7 +44,8 @@ let
       install -D -m644 -t "$out/include/System" \
         '${Libc}/stdlib/FreeBSD/atexit.h'
 
-      mkdir -p "$out/include/System/sys"
+      install -D -m644 -t "$out/include/System/sys" \
+        '${xnu}/bsd/sys/csr.h'
       substitute '${xnu}/bsd/sys/fsgetpath.h' "$out/include/System/sys/fsgetpath.h" \
         --replace-fail '#ifdef __APPLE_API_PRIVATE' '#if 1'
 
@@ -92,13 +93,11 @@ mkAppleDerivation {
 
   propagatedBuildOutputs = [ ];
 
-  xcodeHash = "sha256-NfaENSF699xjc+eKtOm1RyXUCMD6xTaJ5+9arLllqyw=";
+  xcodeHash = "sha256-4yOJouk9AjEt7W3+0cQRMUDDqBhU+J9c16ZQSzUF5go=";
 
   patches = [
     # Disable use of private kdebug API
     ./patches/0001-Disable-kdebug-trace.patch
-    # dyld_info requires `startsWith`, but it’s not normally built for `dyld_info`.
-    ./patches/0002-Provide-startsWith-for-dyld_info.patch
     # dyld_info tries to weakly link against libLTO using this macro.
     ./patches/0003-Add-weaklinking_h.patch
     # The LLVMOpInfoCallback args comment out one of the args. Fix that for compatibility with nixpkgs LLVM.
@@ -109,6 +108,9 @@ mkAppleDerivation {
     # `dsc_extractor` builds a dylib, but it includes a program that can perform cache extraction.
     # This extracts just the driver into a file to make building the actual program easier.
     ./patches/0006-Add-dsc_extractor_bin_cpp.patch
+    # Fix missing symbol for `mach_o::ChainedFixups::PointerFormat::writeChainEntry`,
+    # which isn’t actually needed by `dyld_info` or `dsc_extractor`.
+    ./patches/0007-Fix-missing-writeChainEntry.patch
   ];
 
   postPatch = ''
@@ -144,6 +146,9 @@ mkAppleDerivation {
     substituteInPlace dyld/Loader.h \
       --replace-fail 'dyld_priv.h' 'mach-o/dyld_priv.h'
 
+    substituteInPlace common/DyldSharedCache.h \
+      --replace-fail 'dyld_cache_format.h' 'mach-o/dyld_cache_format.h'
+
     # Remove unused header include (since the compat shims don’t provide it).
     substituteInPlace other-tools/dsc_extractor.cpp \
       --replace-fail '#include <CommonCrypto/CommonHMAC.h>' ""
diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0002-Provide-startsWith-for-dyld_info.patch b/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0002-Provide-startsWith-for-dyld_info.patch
deleted file mode 100644
index 746f21cc23ae..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0002-Provide-startsWith-for-dyld_info.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/common/MachOFile.cpp b/common/MachOFile.cpp
-index 3e7b95bcfe..265ae7c475 100644
---- a/common/MachOFile.cpp
-+++ b/common/MachOFile.cpp
-@@ -2493,7 +2493,14 @@
- }
- #endif // BUILDING_APP_CACHE_UTIL || BUILDING_DYLDINFO
- 
--#if BUILDING_CACHE_BUILDER || BUILDING_CACHE_BUILDER_UNIT_TESTS
-+#if BUILDING_DYLDINFO || BUILDING_CACHE_BUILDER || BUILDING_CACHE_BUILDER_UNIT_TESTS
-+
-+#if BUILDING_DYLDINFO
-+static bool startsWith(const char* buffer, const char* valueToFind) {
-+    return strncmp(buffer, valueToFind, strlen(valueToFind)) == 0;
-+}
-+#endif
-+
- static bool platformExcludesPrebuiltClosure_macOS(const char* path) {
-     // We no longer support ROSP, so skip all paths which start with the special prefix
-     if ( startsWith(path, "/System/Library/Templates/Data/") )
diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0004-Fix-llvm-op-info-callback-args.patch b/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0004-Fix-llvm-op-info-callback-args.patch
index cc3e0c8729ff..ea18669b09f1 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0004-Fix-llvm-op-info-callback-args.patch
+++ b/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0004-Fix-llvm-op-info-callback-args.patch
@@ -1,7 +1,7 @@
 diff --git a/other-tools/dyld_info.cpp b/other-tools/dyld_info.cpp
 index 2de4978ba5..2ce27257d9 100644
---- a/other-tools/dyld_info.cpp
-+++ b/other-tools/dyld_info.cpp
+--- a/other-tools/SymbolicatedImage.cpp
++++ b/other-tools/SymbolicatedImage.cpp
 @@ -991,7 +991,7 @@
      return ((SymbolicatedImage*)di)->lookupSymbol(referencePC, referenceValue, *referenceType, *referenceName);
  }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0007-Fix-missing-writeChainEntry.patch b/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0007-Fix-missing-writeChainEntry.patch
new file mode 100644
index 000000000000..5590f8f5861a
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0007-Fix-missing-writeChainEntry.patch
@@ -0,0 +1,13 @@
+diff --git a/mach_o/ChainedFixups.h b/mach_o/ChainedFixups.h
+index 10ff8847e0..336f80dd81 100644
+--- a/mach_o/ChainedFixups.h
++++ b/mach_o/ChainedFixups.h
+@@ -78,7 +78,7 @@
+                                                              std::span<const uint64_t> segOffsetTable, uint32_t pageIndex, uint32_t pageSize,
+                                                              void (^callback)(const Fixup& f, bool& stop)) const;
+         virtual Fixup            parseChainEntry(const void* loc, const MappedSegment* seg, uint64_t preferedLoadAddress=0, std::span<const uint64_t> segOffsetTable={}) const = 0;
+-        virtual void             writeChainEntry(const Fixup& fixup, const void* nextLoc, uint64_t preferedLoadAddress, std::span<const MappedSegment*>) const;
++        virtual void             writeChainEntry(const Fixup& fixup, const void* nextLoc, uint64_t preferedLoadAddress, std::span<const MappedSegment*>) const = 0;
+ 
+     protected:
+         constexpr                PointerFormat() { }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 62ac76e16da2..bbbad262b2c5 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -48,8 +48,8 @@
     "version": "69"
   },
   "dyld": {
-    "hash": "sha256-DDhV7X81nhd3oeJuICEvF8FU43yE/afQ/LYgDNtXswA=",
-    "version": "1241.17"
+    "hash": "sha256-pbpSD5OeSMOcMJFAd7kyLINPROjqsafsCSphVGyIPyg=",
+    "version": "1286.10"
   },
   "file_cmds": {
     "hash": "sha256-/79jS//IBZiQBumGA60lKDmddQCzl/r8QnviD6lGXNg=",
