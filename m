From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/82] swiftPackages.swiftc: unconditionally load C++ flags from nix-support
Date: Wed, 14 Oct 2026 12:58:03 +0000
Message-ID: <574002.patch.5ab46755bfe7@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/5ab46755bfe76a2cf79c3819902c38914a609ec7
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aligns Swift 6.2.4 with Swift 6.4.0. The primary goal is to
simplify the patch to make future updates easier.
---
 ...dlib-flags-from-the-wrapped-compiler.patch | 95 +++----------------
 ...ind-the-separate-stdlib-and-framewor.patch | 49 ----------
 2 files changed, 15 insertions(+), 129 deletions(-)
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
index 7f8aacde44a1..7f6ac57da11d 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -15,60 +15,35 @@ negative affects on every package that wants to use Swift and compile
 C++ code. The C++ library must be removed from the standard platform
 configuration, which makes adding Swift as a dependency too disruptive.
 ---
- include/swift/ClangImporter/ClangImporter.h |  3 +-
- lib/ClangImporter/ClangImporter.cpp         |  8 ++++
- lib/ClangImporter/ClangIncludePaths.cpp     | 18 ++++++--
- lib/ClangImporter/ClangIncludePaths.h       | 51 +++++++++++++++++++++
- lib/Frontend/CompilerInvocation.cpp         |  2 +-
- 5 files changed, 76 insertions(+), 6 deletions(-)
+ lib/ClangImporter/ClangImporter.cpp     |  8 ++++
+ lib/ClangImporter/ClangIncludePaths.cpp |  9 +++++
+ lib/ClangImporter/ClangIncludePaths.h   | 51 +++++++++++++++++++++++++
+ 3 files changed, 68 insertions(+)
 
-diff --git a/include/swift/ClangImporter/ClangImporter.h b/include/swift/ClangImporter/ClangImporter.h
-index 274c659d54c..d478fbbccec 100644
---- a/include/swift/ClangImporter/ClangImporter.h
-+++ b/include/swift/ClangImporter/ClangImporter.h
-@@ -231,7 +231,8 @@ public:
-   static llvm::opt::InputArgList
-   createClangArgs(const ClangImporterOptions &ClangImporterOpts,
-                   const SearchPathOptions &SearchPathOpts,
--                  clang::driver::Driver &clangDriver);
-+                  clang::driver::Driver &clangDriver,
-+                  bool enableCXXInterop);
- 
-   ClangImporter(const ClangImporter &) = delete;
-   ClangImporter(ClangImporter &&) = delete;
 diff --git a/lib/ClangImporter/ClangImporter.cpp b/lib/ClangImporter/ClangImporter.cpp
-index 47361b38a0f..1b50ea3ab44 100644
+index 47361b38a0f..7c050b8f3e0 100644
 --- a/lib/ClangImporter/ClangImporter.cpp
 +++ b/lib/ClangImporter/ClangImporter.cpp
-@@ -564,7 +564,15 @@ void importer::getNormalInvocationArguments(
+@@ -564,6 +564,14 @@ void importer::getNormalInvocationArguments(
      });
    }
  
 +  // Ensure libc is available. The C standard library is separate from the sysroot
 +  // on most platforms in Nixpkgs. (Darwin is a prominent exception.)
 +  addFlagsFromNixCC(invocationArgStrs, "libc-cflags");
++
++  // Ensure the libc++ headers are available. The C++ standard library is separate
++  // from the sysroot on most platforms in Nixpkgs.
++  addFlagsFromNixCC(invocationArgStrs, "libcxx-cxxflags");
 +  
    if (LangOpts.EnableCXXInterop) {
-+    // Ensure the libc++ headers are available. The C++ standard library is separate
-+    // from the sysroot on most platforms in Nixpkgs.
-+    addFlagsFromNixCC(invocationArgStrs, "libcxx-cxxflags");
-+
      if (auto path = getCxxShimModuleMapPath(searchPathOpts, LangOpts, triple)) {
        invocationArgStrs.push_back((Twine("-fmodule-map-file=") + *path).str());
-     }
 diff --git a/lib/ClangImporter/ClangIncludePaths.cpp b/lib/ClangImporter/ClangIncludePaths.cpp
-index 948b99876f0..b46ec2980f0 100644
+index 948b99876f0..6da199e1f0a 100644
 --- a/lib/ClangImporter/ClangIncludePaths.cpp
 +++ b/lib/ClangImporter/ClangIncludePaths.cpp
-@@ -178,12 +178,22 @@ static std::optional<Path> findFirstIncludeDir(
- llvm::opt::InputArgList
- ClangImporter::createClangArgs(const ClangImporterOptions &ClangImporterOpts,
-                                const SearchPathOptions &SearchPathOpts,
--                               clang::driver::Driver &clangDriver) {
-+                               clang::driver::Driver &clangDriver,
-+                               bool enableCXXInterop) {
-   // Flags passed to Swift with `-Xcc` might affect include paths.
-   std::vector<const char *> clangArgs;
+@@ -184,6 +184,15 @@ ClangImporter::createClangArgs(const ClangImporterOptions &ClangImporterOpts,
    for (const auto &each : ClangImporterOpts.ExtraArgs) {
      clangArgs.push_back(each.c_str());
    }
@@ -77,40 +52,13 @@ index 948b99876f0..b46ec2980f0 100644
 +  // on most platforms in Nixpkgs. (Darwin is a prominent exception.)
 +  addFlagsFromNixCC(clangArgs, "libc-cflags");
 +  
-+  if (enableCXXInterop) {
-+    addFlagsFromNixCC(clangArgs, "libcxx-cxxflags");
-+  }
++  // Ensure the libc++ headers are available. The C++ standard library is separate
++  // from the sysroot on most platforms in Nixpkgs.
++  addFlagsFromNixCC(clangArgs, "libcxx-cxxflags");
 +
    llvm::opt::InputArgList clangDriverArgs =
        parseClangDriverArgs(clangDriver, clangArgs);
    // If an SDK path was explicitly passed to Swift, make sure to pass it to
-@@ -207,7 +217,7 @@ getLibcFileMapping(const ASTContext &ctx, StringRef modulemapFileName,
-   auto [clangDriver, clangDiagEngine] = ClangImporter::createClangDriver(
-       ctx.LangOpts, ctx.ClangImporterOpts, vfs);
-   auto clangDriverArgs = ClangImporter::createClangArgs(
--      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver);
-+      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver, ctx.LangOpts.EnableCXXInterop);
- 
-   llvm::opt::ArgStringList includeArgStrings;
-   const auto &clangToolchain =
-@@ -286,7 +296,7 @@ static void getLibStdCxxFileMapping(
-   auto [clangDriver, clangDiagEngine] = ClangImporter::createClangDriver(
-       ctx.LangOpts, ctx.ClangImporterOpts, vfs);
-   auto clangDriverArgs = ClangImporter::createClangArgs(
--      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver);
-+      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver, ctx.LangOpts.EnableCXXInterop);
- 
-   llvm::opt::ArgStringList stdlibArgStrings;
-   const auto &clangToolchain =
-@@ -467,7 +477,7 @@ void GetWindowsFileMappings(
-   auto [Driver, clangDiagEngine] = ClangImporter::createClangDriver(
-       Context.LangOpts, Context.ClangImporterOpts, driverVFS);
-   const llvm::opt::InputArgList Args = ClangImporter::createClangArgs(
--      Context.ClangImporterOpts, Context.SearchPathOpts, Driver);
-+      Context.ClangImporterOpts, Context.SearchPathOpts, Driver, Context.LangOpts.EnableCXXInterop);
-   const clang::driver::ToolChain &ToolChain = Driver.getToolChain(Args, Triple);
-   llvm::vfs::FileSystem &VFS = ToolChain.getVFS();
- 
 diff --git a/lib/ClangImporter/ClangIncludePaths.h b/lib/ClangImporter/ClangIncludePaths.h
 index 7f08397fa7d..69be98357d9 100644
 --- a/lib/ClangImporter/ClangIncludePaths.h
@@ -178,19 +126,6 @@ index 7f08397fa7d..69be98357d9 100644
 +}
 +
  #endif // SWIFT_CLANG_INCLUDE_PATHS_H
-diff --git a/lib/Frontend/CompilerInvocation.cpp b/lib/Frontend/CompilerInvocation.cpp
-index ed413f2be91..f866b49ba3a 100644
---- a/lib/Frontend/CompilerInvocation.cpp
-+++ b/lib/Frontend/CompilerInvocation.cpp
-@@ -401,7 +401,7 @@ void CompilerInvocation::computeCXXStdlibOptions() {
-     auto [clangDriver, clangDiagEngine] =
-         ClangImporter::createClangDriver(LangOpts, ClangImporterOpts);
-     auto clangDriverArgs = ClangImporter::createClangArgs(
--        ClangImporterOpts, SearchPathOpts, clangDriver);
-+        ClangImporterOpts, SearchPathOpts, clangDriver, LangOpts.EnableCXXInterop);
-     auto &clangToolchain =
-         clangDriver.getToolChain(clangDriverArgs, LangOpts.Target);
-     auto cxxStdlibKind = clangToolchain.GetCXXStdlibType(clangDriverArgs);
 -- 
 2.54.0
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch
deleted file mode 100644
index afc2e5b470a4..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.2/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Wed, 15 Jul 2026 00:02:16 -0400
-Subject: [PATCH 07/10] Help Swift JIT find the separate stdlib and frameworks
-
-This is needed because the stdlib and several frameworks are all built
-separately then symlinked into the final Swift toolchain.
----
- lib/Immediate/Immediate.cpp | 17 +++++++++++++++++
- 1 file changed, 17 insertions(+)
-
-diff --git a/lib/Immediate/Immediate.cpp b/lib/Immediate/Immediate.cpp
-index 7d24b0d473e..bfd8ae3a129 100644
---- a/lib/Immediate/Immediate.cpp
-+++ b/lib/Immediate/Immediate.cpp
-@@ -45,6 +45,8 @@
- #include "llvm/Support/Path.h"
- #include "llvm/Transforms/IPO.h"
- 
-+#include <filesystem>
-+
- // TODO: Replace pass manager
- //       Removed in: d623b2f95fd559901f008a0588dddd0949a8db01
- /* #include "llvm/Transforms/IPO/PassManagerBuilder.h" */
-@@ -83,6 +85,21 @@ static void *loadRuntimeLib(StringRef sharedLibName,
-   for (auto &runtimeLibPath : runtimeLibPaths) {
-     if (void *handle = loadRuntimeLibAtPath(sharedLibName, runtimeLibPath))
-       return handle;
-+    else {
-+      // Runtime libraries may also be located in `lib` for `lib/swift/<platform>`.
-+      std::filesystem::path libPath = runtimeLibPath;
-+      
-+      if (libPath.filename() != "@swiftPlatform@")
-+        continue;
-+      libPath = libPath.parent_path();
-+      
-+      if (libPath.filename() != "swift")
-+        continue;
-+      libPath = libPath.parent_path();
-+      
-+      if (void *handle = loadRuntimeLibAtPath(sharedLibName, libPath.string()))
-+        return handle;
-+    }
-   }
-   return nullptr;
- }
--- 
-2.54.0
-
