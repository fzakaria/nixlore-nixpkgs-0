From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/82] swiftPackages.swiftc: bug fixes and improvements to Nix flags handling
Date: Wed, 14 Oct 2026 12:58:02 +0000
Message-ID: <574002.patch.50a9fd52fa41@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/50a9fd52fa41ea0696f8bcc8cc5b9293f5f4da89
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Look for `swiftc` in `PATH`. This is needed for Swift Build, which
  invokes the Clang importer. The previous version of this would find
  the `swift-build` binary, assume `clang` was next to it`, then fail to
  load any flags.
- Cache the results of looking up the flags. This fixes the memory leak
  when the invocation args vector is a vector `const char*`. It was
  assumed that this would be called only once, but Swift Build appears
  to invoke the Clang importer multiple times.
---
 .../swift/by-name/sw/swiftc/package.nix       |   1 +
 ...dlib-flags-from-the-wrapped-compiler.patch | 241 ++++++++++++------
 2 files changed, 169 insertions(+), 73 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index 236aca93f157..42801f5520e4 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -471,6 +471,7 @@ stdenv.mkDerivation (finalAttrs: {
       ''
       + lib.optionalString (lib.versionAtLeast finalAttrs.version "6.3") ''
         swiftLibsDeps+=(
+          libnixpkgsStuff
           libswiftBasicSwift
         )
       ''
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
index 952957374407..9c136c033303 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -15,16 +15,139 @@ negative affects on every package that wants to use Swift and compile
 C++ code. The C++ library must be removed from the standard platform
 configuration, which makes adding Swift as a dependency too disruptive.
 ---
- lib/ClangImporter/ClangImporter.cpp     |  8 ++++
- lib/ClangImporter/ClangIncludePaths.cpp |  9 +++++
- lib/ClangImporter/ClangIncludePaths.h   | 51 +++++++++++++++++++++++++
- 3 files changed, 68 insertions(+)
+ include/swift/Nixpkgs/NixCC.h           | 76 +++++++++++++++++++++++++
+ lib/CMakeLists.txt                      |  1 +
+ lib/ClangImporter/CMakeLists.txt        |  3 +-
+ lib/ClangImporter/ClangImporter.cpp     |  9 +++
+ lib/ClangImporter/ClangIncludePaths.cpp | 10 ++++
+ lib/Nixpkgs/CMakeLists.txt              |  4 ++
+ lib/Nixpkgs/NixCC.cpp                   | 15 +++++
+ 7 files changed, 117 insertions(+), 1 deletion(-)
+ create mode 100644 include/swift/Nixpkgs/NixCC.h
+ create mode 100644 lib/Nixpkgs/CMakeLists.txt
+ create mode 100644 lib/Nixpkgs/NixCC.cpp
 
+diff --git a/include/swift/Nixpkgs/NixCC.h b/include/swift/Nixpkgs/NixCC.h
+new file mode 100644
+index 00000000000..4669c2c4486
+--- /dev/null
++++ b/include/swift/Nixpkgs/NixCC.h
+@@ -0,0 +1,76 @@
++// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
++#pragma once
++
++#include "llvm/ADT/StringRef.h"
++#include "llvm/Support/CommandLine.h"
++#include "llvm/Support/FileSystem.h"
++#include "llvm/Support/Process.h"
++#include "llvm/Support/VirtualFileSystem.h"
++
++#include <filesystem>
++#include <functional>
++#include <unordered_map>
++#include <optional>
++#include <string>
++
++using nixsupportcache_t = std::unordered_map<std::string, std::vector<std::string>>;
++extern void accessNixSupportCache(std::function<void(nixsupportcache_t&)>&& fn);
++
++template<typename T>
++void addFlagsFromNixCC(std::vector<T> &invocationArgStrs, const char* flagFile) {
++  if (flagFile == nullptr) return;
++  const std::string flagFileName{flagFile};
++  
++  accessNixSupportCache([&](nixsupportcache_t& nixSupportCache) {
++    const auto [argIterator, didInsert] = nixSupportCache.insert({flagFileName, std::vector<std::string>{}});
++    auto& argVector = argIterator->second;
++
++    if (didInsert) {
++      // Prefer the `clang` next to the running binary but fall back to the one next to `swift` on the path.
++      std::function<std::optional<std::string>()> paths[] = {
++        []() -> std::optional<std::string> {
++          auto result = llvm::sys::fs::getMainExecutable(nullptr, nullptr);
++          if (result == "") return {}; else return result;
++        },
++        []() { return llvm::sys::Process::FindInEnvPath("PATH", "swiftc"); },
++      };
++
++      llvm::BumpPtrAllocator allocator;
++      llvm::StringSaver saver(allocator);
++
++      for (const auto& maybePathFn : paths) {
++        auto maybePath = maybePathFn();
++        if (!maybePath.has_value()) continue;
++        
++        const std::filesystem::path path = maybePath.value();
++        const auto clang = path.parent_path() / "clang";
++
++        if (exists(clang)) {
++          const auto realClang = canonical(clang);
++          const auto flagFilePath = realClang.parent_path().parent_path() / "nix-support" / flagFileName;
++          
++          // Treat `flagFile` as a response file for Clang. Because Clang expects response
++          // files to be expanded already at this point, it has to be expanded manually.
++          if (auto buffer = llvm::vfs::getRealFileSystem()->getBufferForFile(llvm::StringRef(flagFilePath))) {
++            const auto contents = (*buffer)->getMemBufferRef().getBuffer();
++
++            llvm::SmallVector<const char*> args;
++            llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
++
++            for (const auto& arg : args) {
++              argVector.emplace_back(arg);
++            }
++
++            break; // We have an `argVector` with the args. Short-circuit the loop and don’t check further.
++          }
++        }
++      }
++    }
++    
++    // At this point, `argVector` is either the cached vector or the freshly populated one.
++    // Either way, it has the requested flags.
++    for (const auto& arg : argVector) {
++      invocationArgStrs.emplace_back(arg.c_str());
++    }
++  });
++}
+diff --git a/lib/CMakeLists.txt b/lib/CMakeLists.txt
+index fe5b2c4c867..c8037f3baae 100644
+--- a/lib/CMakeLists.txt
++++ b/lib/CMakeLists.txt
+@@ -58,6 +58,7 @@ add_subdirectory(Localization)
+ add_subdirectory(Macros)
+ add_subdirectory(Markup)
+ add_subdirectory(Migrator)
++add_subdirectory(Nixpkgs)
+ add_subdirectory(Option)
+ add_subdirectory(Parse)
+ add_subdirectory(PrintAsClang)
+diff --git a/lib/ClangImporter/CMakeLists.txt b/lib/ClangImporter/CMakeLists.txt
+index 2eb5b1fa131..adfdb95a912 100644
+--- a/lib/ClangImporter/CMakeLists.txt
++++ b/lib/ClangImporter/CMakeLists.txt
+@@ -36,7 +36,8 @@ add_swift_host_library(swiftClangImporter STATIC
+ target_link_libraries(swiftClangImporter PRIVATE
+   swiftAST
+   swiftParse
+-  clangTooling)
++  clangTooling
++  nixpkgsStuff)
+ 
+ target_link_libraries(swiftClangImporter INTERFACE
+   clangDependencyScanning)
 diff --git a/lib/ClangImporter/ClangImporter.cpp b/lib/ClangImporter/ClangImporter.cpp
-index 2815b8baf4c..fcc047c9a18 100644
+index 2815b8baf4c..9f3f44a3f25 100644
 --- a/lib/ClangImporter/ClangImporter.cpp
 +++ b/lib/ClangImporter/ClangImporter.cpp
-@@ -624,6 +624,14 @@ void importer::getNormalInvocationArguments(
+@@ -50,6 +50,7 @@
+ #include "swift/ClangImporter/ClangImporterRequests.h"
+ #include "swift/ClangImporter/ClangModule.h"
+ #include "swift/Frontend/CachingUtils.h"
++#include "swift/Nixpkgs/NixCC.h"
+ #include "swift/Parse/ParseVersion.h"
+ #include "swift/Strings.h"
+ #include "swift/Subsystems.h"
+@@ -624,6 +625,14 @@ void importer::getNormalInvocationArguments(
      });
    }
  
@@ -40,10 +163,18 @@ index 2815b8baf4c..fcc047c9a18 100644
      if (auto path = getCxxShimModuleMapPath(searchPathOpts, LangOpts, triple)) {
        invocationArgStrs.push_back((Twine("-fmodule-map-file=") + *path).str());
 diff --git a/lib/ClangImporter/ClangIncludePaths.cpp b/lib/ClangImporter/ClangIncludePaths.cpp
-index 5bc725811f7..875f5be1024 100644
+index 5bc725811f7..cd1f5814b89 100644
 --- a/lib/ClangImporter/ClangIncludePaths.cpp
 +++ b/lib/ClangImporter/ClangIncludePaths.cpp
-@@ -191,6 +191,15 @@ ClangImporter::createClangArgs(const ClangImporterOptions &ClangImporterOpts,
+@@ -18,6 +18,7 @@
+ #include "swift/Basic/Assertions.h"
+ #include "swift/Basic/Platform.h"
+ #include "swift/ClangImporter/ClangImporter.h"
++#include "swift/Nixpkgs/NixCC.h"
+ #include "clang/Driver/Driver.h"
+ #include "clang/Driver/ToolChain.h"
+ #include "clang/Frontend/CompilerInstance.h"
+@@ -191,6 +192,15 @@ ClangImporter::createClangArgs(const ClangImporterOptions &ClangImporterOpts,
    for (const auto &each : ClangImporterOpts.ExtraArgs) {
      clangArgs.push_back(each.c_str());
    }
@@ -59,73 +190,37 @@ index 5bc725811f7..875f5be1024 100644
    llvm::opt::InputArgList clangDriverArgs =
        parseClangDriverArgs(clangDriver, clangArgs);
    // If a sysroot was explicitly passed to Swift, make sure to pass it to the
-diff --git a/lib/ClangImporter/ClangIncludePaths.h b/lib/ClangImporter/ClangIncludePaths.h
-index 7f08397fa7d..69be98357d9 100644
---- a/lib/ClangImporter/ClangIncludePaths.h
-+++ b/lib/ClangImporter/ClangIncludePaths.h
-@@ -14,6 +14,8 @@
- #define SWIFT_CLANG_INCLUDE_PATHS_H
- 
- #include "swift/AST/ASTContext.h"
-+#include "llvm/ADT/StringRef.h"
-+#include "llvm/Support/CommandLine.h"
- 
- namespace swift {
- 
-@@ -23,4 +25,53 @@ getCxxShimModuleMapPath(SearchPathOptions &opts, const LangOptions &langOpts,
- 
- } // namespace swift
- 
-+template<typename T>
-+void addFlagsFromNixCC(std::vector<T> &invocationArgStrs, const char* flagFile) {
-+  auto swiftPath = llvm::sys::fs::getMainExecutable(nullptr, nullptr);
+diff --git a/lib/Nixpkgs/CMakeLists.txt b/lib/Nixpkgs/CMakeLists.txt
+new file mode 100644
+index 00000000000..691ce9f4427
+--- /dev/null
++++ b/lib/Nixpkgs/CMakeLists.txt
+@@ -0,0 +1,4 @@
++# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 +
-+  if (swiftPath != "") {
-+    llvm::BumpPtrAllocator allocator;
-+    llvm::StringSaver saver(allocator);
-+    
-+    // Read `flagFile` from Clang’s `nix-support` folder by finding it relative to the store
-+    // location of `clang`, which is expected to be adjacent to Swift in `$out/bin`.
-+    llvm::SmallString<256> clangPath = llvm::StringRef(swiftPath);
-+    llvm::sys::path::remove_filename(clangPath);
-+    llvm::sys::path::append(clangPath, "clang");
-+    
-+    llvm::SmallString<256> path;
-+   
-+    // This shouldn’t happen, but if `real_path` fails to resolve `clang`, give up.
-+    if (llvm::sys::fs::real_path(clangPath, path, /*expand_tilde*/ true)) { return; }
-+
-+    llvm::sys::path::remove_filename(path);
-+    llvm::sys::path::remove_filename(path);
-+    llvm::sys::path::append(path, "nix-support", flagFile);
-+
-+    // Treat `flagFile` as a response file for Clang. Because Clang expects response
-+    // files to be expanded already at this point, it has to be expanded manually.
-+    if (auto buffer = llvm::vfs::getRealFileSystem()->getBufferForFile(path)) {
-+      auto contents = (*buffer)->getMemBufferRef().getBuffer();
-+      llvm::SmallVector<const char*> args;
-+#if _WIN32
-+      llvm::cl::TokenizeWindowsCommandLineNoCopy(contents, saver, args);
-+#else
-+      llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
-+#endif
-+      for (auto arg : args) {
-+        auto arg_str = [&arg = arg]() constexpr {
-+          if constexpr (std::is_same<T, const char *>::value) {
-+            // This leaks, but there doesn’t seem to be a better way.
-+            auto len = std::strlen(arg) + 1;
-+            return std::strncpy(new char[len], arg, len);
-+          } else {
-+            return arg;
-+          }
-+        }();
-+        invocationArgStrs.push_back(arg_str);
-+      }
-+    }
-+  }
-+}
++add_swift_host_library(nixpkgsStuff STATIC
++  NixCC.cpp)
+diff --git a/lib/Nixpkgs/NixCC.cpp b/lib/Nixpkgs/NixCC.cpp
+new file mode 100644
+index 00000000000..7df2071dd28
+--- /dev/null
++++ b/lib/Nixpkgs/NixCC.cpp
+@@ -0,0 +1,15 @@
++// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
++#include "swift/Nixpkgs/NixCC.h"
++
++#include <functional>
++#include <map>
++#include <mutex>
++#include <string>
 +
- #endif // SWIFT_CLANG_INCLUDE_PATHS_H
++static nixsupportcache_t NixSupportCache;
++
++extern void accessNixSupportCache(std::function<void(nixsupportcache_t&)>&& fn) {
++  static std::mutex nixSupportCacheMutex;
++  std::lock_guard<std::mutex> lock{nixSupportCacheMutex};
++  fn(NixSupportCache);
++}
 -- 
 2.54.0
 
