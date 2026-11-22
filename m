From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swiftc: move NixCC flags implementation to its own file
Date: Sun, 22 Nov 2026 13:44:55 +0000
Message-ID: <591734.patch.44100b62c6eb@nixpkgs.nixlore.dev>
In-Reply-To: <591734@nixpkgs.nixlore.dev>
References: <591734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591734/commits/44100b62c6eb9883e302d0f742bbf62f59e641da
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is primarily non-functional. It enables faster local
iteration when working on it, and it allows us to use newer C++ standard
library features should we need them in the future.
---
 ...dlib-flags-from-the-wrapped-compiler.patch | 167 +++++++++---------
 1 file changed, 79 insertions(+), 88 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
index 2e97631bbf58..a397f7ad9d90 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -1,7 +1,7 @@
 From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Randy Eckenrode <randy@largeandhighquality.com>
 Date: Sun, 4 Jan 2026 14:37:05 -0500
-Subject: [PATCH 1/9] Read C and C++ stdlib flags from the wrapped compiler
+Subject: [PATCH 01/11] Read C and C++ stdlib flags from the wrapped compiler
 MIME-Version: 1.0
 Content-Type: text/plain; charset=UTF-8
 Content-Transfer-Encoding: 8bit
@@ -15,43 +15,41 @@ negative affects on every package that wants to use Swift and compile
 C++ code. The C++ library must be removed from the standard platform
 configuration, which makes adding Swift as a dependency too disruptive.
 ---
- include/swift/Nixpkgs/NixCC.h           | 86 +++++++++++++++++++++++++
+ include/swift/Nixpkgs/NixCC.h           | 28 +++++++++++
  lib/CMakeLists.txt                      |  1 +
  lib/ClangImporter/CMakeLists.txt        |  3 +-
  lib/ClangImporter/ClangImporter.cpp     | 11 ++++
- lib/ClangImporter/ClangIncludePaths.cpp | 12 ++++
+ lib/ClangImporter/ClangIncludePaths.cpp | 12 +++++
  lib/Nixpkgs/CMakeLists.txt              |  4 ++
- lib/Nixpkgs/NixCC.cpp                   | 15 +++++
- 7 files changed, 131 insertions(+), 1 deletion(-)
+ lib/Nixpkgs/NixCC.cpp                   | 67 +++++++++++++++++++++++++
+ 7 files changed, 125 insertions(+), 1 deletion(-)
  create mode 100644 include/swift/Nixpkgs/NixCC.h
  create mode 100644 lib/Nixpkgs/CMakeLists.txt
  create mode 100644 lib/Nixpkgs/NixCC.cpp
 
 diff --git a/include/swift/Nixpkgs/NixCC.h b/include/swift/Nixpkgs/NixCC.h
 new file mode 100644
-index 00000000000..dfb1aadfeae
+index 00000000000..d19fac1d4b3
 --- /dev/null
 +++ b/include/swift/Nixpkgs/NixCC.h
-@@ -0,0 +1,86 @@
+@@ -0,0 +1,28 @@
 +// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 +#pragma once
 +
-+#include "llvm/ADT/StringRef.h"
-+#include "llvm/Support/CommandLine.h"
-+#include "llvm/Support/FileSystem.h"
-+#include "llvm/Support/Process.h"
-+#include "llvm/Support/VirtualFileSystem.h"
-+#include "llvm/TargetParser/Host.h"
-+#include "llvm/TargetParser/Triple.h"
-+
-+#include <filesystem>
-+#include <functional>
-+#include <unordered_map>
-+#include <optional>
 +#include <string>
++#include <vector>
 +
-+using nixsupportcache_t = std::unordered_map<std::string, std::vector<std::string>>;
-+extern void accessNixSupportCache(std::function<void(nixsupportcache_t&)>&& fn);
++extern const std::vector<std::string>& getFlagsFromNixCC(const std::string &flagFileName);
++
++template<typename T>
++void addFlagsFromNixCC(std::vector<T> &invocationArgStrs, const char* flagFile) {
++  if (flagFile == nullptr) return;
++  
++  const std::string flagFileName{flagFile};
++  for (const auto& arg : getFlagsFromNixCC(flagFileName)) {
++    invocationArgStrs.emplace_back(arg.c_str());
++  }
++}
 +
 +inline bool isWrappedCompilerTarget(const llvm::Triple &triple) {
 +  const llvm::Triple wrapped{llvm::sys::getDefaultTargetTriple()};
@@ -60,65 +58,6 @@ index 00000000000..dfb1aadfeae
 +  if (wrapped.isMacOSX()) return triple.isMacOSX();
 +  return triple.getOS() == wrapped.getOS();
 +}
-+
-+template<typename T>
-+void addFlagsFromNixCC(std::vector<T> &invocationArgStrs, const char* flagFile) {
-+  if (flagFile == nullptr) return;
-+  const std::string flagFileName{flagFile};
-+  
-+  accessNixSupportCache([&](nixsupportcache_t& nixSupportCache) {
-+    const auto [argIterator, didInsert] = nixSupportCache.insert({flagFileName, std::vector<std::string>{}});
-+    auto& argVector = argIterator->second;
-+
-+    if (didInsert) {
-+      // Prefer the `clang` next to the running binary but fall back to the one next to `swift` on the path.
-+      std::function<std::optional<std::string>()> paths[] = {
-+        []() -> std::optional<std::string> {
-+          auto result = llvm::sys::fs::getMainExecutable(nullptr, nullptr);
-+          if (result == "") return {}; else return result;
-+        },
-+        []() { return llvm::sys::Process::FindInEnvPath("PATH", "swiftc"); },
-+      };
-+
-+      llvm::BumpPtrAllocator allocator;
-+      llvm::StringSaver saver(allocator);
-+
-+      for (const auto& maybePathFn : paths) {
-+        auto maybePath = maybePathFn();
-+        if (!maybePath.has_value()) continue;
-+        
-+        const std::filesystem::path path = maybePath.value();
-+        const auto clang = path.parent_path() / "clang";
-+
-+        if (exists(clang)) {
-+          const auto realClang = canonical(clang);
-+          const auto flagFilePath = realClang.parent_path().parent_path() / "nix-support" / flagFileName;
-+          
-+          // Treat `flagFile` as a response file for Clang. Because Clang expects response
-+          // files to be expanded already at this point, it has to be expanded manually.
-+          if (auto buffer = llvm::vfs::getRealFileSystem()->getBufferForFile(llvm::StringRef(flagFilePath))) {
-+            const auto contents = (*buffer)->getMemBufferRef().getBuffer();
-+
-+            llvm::SmallVector<const char*> args;
-+            llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
-+
-+            for (const auto& arg : args) {
-+              argVector.emplace_back(arg);
-+            }
-+
-+            break; // We have an `argVector` with the args. Short-circuit the loop and don’t check further.
-+          }
-+        }
-+      }
-+    }
-+    
-+    // At this point, `argVector` is either the cached vector or the freshly populated one.
-+    // Either way, it has the requested flags.
-+    for (const auto& arg : argVector) {
-+      invocationArgStrs.emplace_back(arg.c_str());
-+    }
-+  });
-+}
 diff --git a/lib/CMakeLists.txt b/lib/CMakeLists.txt
 index fe5b2c4c867..c8037f3baae 100644
 --- a/lib/CMakeLists.txt
@@ -216,25 +155,77 @@ index 00000000000..691ce9f4427
 +  NixCC.cpp)
 diff --git a/lib/Nixpkgs/NixCC.cpp b/lib/Nixpkgs/NixCC.cpp
 new file mode 100644
-index 00000000000..7df2071dd28
+index 00000000000..42fda3555ca
 --- /dev/null
 +++ b/lib/Nixpkgs/NixCC.cpp
-@@ -0,0 +1,15 @@
+@@ -0,0 +1,67 @@
 +// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 +#include "swift/Nixpkgs/NixCC.h"
 +
++#include "llvm/ADT/StringRef.h"
++#include "llvm/Support/CommandLine.h"
++#include "llvm/Support/FileSystem.h"
++#include "llvm/Support/Process.h"
++#include "llvm/Support/VirtualFileSystem.h"
++
++#include <filesystem>
 +#include <functional>
-+#include <map>
++#include <optional>
 +#include <mutex>
-+#include <string>
 +
-+static nixsupportcache_t NixSupportCache;
++static std::unordered_map<std::string, std::vector<std::string>> NixSupportCache;
 +
-+extern void accessNixSupportCache(std::function<void(nixsupportcache_t&)>&& fn) {
++const std::vector<std::string>& getFlagsFromNixCC(const std::string &flagFileName) {
 +  static std::mutex nixSupportCacheMutex;
 +  std::lock_guard<std::mutex> lock{nixSupportCacheMutex};
-+  fn(NixSupportCache);
++
++  const auto [argIterator, didInsert] = NixSupportCache.insert({flagFileName, std::vector<std::string>{}});
++  auto& argVector = argIterator->second;
++
++  if (didInsert) {
++    // Prefer the `clang` next to the running binary but fall back to the one next to `swift` on the path.
++    std::function<std::optional<std::string>()> paths[] = {
++      []() -> std::optional<std::string> {
++        auto result = llvm::sys::fs::getMainExecutable(nullptr, nullptr);
++        if (result == "") return {}; else return result;
++      },
++      []() { return llvm::sys::Process::FindInEnvPath("PATH", "swiftc"); },
++    };
++
++    llvm::BumpPtrAllocator allocator;
++    llvm::StringSaver saver(allocator);
++
++    for (const auto& maybePathFn : paths) {
++      auto maybePath = maybePathFn();
++      if (!maybePath.has_value()) continue;
++      
++      const std::filesystem::path path = maybePath.value();
++      const auto clang = path.parent_path() / "clang";
++
++      if (exists(clang)) {
++        const auto realClang = canonical(clang);
++        const auto flagFilePath = realClang.parent_path().parent_path() / "nix-support" / flagFileName;
++        
++        // Treat `flagFile` as a response file for Clang. Because Clang expects response
++        // files to be expanded already at this point, it has to be expanded manually.
++        if (auto buffer = llvm::vfs::getRealFileSystem()->getBufferForFile(llvm::StringRef(flagFilePath))) {
++          const auto contents = (*buffer)->getMemBufferRef().getBuffer();
++
++          llvm::SmallVector<const char*> args;
++          llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
++
++          for (const auto& arg : args) {
++            argVector.emplace_back(arg);
++          }
++
++          break; // We have an `argVector` with the args. Short-circuit the loop and don’t check further.
++        }
++      }
++    }
++  }
++
++  return argVector;
 +}
 -- 
-2.54.0
+2.56.0
 
