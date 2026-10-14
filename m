From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/82] swiftPackages.llvmPackages.lldb: only carry patches for latest release
Date: Wed, 14 Oct 2026 12:57:14 +0000
Message-ID: <574002.patch.00ecc8218690@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/00ecc8218690d1ea93fa2c7ae750f1a93126ec82
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because LLDB is not built as part of the bootstrap toolchain, carrying
patches for it is unnecessary.
---
 .../swift/by-name/ll/llvmPackages/package.nix |  4 +-
 .../0002-Link-lldb-server-to-swiftCore.patch  | 28 ------
 ...follow-symlinks-when-finding-liblldb.patch | 92 -------------------
 .../0002-Link-lldb-server-to-swiftCore.patch  | 28 ------
 ...follow-symlinks-when-finding-liblldb.patch | 91 ------------------
 ...B-executable-path-to-find-the-stdlib.patch | 33 -------
 .../0002-Link-lldb-server-to-swiftCore.patch  | 28 ++++++
 ...follow-symlinks-when-finding-liblldb.patch | 91 ++++++++++++++++++
 8 files changed, 121 insertions(+), 274 deletions(-)
 delete mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/lldb/0002-Link-lldb-server-to-swiftCore.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0002-Link-lldb-server-to-swiftCore.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 1690c7846acd..d3f633ac7222 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -163,9 +163,9 @@ let
                   # consists of only one path (and is not a list). It needs to point to the stdlib.
                   ./patches/lldb/0001-Set-stdlib-path-on-Linux.patch
                   # Otherwise, linking `lldb-server` fails with a missing symbol error on Linux.
-                  ./patches/${lib.versions.major final.release_version}/lldb/0002-Link-lldb-server-to-swiftCore.patch
+                  ./patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
                   # Don’t resolve the liblldb symlink to help it find the Swift toolchain that it’s linked into.
-                  ./patches/${lib.versions.major final.release_version}/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
+                  ./patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
                   # Darwin needs to find the path to LLDB via the main executable because dyld always resolves symlinks
                   # when loading dylibs from disk.
                   ./patches/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/lldb/0002-Link-lldb-server-to-swiftCore.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/lldb/0002-Link-lldb-server-to-swiftCore.patch
deleted file mode 100644
index a058fb4b327e..000000000000
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/lldb/0002-Link-lldb-server-to-swiftCore.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Wed, 22 Jul 2026 21:02:05 -0400
-Subject: [PATCH 2/4] Link lldb-server to swiftCore
-
-Fixes a missing symbol error when linking lldb-server on Linux:
-
-    ld.bfd: <swift^compilerLibs>/lib/libswiftASTGen.a(LexicalLookup.swift.o): undefined reference to symbol '$ss10SetAlgebraP9formUnionyyxnFTq'
-    ld.bfd: <stdlib>/lib/libswiftCore.so: error adding symbols: DSO missing from command line
----
- tools/lldb-server/CMakeLists.txt | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/tools/lldb-server/CMakeLists.txt b/tools/lldb-server/CMakeLists.txt
-index 4ac3fddf2b53..6c2603626e44 100644
---- a/tools/lldb-server/CMakeLists.txt
-+++ b/tools/lldb-server/CMakeLists.txt
-@@ -55,6 +55,7 @@ add_lldb_tool(lldb-server
-       lldbPluginInstructionMIPS64
-       lldbPluginInstructionRISCV
-       ${LLDB_SYSTEM_LIBS}
-+      swiftCore
- 
-     LINK_COMPONENTS
-       Option
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
deleted file mode 100644
index 2bd1bb7172af..000000000000
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/19/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
+++ /dev/null
@@ -1,92 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Wed, 5 Aug 2026 07:36:33 -0400
-Subject: [PATCH 3/4] =?UTF-8?q?Don=E2=80=99t=20follow=20symlinks=20when=20?=
- =?UTF-8?q?finding=20liblldb?=
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Various dependencies are symlinked together into the Swift toolchain in
-Nixpkgs. If LLDB resolves the location of liblldb, it will always find
-it in the LLDB derivation’s output, which prevents finding the Swift
-toolchain when running the Swift REPL.
----
- include/lldb/Host/Host.h            | 2 +-
- source/Host/common/Host.cpp         | 6 ++++--
- source/Host/common/HostInfoBase.cpp | 6 +++++-
- source/Host/windows/Host.cpp        | 2 +-
- 4 files changed, 11 insertions(+), 5 deletions(-)
-
-diff --git a/include/lldb/Host/Host.h b/include/lldb/Host/Host.h
-index 23d5383163ff..4a17900be75d 100644
---- a/include/lldb/Host/Host.h
-+++ b/include/lldb/Host/Host.h
-@@ -120,7 +120,7 @@ public:
-   ///     \b A file spec with the module that contains \a host_addr,
-   ///     which may be invalid if \a host_addr doesn't fall into
-   ///     any valid module address range.
--  static FileSpec GetModuleFileSpecForHostAddress(const void *host_addr);
-+  static FileSpec GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath = true);
- 
-   /// If you have an executable that is in a bundle and want to get back to
-   /// the bundle directory from the path itself, this function will change a
-diff --git a/source/Host/common/Host.cpp b/source/Host/common/Host.cpp
-index 04380c6255f1..2510f2d7b54e 100644
---- a/source/Host/common/Host.cpp
-+++ b/source/Host/common/Host.cpp
-@@ -344,14 +344,16 @@ bool Host::ResolveExecutableInBundle(FileSpec &file) { return false; }
- 
- #ifndef _WIN32
- 
--FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr) {
-+FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath) {
-   FileSpec module_filespec;
- #if !defined(__ANDROID__)
-   Dl_info info;
-   if (::dladdr(host_addr, &info)) {
-     if (info.dli_fname) {
-       module_filespec.SetFile(info.dli_fname, FileSpec::Style::native);
--      FileSystem::Instance().Resolve(module_filespec);
-+      if (resolvePath) {
-+        FileSystem::Instance().Resolve(module_filespec);
-+      }
-     }
-   }
- #endif
-diff --git a/source/Host/common/HostInfoBase.cpp b/source/Host/common/HostInfoBase.cpp
-index 5c44c2f38b28..cb10bded1470 100644
---- a/source/Host/common/HostInfoBase.cpp
-+++ b/source/Host/common/HostInfoBase.cpp
-@@ -249,10 +249,14 @@ bool HostInfoBase::ComputeSharedLibraryDirectory(FileSpec &file_spec) {
-   // On other posix systems, we will get .../lib(64|32)?/liblldb.so.
- 
-   FileSpec lldb_file_spec(Host::GetModuleFileSpecForHostAddress(
--      reinterpret_cast<void *>(HostInfoBase::ComputeSharedLibraryDirectory)));
-+      reinterpret_cast<void *>(HostInfoBase::ComputeSharedLibraryDirectory), /* resolvePath */ false));
- 
-+// If g_shlib_dir_helper is set on Linux, it will resolve the symlink, which we don’t want.
-+// Getting the shared library where it is saves ~280 MiB of toolchain closure size.
-+#ifdef _WIN32
-   if (g_shlib_dir_helper)
-     g_shlib_dir_helper(lldb_file_spec);
-+#endif
- 
-   // Remove the filename so that this FileSpec only represents the directory.
-   file_spec.SetDirectory(lldb_file_spec.GetDirectory());
-diff --git a/source/Host/windows/Host.cpp b/source/Host/windows/Host.cpp
-index e8973a3fb937..5955cf742059 100644
---- a/source/Host/windows/Host.cpp
-+++ b/source/Host/windows/Host.cpp
-@@ -113,7 +113,7 @@ void Host::Kill(lldb::pid_t pid, int signo) {
- 
- const char *Host::GetSignalAsCString(int signo) { return NULL; }
- 
--FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr) {
-+FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath) {
-   FileSpec module_filespec;
- 
-   HMODULE hmodule = NULL;
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0002-Link-lldb-server-to-swiftCore.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0002-Link-lldb-server-to-swiftCore.patch
deleted file mode 100644
index c3f28dc62cf2..000000000000
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0002-Link-lldb-server-to-swiftCore.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Wed, 22 Jul 2026 21:02:05 -0400
-Subject: [PATCH 2/5] Link lldb-server to swiftCore
-
-Fixes a missing symbol error when linking lldb-server on Linux:
-
-    ld.bfd: <swift^compilerLibs>/lib/libswiftASTGen.a(LexicalLookup.swift.o): undefined reference to symbol '$ss10SetAlgebraP9formUnionyyxnFTq'
-    ld.bfd: <stdlib>/lib/libswiftCore.so: error adding symbols: DSO missing from command line
----
- tools/lldb-server/CMakeLists.txt | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/tools/lldb-server/CMakeLists.txt b/tools/lldb-server/CMakeLists.txt
-index 37476470daf9..d703ec736930 100644
---- a/tools/lldb-server/CMakeLists.txt
-+++ b/tools/lldb-server/CMakeLists.txt
-@@ -63,6 +63,7 @@ add_lldb_tool(lldb-server
-       lldbPluginInstructionMIPS64
-       lldbPluginInstructionRISCV
-       ${LLDB_SYSTEM_LIBS}
-+      swiftCore
- )
- 
- add_dependencies(lldb-server
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
deleted file mode 100644
index bb09f8b714d4..000000000000
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
+++ /dev/null
@@ -1,91 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Wed, 5 Aug 2026 07:36:33 -0400
-Subject: [PATCH 3/5] =?UTF-8?q?Don=E2=80=99t=20follow=20symlinks=20when=20?=
- =?UTF-8?q?finding=20liblldb?=
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Various dependencies are symlinked together into the Swift toolchain in
-Nixpkgs. If LLDB resolves the location of liblldb, it will always find
-it in the LLDB derivation’s output, which prevents finding the Swift
-toolchain when running the Swift REPL.
----
- include/lldb/Host/Host.h            | 2 +-
- source/Host/common/Host.cpp         | 6 ++++--
- source/Host/common/HostInfoBase.cpp | 6 +++++-
- source/Host/windows/Host.cpp        | 2 +-
- 4 files changed, 11 insertions(+), 5 deletions(-)
-
-diff --git a/include/lldb/Host/Host.h b/include/lldb/Host/Host.h
-index 4e19d15b0674..60ff13617e0f 100644
---- a/include/lldb/Host/Host.h
-+++ b/include/lldb/Host/Host.h
-@@ -139,7 +139,7 @@ public:
-   ///     \b A file spec with the module that contains \a host_addr,
-   ///     which may be invalid if \a host_addr doesn't fall into
-   ///     any valid module address range.
--  static FileSpec GetModuleFileSpecForHostAddress(const void *host_addr);
-+  static FileSpec GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath = true);
- 
-   /// If you have an executable that is in a bundle and want to get back to
-   /// the bundle directory from the path itself, this function will change a
-diff --git a/source/Host/common/Host.cpp b/source/Host/common/Host.cpp
-index 5992b54318f7..ef2f0d994b7a 100644
---- a/source/Host/common/Host.cpp
-+++ b/source/Host/common/Host.cpp
-@@ -343,13 +343,15 @@ bool Host::ResolveExecutableInBundle(FileSpec &file) { return false; }
- 
- #ifndef _WIN32
- 
--FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr) {
-+FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath) {
-   FileSpec module_filespec;
-   Dl_info info;
-   if (::dladdr(host_addr, &info)) {
-     if (info.dli_fname) {
-       module_filespec.SetFile(info.dli_fname, FileSpec::Style::native);
--      FileSystem::Instance().Resolve(module_filespec);
-+      if (resolvePath) {
-+        FileSystem::Instance().Resolve(module_filespec);
-+      }
-     }
-   }
-   return module_filespec;
-diff --git a/source/Host/common/HostInfoBase.cpp b/source/Host/common/HostInfoBase.cpp
-index 89dfe4a9e9ba..fc1e9926717e 100644
---- a/source/Host/common/HostInfoBase.cpp
-+++ b/source/Host/common/HostInfoBase.cpp
-@@ -251,10 +251,14 @@ bool HostInfoBase::ComputeSharedLibraryDirectory(FileSpec &file_spec) {
-   // On other posix systems, we will get .../lib(64|32)?/liblldb.so.
- 
-   FileSpec lldb_file_spec(Host::GetModuleFileSpecForHostAddress(
--      reinterpret_cast<void *>(HostInfoBase::ComputeSharedLibraryDirectory)));
-+      reinterpret_cast<void *>(HostInfoBase::ComputeSharedLibraryDirectory), /* resolvePath */ false));
- 
-+// If g_shlib_dir_helper is set on Linux, it will resolve the symlink, which we don’t want.
-+// Getting the shared library where it is saves ~280 MiB of toolchain closure size.
-+#ifdef _WIN32
-   if (g_shlib_dir_helper)
-     g_shlib_dir_helper(lldb_file_spec);
-+#endif
- 
-   // Remove the filename so that this FileSpec only represents the directory.
-   file_spec.SetDirectory(lldb_file_spec.GetDirectory());
-diff --git a/source/Host/windows/Host.cpp b/source/Host/windows/Host.cpp
-index a7369e7eade3..455514366380 100644
---- a/source/Host/windows/Host.cpp
-+++ b/source/Host/windows/Host.cpp
-@@ -110,7 +110,7 @@ void Host::Kill(lldb::pid_t pid, int signo) {
- 
- const char *Host::GetSignalAsCString(int signo) { return NULL; }
- 
--FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr) {
-+FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath) {
-   FileSpec module_filespec;
- 
-   HMODULE hmodule = NULL;
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch
deleted file mode 100644
index c80b9baf31f7..000000000000
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/21/lldb/0004-Use-the-LLDB-executable-path-to-find-the-stdlib.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 5 Sep 2026 08:24:48 -0400
-Subject: [PATCH 4/5] Use the LLDB executable path to find the stdlib
-
-dyld always resolves symlinks when loading an image, which prevents
-`GetModuleFileSpecForHostAddress` from returning the unresolved path to
-`liblldb.dylib`. We could break the symlink by copying the dylib, but
-that would make the closure much larger. Fortunately, we can use the
-path of the LLDB executable, which will need to be copied into the
-toolchain anyway for other reasons.
----
- source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp b/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp
-index 243ca53aa080..080bc9c49d7a 100644
---- a/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp
-+++ b/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp
-@@ -79,8 +79,8 @@ FileSpec HostInfoMacOSX::GetSwiftResourceDir() {
-   static std::once_flag g_once_flag;
-   static FileSpec g_swift_resource_dir;
-   std::call_once(g_once_flag, []() {
--    FileSpec lldb_file_spec = HostInfo::GetShlibDir();
--    ComputeSwiftResourceDirectory(lldb_file_spec, g_swift_resource_dir, true);
-+    auto exe_path = HostInfoMacOSX::GetProgramFileSpec().CopyByRemovingLastPathComponent();
-+    ComputeSwiftResourceDirectory(exe_path, g_swift_resource_dir, true);
-     Log *log = GetLog(LLDBLog::Host);
-     LLDB_LOG(log, "swift dir -> '{0}'", g_swift_resource_dir);
-   });
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lldb/0002-Link-lldb-server-to-swiftCore.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
new file mode 100644
index 000000000000..c3f28dc62cf2
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
@@ -0,0 +1,28 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 22 Jul 2026 21:02:05 -0400
+Subject: [PATCH 2/5] Link lldb-server to swiftCore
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
+index 37476470daf9..d703ec736930 100644
+--- a/tools/lldb-server/CMakeLists.txt
++++ b/tools/lldb-server/CMakeLists.txt
+@@ -63,6 +63,7 @@ add_lldb_tool(lldb-server
+       lldbPluginInstructionMIPS64
+       lldbPluginInstructionRISCV
+       ${LLDB_SYSTEM_LIBS}
++      swiftCore
+ )
+ 
+ add_dependencies(lldb-server
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
new file mode 100644
index 000000000000..bb09f8b714d4
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch
@@ -0,0 +1,91 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 5 Aug 2026 07:36:33 -0400
+Subject: [PATCH 3/5] =?UTF-8?q?Don=E2=80=99t=20follow=20symlinks=20when=20?=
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
+index 4e19d15b0674..60ff13617e0f 100644
+--- a/include/lldb/Host/Host.h
++++ b/include/lldb/Host/Host.h
+@@ -139,7 +139,7 @@ public:
+   ///     \b A file spec with the module that contains \a host_addr,
+   ///     which may be invalid if \a host_addr doesn't fall into
+   ///     any valid module address range.
+-  static FileSpec GetModuleFileSpecForHostAddress(const void *host_addr);
++  static FileSpec GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath = true);
+ 
+   /// If you have an executable that is in a bundle and want to get back to
+   /// the bundle directory from the path itself, this function will change a
+diff --git a/source/Host/common/Host.cpp b/source/Host/common/Host.cpp
+index 5992b54318f7..ef2f0d994b7a 100644
+--- a/source/Host/common/Host.cpp
++++ b/source/Host/common/Host.cpp
+@@ -343,13 +343,15 @@ bool Host::ResolveExecutableInBundle(FileSpec &file) { return false; }
+ 
+ #ifndef _WIN32
+ 
+-FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr) {
++FileSpec Host::GetModuleFileSpecForHostAddress(const void *host_addr, bool resolvePath) {
+   FileSpec module_filespec;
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
+   return module_filespec;
+diff --git a/source/Host/common/HostInfoBase.cpp b/source/Host/common/HostInfoBase.cpp
+index 89dfe4a9e9ba..fc1e9926717e 100644
+--- a/source/Host/common/HostInfoBase.cpp
++++ b/source/Host/common/HostInfoBase.cpp
+@@ -251,10 +251,14 @@ bool HostInfoBase::ComputeSharedLibraryDirectory(FileSpec &file_spec) {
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
+index a7369e7eade3..455514366380 100644
+--- a/source/Host/windows/Host.cpp
++++ b/source/Host/windows/Host.cpp
+@@ -110,7 +110,7 @@ void Host::Kill(lldb::pid_t pid, int signo) {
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
