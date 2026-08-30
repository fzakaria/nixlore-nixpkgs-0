From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] swiftPackages_ng.llvmPackages.lldb: support Swift and the REPL
Date: Sun, 30 Aug 2026 03:42:54 +0000
Message-ID: <557896.patch.34bbd8c8a90a@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/34bbd8c8a90af9bc742be498cbe31328e3b3f3e4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike the other LLVM packages used by Swift, LLDB requires several
changes and patching to work and function with Swift in Nixpkgs.
---
 .../by-name/ll/llvmPackages/package.nix       |  86 ++++++++++++
 .../lldb/0001-Set-stdlib-path-on-Linux.patch  |  30 +++++
 .../0002-Link-lldb-server-to-swiftCore.patch  |  28 ++++
 ...follow-symlinks-when-finding-liblldb.patch |  92 +++++++++++++
 ...B-executable-path-to-find-the-stdlib.patch |  33 +++++
 .../backport-ParseTrieEntries-fixes.patch     | 125 ++++++++++++++++++
 6 files changed, 394 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0001-Set-stdlib-path-on-Linux.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/backport-ParseTrieEntries-fixes.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/package.nix
index 5e5970f53190..d9725fe5b4c5 100644
--- a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/package.nix
@@ -4,10 +4,18 @@
 
 {
   lib,
+  apple-sdk_26,
+  darwin,
   fetchFromGitHub,
   generateSplicesForMkScope,
+  libuuid,
+  lld,
   llvmPackages_19, # Needs to match the `llvmVersion` of the fork.
+  python3,
   stdenv,
+  stdlib,
+  swift-cmark,
+  swiftc,
   swift_release,
   swift_sources,
 }:
@@ -38,6 +46,8 @@ in
     // {
       # Updated patch that also prevents Clang from trying to copy `clang-deps-launcher.py` to `${llvm}/bin`.
       "clang/gnu-install-dirs.patch" = [ { path = ./patches; } ];
+      # The patch needs slightly tweaked to apply to Swift’s LLDB fork.
+      "lldb/backport-ParseTrieEntries-fixes.patch" = [ { path = ./patches; } ];
       # Update backport of the Darwin triple changes for macOS 27.
       "llvm/backport-darwin-triple-parsing.patch" = [ { path = ./patches; } ];
     };
@@ -82,5 +92,81 @@ in
             '';
           }
         );
+
+      lldb =
+        let
+          python3-with-distutils = python3.withPackages (pkgs: [ pkgs.distutils ]);
+
+          swiftLLDB = prev.lldb.overrideAttrs (old: {
+            patches = (old.patches or [ ]) ++ [
+              # The LLDB build on Linux assumes the rpath is set relative to the toolchain and that `SWIFT_LIBRARY_DIR`
+              # consists of only one path (and is not a list). It needs to point to the stdlib.
+              ./patches/lldb/0001-Set-stdlib-path-on-Linux.patch
+              # Otherwise, linking `lldb-server` fails with a missing symbol error on Linux.
+              ./patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
+              # Don’t resolve the liblldb symlink to help it find the Swift toolchain that it’s linked into.
+              ./patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
+              # Darwin needs to find the path to LLDB via the main executable because dyld always resolves symlinks
+              # when loading dylibs from disk.
+              ./patches/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch
+            ];
+            buildInputs =
+              (old.buildInputs or [ ])
+              ++ [
+                stdlib # The LLDB build system expects the stdlib libraries to be available on the default linker path.
+              ]
+              # For `swift_coroFrameAlloc`, which needs an SDK with libswiftCore text-based stubs that have the symbol.
+              ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_26 ];
+            # Swift’s fork of LLDB has extra requirements.
+            nativeBuildInputs =
+              (old.nativeBuildInputs or [ ])
+              ++ [
+                python3-with-distutils # distutils is needed for the bundled Python plugin.
+              ]
+              ++ lib.optionals stdenv.hostPlatform.isDarwin [
+                darwin.sigtool # Required for code-signing.
+                lld # Otherwise results in `can't find ordinal for imported symbol '_objc_opt_self'` when linking.
+              ];
+            # These aren’t set correctly otherwise. The LLDB build system needs an explicit Swift path regardless.
+            cmakeFlags =
+              (old.cmakeFlags or [ ])
+              ++ [
+                (lib.cmakeFeature "LLVM_DIR" "${lib.getDev final.libllvm}/lib/cmake/llvm")
+                (lib.cmakeFeature "Swift_DIR" "${lib.getOutput "static" swiftc}")
+                (lib.cmakeFeature "cmark-gfm_DIR" "${swift-cmark.out}/lib/cmake")
+                (lib.cmakeFeature "LLDB_SWIFT_LIBS" "${lib.getDev stdlib}/lib/swift")
+                # LLDB looks for Clang’s resource root in `${swiftc}/lib/swift/clang`. When it’s not there, which it’s
+                # not because it’s been moved to the `swift` package, LLDB falls back to `CLANG_RESOURCE_DIR`,
+                # but that’s `libclang.lib`, which also doesn’t have it. So use the wrapped Clang’s resource root.
+                (lib.cmakeFeature "CLANG_RESOURCE_DIR" "../../../../${lib.getBin final.clang}/resource-root")
+              ]
+              ++ lib.optionals stdenv.hostPlatform.isDarwin [
+                (lib.cmakeFeature "CMAKE_LINKER_TYPE" "LLD") # Darwin fails to link correctly using ld64 (see above).
+              ];
+
+            # Make sure LLDB can find the Swift compiler shared libraries.
+            postInstall =
+              (old.postInstall or "")
+              + lib.optionalString stdenv.hostPlatform.isElf ''
+                for output in $(getAllOutputNames); do
+                  while IFS= read -d "" f; do
+                    if isELF "$f"; then
+                      # Make sure all rpaths are present. Why is libuuid getting dropped? I have no idea.
+                      patchelf --add-rpath ${
+                        lib.escapeShellArg (lib.makeSearchPathOutput "out" "lib/swift/host/compiler" [ swiftc ])
+                      } "$f" || true
+                      patchelf --add-rpath ${lib.escapeShellArg (lib.makeLibraryPath [ libuuid ])} "$f" || true
+                    fi
+                  done < <(find "''${!output}" -type f -print0)
+                done
+                # Reduce LLDB closure size by symlinking `lib/swift` into LLDB instead of copying it.
+                rm -rf "''$out/lib/swift"
+                ln -s ${lib.escapeShellArg swiftc}/lib/swift "$out/lib/swift"
+              '';
+          });
+        in
+        # Linux tries to use a GCC stdenv to build LLDB, but the Swift headers aren’t compatible with GCC.
+        # The stdenv passed in from the package set arguments is the Clang-based stdenv from `swift-packages.nix`.
+        final.callPackage swiftLLDB.override { inherit stdenv; };
     }
   )
diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0001-Set-stdlib-path-on-Linux.patch b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0001-Set-stdlib-path-on-Linux.patch
new file mode 100644
index 000000000000..e2862a504d38
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0001-Set-stdlib-path-on-Linux.patch
@@ -0,0 +1,30 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Tue, 21 Jul 2026 23:04:32 -0400
+Subject: [PATCH 1/4] Set stdlib path on Linux
+
+---
+ tools/repl/swift/CMakeLists.txt | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/tools/repl/swift/CMakeLists.txt b/tools/repl/swift/CMakeLists.txt
+index 46989e7c25b5..4199b71f488d 100644
+--- a/tools/repl/swift/CMakeLists.txt
++++ b/tools/repl/swift/CMakeLists.txt
+@@ -26,11 +26,11 @@ elseif(CMAKE_SYSTEM_NAME STREQUAL Linux)
+       BUILD_RPATH ${SWIFT_LIBRARY_DIR}/swift/linux/powerpc64le)
+   else()
+     set_target_properties(repl_swift PROPERTIES
+-      BUILD_RPATH ${SWIFT_LIBRARY_DIR}/swift/linux)
++      BUILD_RPATH ${SWIFT_STDLIB_DIR})
+   endif()
+   set_target_properties(repl_swift PROPERTIES
+     BUILD_WITH_INSTALL_RPATH NO
+-    INSTALL_RPATH "$ORIGIN/../lib/swift/linux")
++    INSTALL_RPATH ${SWIFT_STDLIB_DIR})
+ endif()
+ 
+ # The dummy repl executable is a C program, but we always look for a mangled
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0002-Link-lldb-server-to-swiftCore.patch b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
new file mode 100644
index 000000000000..a058fb4b327e
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 22 Jul 2026 21:02:05 -0400
+Subject: [PATCH 2/4] Link lldb-server to swiftCore
+
+Fixes a missing symbol error when linking lldb-server on Linux:
+
+    ld.bfd: <swift^compilerLibs>/lib/libswiftASTGen.a(LexicalLookup.swift.o): undefined reference to symbol '$ss10SetAlgebraP9formUnionyyxnFTq'
+    ld.bfd: <stdlib>/lib/libswiftCore.so: error adding symbols: DSO missing from command line
+---
+ tools/lldb-server/CMakeLists.txt | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/tools/lldb-server/CMakeLists.txt b/tools/lldb-server/CMakeLists.txt
+index 4ac3fddf2b53..6c2603626e44 100644
+--- a/tools/lldb-server/CMakeLists.txt
++++ b/tools/lldb-server/CMakeLists.txt
+@@ -55,6 +55,7 @@ add_lldb_tool(lldb-server
+       lldbPluginInstructionMIPS64
+       lldbPluginInstructionRISCV
+       ${LLDB_SYSTEM_LIBS}
++      swiftCore
+ 
+     LINK_COMPONENTS
+       Option
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
new file mode 100644
index 000000000000..2bd1bb7172af
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
@@ -0,0 +1,92 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 5 Aug 2026 07:36:33 -0400
+Subject: [PATCH 3/4] =?UTF-8?q?Don=E2=80=99t=20follow=20symlinks=20when=20?=
+ =?UTF-8?q?finding=20liblldb?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Various dependencies are symlinked together into the Swift toolchain in
+Nixpkgs. If LLDB resolves the location of liblldb, it will always find
+it in the LLDB derivation’s output, which prevents finding the Swift
+toolchain when running the Swift REPL.
+---
+ include/lldb/Host/Host.h            | 2 +-
+ source/Host/common/Host.cpp         | 6 ++++--
+ source/Host/common/HostInfoBase.cpp | 6 +++++-
+ source/Host/windows/Host.cpp        | 2 +-
+ 4 files changed, 11 insertions(+), 5 deletions(-)
+
+diff --git a/include/lldb/Host/Host.h b/include/lldb/Host/Host.h
+index 23d5383163ff..4a17900be75d 100644
+--- a/include/lldb/Host/Host.h
++++ b/include/lldb/Host/Host.h
+@@ -120,7 +120,7 @@ public:
+   ///     \b A file spec with the module that contains \a host_addr,
+   ///     which may be invalid if \a host_addr doesn't fall into
+   ///     any valid module address range.
+-  static FileSpec GetModuleFileSpecForHostAddress(const void *host_addr);
++  static FileSpec GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath = true);
+ 
+   /// If you have an executable that is in a bundle and want to get back to
+   /// the bundle directory from the path itself, this function will change a
+diff --git a/source/Host/common/Host.cpp b/source/Host/common/Host.cpp
+index 04380c6255f1..2510f2d7b54e 100644
+--- a/source/Host/common/Host.cpp
++++ b/source/Host/common/Host.cpp
+@@ -344,14 +344,16 @@ bool Host::ResolveExecutableInBundle(FileSpec &file) { return false; }
+ 
+ #ifndef _WIN32
+ 
+-FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr) {
++FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath) {
+   FileSpec module_filespec;
+ #if !defined(__ANDROID__)
+   Dl_info info;
+   if (::dladdr(host_addr, &info)) {
+     if (info.dli_fname) {
+       module_filespec.SetFile(info.dli_fname, FileSpec::Style::native);
+-      FileSystem::Instance().Resolve(module_filespec);
++      if (resolvePath) {
++        FileSystem::Instance().Resolve(module_filespec);
++      }
+     }
+   }
+ #endif
+diff --git a/source/Host/common/HostInfoBase.cpp b/source/Host/common/HostInfoBase.cpp
+index 5c44c2f38b28..cb10bded1470 100644
+--- a/source/Host/common/HostInfoBase.cpp
++++ b/source/Host/common/HostInfoBase.cpp
+@@ -249,10 +249,14 @@ bool HostInfoBase::ComputeSharedLibraryDirectory(FileSpec &file_spec) {
+   // On other posix systems, we will get .../lib(64|32)?/liblldb.so.
+ 
+   FileSpec lldb_file_spec(Host::GetModuleFileSpecForHostAddress(
+-      reinterpret_cast<void *>(HostInfoBase::ComputeSharedLibraryDirectory)));
++      reinterpret_cast<void *>(HostInfoBase::ComputeSharedLibraryDirectory), /* resolvePath */ false));
+ 
++// If g_shlib_dir_helper is set on Linux, it will resolve the symlink, which we don’t want.
++// Getting the shared library where it is saves ~280 MiB of toolchain closure size.
++#ifdef _WIN32
+   if (g_shlib_dir_helper)
+     g_shlib_dir_helper(lldb_file_spec);
++#endif
+ 
+   // Remove the filename so that this FileSpec only represents the directory.
+   file_spec.SetDirectory(lldb_file_spec.GetDirectory());
+diff --git a/source/Host/windows/Host.cpp b/source/Host/windows/Host.cpp
+index e8973a3fb937..5955cf742059 100644
+--- a/source/Host/windows/Host.cpp
++++ b/source/Host/windows/Host.cpp
+@@ -113,7 +113,7 @@ void Host::Kill(lldb::pid_t pid, int signo) {
+ 
+ const char *Host::GetSignalAsCString(int signo) { return NULL; }
+ 
+-FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr) {
++FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath) {
+   FileSpec module_filespec;
+ 
+   HMODULE hmodule = NULL;
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch
new file mode 100644
index 000000000000..6e6d60cbbafb
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch
@@ -0,0 +1,33 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 5 Sep 2026 08:24:48 -0400
+Subject: [PATCH 4/4] Use the LLDB executable path to find the stdlib
+
+dyld always resolves symlinks when loading an image, which prevents
+`GetModuleFileSpecForHostAddress` from returning the unresolved path to
+`liblldb.dylib`. We could break the symlink by copying the dylib, but
+that would make the closure much larger. Fortunately, we can use the
+path of the LLDB executable, which will need to be copied into the
+toolchain anyway for other reasons.
+---
+ source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp b/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp
+index 716d0fbb4f63..18ed6cf55ff7 100644
+--- a/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp
++++ b/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp
+@@ -79,8 +79,8 @@ FileSpec HostInfoMacOSX::GetSwiftResourceDir() {
+   static std::once_flag g_once_flag;
+   static FileSpec g_swift_resource_dir;
+   std::call_once(g_once_flag, []() {
+-    FileSpec lldb_file_spec = HostInfo::GetShlibDir();
+-    ComputeSwiftResourceDirectory(lldb_file_spec, g_swift_resource_dir, true);
++    auto exe_path = HostInfoMacOSX::GetProgramFileSpec().CopyByRemovingLastPathComponent();
++    ComputeSwiftResourceDirectory(exe_path, g_swift_resource_dir, true);
+     Log *log = GetLog(LLDBLog::Host);
+     LLDB_LOG(log, "swift dir -> '{0}'", g_swift_resource_dir);
+   });
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/backport-ParseTrieEntries-fixes.patch b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/backport-ParseTrieEntries-fixes.patch
new file mode 100644
index 000000000000..82961ad15398
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/lldb/backport-ParseTrieEntries-fixes.patch
@@ -0,0 +1,125 @@
+diff --git a/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp b/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
+index 9fe3e27ca0..2040879a51 100644
+--- a/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
++++ b/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
+@@ -144,6 +144,14 @@
+ static constexpr llvm::StringLiteral g_loader_path = "@loader_path";
+ static constexpr llvm::StringLiteral g_executable_path = "@executable_path";
+ 
++/// Upper bound on the length of a symbol name assembled from export-trie edge
++/// labels.  A corrupt trie can encode an edge label whose terminator is far
++/// away in the trie data, so a single label is many megabytes long; appending
++/// it to the running name would otherwise request an unbounded allocation.  No
++/// legitimate symbol name comes close to this size.  Also 1 MiB is the
++/// symbol length limit in ld.
++static constexpr size_t kMaxTrieSymbolNameLength = 1 << 20; // 1 MiB
++
+ LLDB_PLUGIN_DEFINE(ObjectFileMachO)
+ 
+ static void PrintRegisterValue(RegisterContext *reg_ctx, const char *name,
+@@ -2213,15 +2221,21 @@
+   }
+ };
+ 
+-static bool ParseTrieEntries(DataExtractor &data, lldb::offset_t offset,
+-                             const bool is_arm, addr_t text_seg_base_addr,
+-                             std::vector<llvm::StringRef> &nameSlices,
+-                             std::set<lldb::addr_t> &resolver_addresses,
+-                             std::vector<TrieEntryWithOffset> &reexports,
+-                             std::vector<TrieEntryWithOffset> &ext_symbols) {
++static bool ParseTrieEntriesImpl(DataExtractor &data, lldb::offset_t offset,
++                          const bool is_arm, addr_t text_seg_base_addr,
++                          std::string &prefix,
++                          std::set<lldb::addr_t> &resolver_addresses,
++                          std::vector<TrieEntryWithOffset> &reexports,
++                          std::vector<TrieEntryWithOffset> &ext_symbols,
++                          std::set<lldb::offset_t> &visited_nodes) {
+   if (!data.ValidOffset(offset))
+     return true;
+ 
++  // Every node in a well-formed trie is reached by exactly one path, so a node
++  // offset seen twice means the trie is corrupt.
++  if (!visited_nodes.insert(offset).second)
++    return false;
++
+   // Terminal node -- end of a branch, possibly add this to
+   // the symbol table or resolver table.
+   const uint64_t terminalSize = data.GetULEB128(&offset);
+@@ -2261,14 +2275,9 @@
+       add_this_entry = true;
+     }
+     if (add_this_entry) {
+-      std::string name;
+-      if (!nameSlices.empty()) {
+-        for (auto name_slice : nameSlices)
+-          name.append(name_slice.data(), name_slice.size());
+-      }
+-      if (name.size() > 1) {
++      if (prefix.size() > 1) {
+         // Skip the leading '_'
+-        e.entry.name.SetCStringWithLength(name.c_str() + 1, name.size() - 1);
++        e.entry.name.SetString(llvm::StringRef(prefix).drop_front());
+       }
+       if (import_name) {
+         // Skip the leading '_'
+@@ -2289,23 +2298,37 @@
+   const uint8_t childrenCount = data.GetU8(&children_offset);
+   for (uint8_t i = 0; i < childrenCount; ++i) {
+     const char *cstr = data.GetCStr(&children_offset);
+-    if (cstr)
+-      nameSlices.push_back(llvm::StringRef(cstr));
+-    else
++    if (!cstr)
+       return false; // Corrupt data
++    if (prefix.size() + llvm::StringRef(cstr).size() > kMaxTrieSymbolNameLength)
++      return false; // Corrupt data: implausibly long symbol name.
++    const size_t prevSize = prefix.size();
++    prefix.append(cstr);
+     lldb::offset_t childNodeOffset = data.GetULEB128(&children_offset);
+-    if (childNodeOffset) {
+-      if (!ParseTrieEntries(data, childNodeOffset, is_arm, text_seg_base_addr,
+-                            nameSlices, resolver_addresses, reexports,
+-                            ext_symbols)) {
+-        return false;
+-      }
+-    }
+-    nameSlices.pop_back();
++    // A child offset of 0 points back at the root; like any other repeated
++    // offset it is a cycle, which ParseTrieEntriesImpl rejects as corrupt.
++    if (!ParseTrieEntriesImpl(data, childNodeOffset, is_arm, text_seg_base_addr,
++                              prefix, resolver_addresses, reexports,
++                              ext_symbols, visited_nodes))
++      return false;
++    prefix.resize(prevSize);
+   }
+   return true;
+ }
+ 
++static bool ParseTrieEntries(
++    DataExtractor &data, const bool is_arm, lldb::addr_t text_seg_base_addr,
++    std::set<lldb::addr_t> &resolver_addresses,
++    std::vector<TrieEntryWithOffset> &reexports,
++    std::vector<TrieEntryWithOffset> &ext_symbols) {
++  lldb::offset_t offset = 0;
++  std::set<lldb::offset_t> visited_nodes;
++  std::string prefix;
++  return ParseTrieEntriesImpl(data, offset, is_arm, text_seg_base_addr, prefix,
++                              resolver_addresses, reexports, ext_symbols,
++                              visited_nodes);
++}
++
+ static bool
+ TryParseV2ObjCMetadataSymbol(const char *&symbol_name,
+                              const char *&symbol_name_non_abi_mangled,
+@@ -2887,9 +2910,8 @@
+     lldb::addr_t text_segment_file_addr = LLDB_INVALID_ADDRESS;
+     if (text_segment_sp)
+       text_segment_file_addr = text_segment_sp->GetFileAddress();
+-    std::vector<llvm::StringRef> nameSlices;
+-    ParseTrieEntries(dyld_trie_data, 0, is_arm, text_segment_file_addr,
+-                     nameSlices, resolver_addresses, reexport_trie_entries,
++    ParseTrieEntries(dyld_trie_data, is_arm, text_segment_file_addr,
++                     resolver_addresses, reexport_trie_entries,
+                      external_sym_trie_entries);
+   }
+ 
