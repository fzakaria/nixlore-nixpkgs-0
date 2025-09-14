From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] onetbb: rename from `tbb_2022`
Date: Sun, 14 Sep 2025 19:06:12 +0000
Message-ID: <442977.patch.28afe52ccdec@nixpkgs.nixlore.dev>
In-Reply-To: <442977@nixpkgs.nixlore.dev>
References: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977/commits/28afe52ccdec366a1afd6e642ecd24cbb39c9294
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the upstream name and there doesn’t seem to be a strong
reason to keep around multiple versions now.
---
 .../on/onetbb/fix-32-bit-powerpc-build.patch  | 38 ++++++++
 .../on/onetbb/fix-libtbbmalloc-dlopen.patch   | 69 ++++++++++++++
 pkgs/by-name/on/onetbb/fix-musl-build.patch   | 24 +++++
 pkgs/by-name/on/onetbb/package.nix            | 92 ++++++++++++++++++
 .../tbb_2022/fix-32-bit-powerpc-build.patch   | 38 --------
 .../tb/tbb_2022/fix-libtbbmalloc-dlopen.patch | 69 --------------
 pkgs/by-name/tb/tbb_2022/fix-musl-build.patch | 24 -----
 pkgs/by-name/tb/tbb_2022/package.nix          | 94 -------------------
 pkgs/top-level/aliases.nix                    |  4 +-
 pkgs/top-level/all-packages.nix               |  1 +
 10 files changed, 226 insertions(+), 227 deletions(-)
 create mode 100644 pkgs/by-name/on/onetbb/fix-32-bit-powerpc-build.patch
 create mode 100644 pkgs/by-name/on/onetbb/fix-libtbbmalloc-dlopen.patch
 create mode 100644 pkgs/by-name/on/onetbb/fix-musl-build.patch
 create mode 100644 pkgs/by-name/on/onetbb/package.nix
 delete mode 100644 pkgs/by-name/tb/tbb_2022/fix-32-bit-powerpc-build.patch
 delete mode 100644 pkgs/by-name/tb/tbb_2022/fix-libtbbmalloc-dlopen.patch
 delete mode 100644 pkgs/by-name/tb/tbb_2022/fix-musl-build.patch
 delete mode 100644 pkgs/by-name/tb/tbb_2022/package.nix

diff --git a/pkgs/by-name/on/onetbb/fix-32-bit-powerpc-build.patch b/pkgs/by-name/on/onetbb/fix-32-bit-powerpc-build.patch
new file mode 100644
index 000000000000..7cc8216153d0
--- /dev/null
+++ b/pkgs/by-name/on/onetbb/fix-32-bit-powerpc-build.patch
@@ -0,0 +1,38 @@
+From c828ae47b8f4bea7736d2f9d05460e2b529c9d7d Mon Sep 17 00:00:00 2001
+From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
+Date: Fri, 9 Dec 2022 12:36:11 +0100
+Subject: [PATCH] Add cmake check for libatomic requirement when building with
+ gcc (#980)
+
+Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
+---
+ cmake/compilers/GNU.cmake | 16 ++++++++++++++++
+ 1 file changed, 16 insertions(+)
+
+diff --git a/cmake/compilers/GNU.cmake b/cmake/compilers/GNU.cmake
+index cd76acfe1e..59f4e6934f 100644
+--- a/cmake/compilers/GNU.cmake
++++ b/cmake/compilers/GNU.cmake
+@@ -44,6 +44,22 @@ if (NOT MINGW)
+     set(TBB_COMMON_LINK_LIBS dl)
+ endif()
+ 
++# Check whether code with full atomics can be built without libatomic
++# see: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=81358
++include(CheckCXXSourceCompiles)
++check_cxx_source_compiles("#include <atomic>
++int main() {
++  std::atomic<uint8_t> w1;
++  std::atomic<uint16_t> w2;
++  std::atomic<uint32_t> w4;
++  std::atomic<uint64_t> w8;
++  return ++w1 + ++w2 + ++w4 + ++w8;
++}" TBB_BUILDS_WITHOUT_LIBATOMIC)
++
++if(NOT TBB_BUILDS_WITHOUT_LIBATOMIC)
++   set(TBB_COMMON_LINK_LIBS ${TBB_COMMON_LINK_LIBS} atomic)
++endif()
++
+ # Ignore -Werror set through add_compile_options() or added to CMAKE_CXX_FLAGS if TBB_STRICT is disabled.
+ if (NOT TBB_STRICT AND COMMAND tbb_remove_compile_flag)
+     tbb_remove_compile_flag(-Werror)
diff --git a/pkgs/by-name/on/onetbb/fix-libtbbmalloc-dlopen.patch b/pkgs/by-name/on/onetbb/fix-libtbbmalloc-dlopen.patch
new file mode 100644
index 000000000000..e7377b36ef2e
--- /dev/null
+++ b/pkgs/by-name/on/onetbb/fix-libtbbmalloc-dlopen.patch
@@ -0,0 +1,69 @@
+From 791d42ddacad829d19a4f66b77dc9ca410008db9 Mon Sep 17 00:00:00 2001
+From: Emily <hello@emily.moe>
+Date: Sat, 13 Sep 2025 03:16:16 +0100
+Subject: [PATCH] Use `dladdr` to keep `libtbbmalloc` loaded on POSIX
+
+This fixes issues that arise when `libtbbmalloc` cannot be loaded by
+relative path, makes the behaviour consistent with the Windows code
+path, and eliminates the duplication of `MALLOCLIB_NAME`.
+---
+ src/tbbmalloc/tbbmalloc.cpp | 34 +++++++++-------------------------
+ 1 file changed, 9 insertions(+), 25 deletions(-)
+
+diff --git a/src/tbbmalloc/tbbmalloc.cpp b/src/tbbmalloc/tbbmalloc.cpp
+index b72e03a74f..12d62445aa 100644
+--- a/src/tbbmalloc/tbbmalloc.cpp
++++ b/src/tbbmalloc/tbbmalloc.cpp
+@@ -1,5 +1,5 @@
+ /*
+-    Copyright (c) 2005-2023 Intel Corporation
++    Copyright (c) 2005-2025 Intel Corporation
+ 
+     Licensed under the Apache License, Version 2.0 (the "License");
+     you may not use this file except in compliance with the License.
+@@ -32,25 +32,6 @@
+ namespace rml {
+ namespace internal {
+ 
+-#if TBB_USE_DEBUG
+-#define DEBUG_SUFFIX "_debug"
+-#else
+-#define DEBUG_SUFFIX
+-#endif /* TBB_USE_DEBUG */
+-
+-// MALLOCLIB_NAME is the name of the oneTBB memory allocator library.
+-#if _WIN32||_WIN64
+-#define MALLOCLIB_NAME "tbbmalloc" DEBUG_SUFFIX ".dll"
+-#elif __APPLE__
+-#define MALLOCLIB_NAME "libtbbmalloc" DEBUG_SUFFIX ".2.dylib"
+-#elif __FreeBSD__ || __NetBSD__ || __OpenBSD__ || __sun || _AIX || __ANDROID__
+-#define MALLOCLIB_NAME "libtbbmalloc" DEBUG_SUFFIX ".so"
+-#elif __unix__
+-#define MALLOCLIB_NAME "libtbbmalloc" DEBUG_SUFFIX  __TBB_STRING(.so.2)
+-#else
+-#error Unknown OS
+-#endif
+-
+ void init_tbbmalloc() {
+ #if __TBB_USE_ITT_NOTIFY
+     MallocInitializeITT();
+@@ -92,11 +73,14 @@ struct RegisterProcessShutdownNotification {
+     RegisterProcessShutdownNotification() {
+         // prevents unloading, POSIX case
+ 
+-        // We need better support for the library pinning
+-        // when dlopen can't find TBBmalloc library.
+-        // for example: void *ret = dlopen(MALLOCLIB_NAME, RTLD_NOW);
+-        // MALLOC_ASSERT(ret, "Allocator can't load itself.");
+-        dlopen(MALLOCLIB_NAME, RTLD_NOW);
++        Dl_info dlinfo;
++        int ret = dladdr((void*)&init_tbbmalloc, &dlinfo);
++        MALLOC_ASSERT(ret && dlinfo.dli_fname, "Allocator can't find itself.");
++        tbb::detail::suppress_unused_warning(ret);
++
++        void* lib = dlopen(dlinfo.dli_fname, RTLD_NOW);
++        MALLOC_ASSERT(lib, "Allocator can't load itself.");
++        tbb::detail::suppress_unused_warning(lib);
+     }
+ 
+     RegisterProcessShutdownNotification(RegisterProcessShutdownNotification&) = delete;
diff --git a/pkgs/by-name/on/onetbb/fix-musl-build.patch b/pkgs/by-name/on/onetbb/fix-musl-build.patch
new file mode 100644
index 000000000000..5a6700a86a24
--- /dev/null
+++ b/pkgs/by-name/on/onetbb/fix-musl-build.patch
@@ -0,0 +1,24 @@
+From 493774eb57f9c424fc8907d137665e687861ad94 Mon Sep 17 00:00:00 2001
+From: Ismael Luceno <ismael@iodev.co.uk>
+Date: Fri, 9 Sep 2022 16:18:18 +0200
+Subject: [PATCH] Fix build against musl libc
+
+Probably MALLOC_UNIXLIKE_OVERLOAD_ENABLED only works with glibc, so use
+__GLIBC__ in addition to __linux__ to define it.
+---
+ src/tbbmalloc_proxy/proxy.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/tbbmalloc_proxy/proxy.h b/src/tbbmalloc_proxy/proxy.h
+index 5f0133f9e0..ba1a07c396 100644
+--- a/src/tbbmalloc_proxy/proxy.h
++++ b/src/tbbmalloc_proxy/proxy.h
+@@ -17,7 +17,7 @@
+ #ifndef _TBB_malloc_proxy_H_
+ #define _TBB_malloc_proxy_H_
+ 
+-#define MALLOC_UNIXLIKE_OVERLOAD_ENABLED __linux__
++#define MALLOC_UNIXLIKE_OVERLOAD_ENABLED (__linux__ && __GLIBC__)
+ #define MALLOC_ZONE_OVERLOAD_ENABLED __APPLE__
+ 
+ // MALLOC_UNIXLIKE_OVERLOAD_ENABLED depends on MALLOC_CHECK_RECURSION stuff
diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
new file mode 100644
index 000000000000..c9371e4b14c5
--- /dev/null
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  ctestCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "onetbb";
+  version = "2022.2.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "oneapi-src";
+    repo = "oneTBB";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ASQPAGm5e4q7imvTVWlmj5ON4fGEao1L5m2C5wF7EhI=";
+  };
+
+  patches = [
+    # <https://github.com/uxlfoundation/oneTBB/pull/899>
+    ./fix-musl-build.patch
+
+    # <https://github.com/uxlfoundation/oneTBB/pull/987>
+    ./fix-32-bit-powerpc-build.patch
+
+    # Fix an assumption that `libtbbmalloc` can pass a relative path to
+    # `dlopen(3)` to find itself. This caused mysterious crashes on
+    # macOS, where we do not use run paths by default.
+    #
+    # <https://github.com/uxlfoundation/oneTBB/pull/1849>
+    ./fix-libtbbmalloc-dlopen.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    ctestCheckHook
+  ];
+
+  doCheck = true;
+
+  dontUseNinjaCheck = true;
+
+  # The memory leak test fails on static Linux, despite passing on
+  # dynamic Musl.
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic) [
+    "test_arena_constraints"
+  ];
+
+  # Disable failing test on musl
+  # test/conformance/conformance_resumable_tasks.cpp:37:24: error: ‘suspend’ is not a member of ‘tbb::v1::task’; did you mean ‘tbb::detail::r1::suspend’?
+  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
+    substituteInPlace test/CMakeLists.txt \
+      --replace-fail 'tbb_add_test(SUBDIR conformance NAME conformance_resumable_tasks DEPENDENCIES TBB::tbb)' ""
+  '';
+
+  env = {
+    # Fix build with modern gcc
+    # In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=stringop-overflow";
+
+    # Fix undefined reference errors with version script under LLVM.
+    NIX_LDFLAGS = lib.optionalString (
+      stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
+    ) "--undefined-version";
+  };
+
+  meta = {
+    description = "oneAPI Threading Building Blocks";
+    homepage = "https://uxlfoundation.github.io/oneTBB/";
+    license = lib.licenses.asl20;
+    longDescription = ''
+      oneAPI Threading Building Blocks (oneTBB) is a runtime-based
+      parallel programming model for C++ code that uses tasks. The
+      template-based runtime library can help you harness the latent
+      performance of multi-core processors.
+    '';
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      silvanshade
+      thoughtpolice
+      tmarkus
+    ];
+  };
+})
diff --git a/pkgs/by-name/tb/tbb_2022/fix-32-bit-powerpc-build.patch b/pkgs/by-name/tb/tbb_2022/fix-32-bit-powerpc-build.patch
deleted file mode 100644
index 7cc8216153d0..000000000000
--- a/pkgs/by-name/tb/tbb_2022/fix-32-bit-powerpc-build.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From c828ae47b8f4bea7736d2f9d05460e2b529c9d7d Mon Sep 17 00:00:00 2001
-From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
-Date: Fri, 9 Dec 2022 12:36:11 +0100
-Subject: [PATCH] Add cmake check for libatomic requirement when building with
- gcc (#980)
-
-Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
----
- cmake/compilers/GNU.cmake | 16 ++++++++++++++++
- 1 file changed, 16 insertions(+)
-
-diff --git a/cmake/compilers/GNU.cmake b/cmake/compilers/GNU.cmake
-index cd76acfe1e..59f4e6934f 100644
---- a/cmake/compilers/GNU.cmake
-+++ b/cmake/compilers/GNU.cmake
-@@ -44,6 +44,22 @@ if (NOT MINGW)
-     set(TBB_COMMON_LINK_LIBS dl)
- endif()
- 
-+# Check whether code with full atomics can be built without libatomic
-+# see: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=81358
-+include(CheckCXXSourceCompiles)
-+check_cxx_source_compiles("#include <atomic>
-+int main() {
-+  std::atomic<uint8_t> w1;
-+  std::atomic<uint16_t> w2;
-+  std::atomic<uint32_t> w4;
-+  std::atomic<uint64_t> w8;
-+  return ++w1 + ++w2 + ++w4 + ++w8;
-+}" TBB_BUILDS_WITHOUT_LIBATOMIC)
-+
-+if(NOT TBB_BUILDS_WITHOUT_LIBATOMIC)
-+   set(TBB_COMMON_LINK_LIBS ${TBB_COMMON_LINK_LIBS} atomic)
-+endif()
-+
- # Ignore -Werror set through add_compile_options() or added to CMAKE_CXX_FLAGS if TBB_STRICT is disabled.
- if (NOT TBB_STRICT AND COMMAND tbb_remove_compile_flag)
-     tbb_remove_compile_flag(-Werror)
diff --git a/pkgs/by-name/tb/tbb_2022/fix-libtbbmalloc-dlopen.patch b/pkgs/by-name/tb/tbb_2022/fix-libtbbmalloc-dlopen.patch
deleted file mode 100644
index e7377b36ef2e..000000000000
--- a/pkgs/by-name/tb/tbb_2022/fix-libtbbmalloc-dlopen.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-From 791d42ddacad829d19a4f66b77dc9ca410008db9 Mon Sep 17 00:00:00 2001
-From: Emily <hello@emily.moe>
-Date: Sat, 13 Sep 2025 03:16:16 +0100
-Subject: [PATCH] Use `dladdr` to keep `libtbbmalloc` loaded on POSIX
-
-This fixes issues that arise when `libtbbmalloc` cannot be loaded by
-relative path, makes the behaviour consistent with the Windows code
-path, and eliminates the duplication of `MALLOCLIB_NAME`.
----
- src/tbbmalloc/tbbmalloc.cpp | 34 +++++++++-------------------------
- 1 file changed, 9 insertions(+), 25 deletions(-)
-
-diff --git a/src/tbbmalloc/tbbmalloc.cpp b/src/tbbmalloc/tbbmalloc.cpp
-index b72e03a74f..12d62445aa 100644
---- a/src/tbbmalloc/tbbmalloc.cpp
-+++ b/src/tbbmalloc/tbbmalloc.cpp
-@@ -1,5 +1,5 @@
- /*
--    Copyright (c) 2005-2023 Intel Corporation
-+    Copyright (c) 2005-2025 Intel Corporation
- 
-     Licensed under the Apache License, Version 2.0 (the "License");
-     you may not use this file except in compliance with the License.
-@@ -32,25 +32,6 @@
- namespace rml {
- namespace internal {
- 
--#if TBB_USE_DEBUG
--#define DEBUG_SUFFIX "_debug"
--#else
--#define DEBUG_SUFFIX
--#endif /* TBB_USE_DEBUG */
--
--// MALLOCLIB_NAME is the name of the oneTBB memory allocator library.
--#if _WIN32||_WIN64
--#define MALLOCLIB_NAME "tbbmalloc" DEBUG_SUFFIX ".dll"
--#elif __APPLE__
--#define MALLOCLIB_NAME "libtbbmalloc" DEBUG_SUFFIX ".2.dylib"
--#elif __FreeBSD__ || __NetBSD__ || __OpenBSD__ || __sun || _AIX || __ANDROID__
--#define MALLOCLIB_NAME "libtbbmalloc" DEBUG_SUFFIX ".so"
--#elif __unix__
--#define MALLOCLIB_NAME "libtbbmalloc" DEBUG_SUFFIX  __TBB_STRING(.so.2)
--#else
--#error Unknown OS
--#endif
--
- void init_tbbmalloc() {
- #if __TBB_USE_ITT_NOTIFY
-     MallocInitializeITT();
-@@ -92,11 +73,14 @@ struct RegisterProcessShutdownNotification {
-     RegisterProcessShutdownNotification() {
-         // prevents unloading, POSIX case
- 
--        // We need better support for the library pinning
--        // when dlopen can't find TBBmalloc library.
--        // for example: void *ret = dlopen(MALLOCLIB_NAME, RTLD_NOW);
--        // MALLOC_ASSERT(ret, "Allocator can't load itself.");
--        dlopen(MALLOCLIB_NAME, RTLD_NOW);
-+        Dl_info dlinfo;
-+        int ret = dladdr((void*)&init_tbbmalloc, &dlinfo);
-+        MALLOC_ASSERT(ret && dlinfo.dli_fname, "Allocator can't find itself.");
-+        tbb::detail::suppress_unused_warning(ret);
-+
-+        void* lib = dlopen(dlinfo.dli_fname, RTLD_NOW);
-+        MALLOC_ASSERT(lib, "Allocator can't load itself.");
-+        tbb::detail::suppress_unused_warning(lib);
-     }
- 
-     RegisterProcessShutdownNotification(RegisterProcessShutdownNotification&) = delete;
diff --git a/pkgs/by-name/tb/tbb_2022/fix-musl-build.patch b/pkgs/by-name/tb/tbb_2022/fix-musl-build.patch
deleted file mode 100644
index 5a6700a86a24..000000000000
--- a/pkgs/by-name/tb/tbb_2022/fix-musl-build.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 493774eb57f9c424fc8907d137665e687861ad94 Mon Sep 17 00:00:00 2001
-From: Ismael Luceno <ismael@iodev.co.uk>
-Date: Fri, 9 Sep 2022 16:18:18 +0200
-Subject: [PATCH] Fix build against musl libc
-
-Probably MALLOC_UNIXLIKE_OVERLOAD_ENABLED only works with glibc, so use
-__GLIBC__ in addition to __linux__ to define it.
----
- src/tbbmalloc_proxy/proxy.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/tbbmalloc_proxy/proxy.h b/src/tbbmalloc_proxy/proxy.h
-index 5f0133f9e0..ba1a07c396 100644
---- a/src/tbbmalloc_proxy/proxy.h
-+++ b/src/tbbmalloc_proxy/proxy.h
-@@ -17,7 +17,7 @@
- #ifndef _TBB_malloc_proxy_H_
- #define _TBB_malloc_proxy_H_
- 
--#define MALLOC_UNIXLIKE_OVERLOAD_ENABLED __linux__
-+#define MALLOC_UNIXLIKE_OVERLOAD_ENABLED (__linux__ && __GLIBC__)
- #define MALLOC_ZONE_OVERLOAD_ENABLED __APPLE__
- 
- // MALLOC_UNIXLIKE_OVERLOAD_ENABLED depends on MALLOC_CHECK_RECURSION stuff
diff --git a/pkgs/by-name/tb/tbb_2022/package.nix b/pkgs/by-name/tb/tbb_2022/package.nix
deleted file mode 100644
index 807ca45e9038..000000000000
--- a/pkgs/by-name/tb/tbb_2022/package.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  ctestCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tbb";
-  version = "2022.2.0";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "oneapi-src";
-    repo = "oneTBB";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ASQPAGm5e4q7imvTVWlmj5ON4fGEao1L5m2C5wF7EhI=";
-  };
-
-  patches = [
-    # <https://github.com/uxlfoundation/oneTBB/pull/899>
-    ./fix-musl-build.patch
-
-    # <https://github.com/uxlfoundation/oneTBB/pull/987>
-    ./fix-32-bit-powerpc-build.patch
-
-    # Fix an assumption that `libtbbmalloc` can pass a relative path to
-    # `dlopen(3)` to find itself. This caused mysterious crashes on
-    # macOS, where we do not use run paths by default.
-    #
-    # <https://github.com/uxlfoundation/oneTBB/pull/1849>
-    ./fix-libtbbmalloc-dlopen.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    ctestCheckHook
-  ];
-
-  doCheck = true;
-
-  dontUseNinjaCheck = true;
-
-  # The memory leak test fails on static Linux, despite passing on
-  # dynamic Musl.
-  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic) [
-    "test_arena_constraints"
-  ];
-
-  # Disable failing test on musl
-  # test/conformance/conformance_resumable_tasks.cpp:37:24: error: ‘suspend’ is not a member of ‘tbb::v1::task’; did you mean ‘tbb::detail::r1::suspend’?
-  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
-    substituteInPlace test/CMakeLists.txt \
-      --replace-fail 'tbb_add_test(SUBDIR conformance NAME conformance_resumable_tasks DEPENDENCIES TBB::tbb)' ""
-  '';
-
-  env = {
-    # Fix build with modern gcc
-    # In member function 'void std::__atomic_base<_IntTp>::store(__int_type, std::memory_order) [with _ITp = bool]',
-    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=stringop-overflow";
-
-    # Fix undefined reference errors with version script under LLVM.
-    NIX_LDFLAGS = lib.optionalString (
-      stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
-    ) "--undefined-version";
-  };
-
-  meta = {
-    description = "Intel Thread Building Blocks C++ Library";
-    homepage = "http://threadingbuildingblocks.org/";
-    license = lib.licenses.asl20;
-    longDescription = ''
-      Intel Threading Building Blocks offers a rich and complete approach to
-      expressing parallelism in a C++ program. It is a library that helps you
-      take advantage of multi-core processor performance without having to be a
-      threading expert. Intel TBB is not just a threads-replacement library. It
-      represents a higher-level, task-based parallelism that abstracts platform
-      details and threading mechanisms for scalability and performance.
-    '';
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      silvanshade
-      thoughtpolice
-      tmarkus
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ad3a96c2543f..b4d7e9724230 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2384,8 +2384,8 @@ mapAliases {
   taplo-lsp = taplo; # Added 2022-07-30
   targetcli = targetcli-fb; # Added 2025-03-14
   taro = taproot-assets; # Added 2023-07-04
-  tbb_2020 = throw "tbb_2020 has been removed because it is unmaintained upstream and had no remaining users; use tbb_2022"; # Added 2025-09-14
-  tbb_2021 = throw "tbb_2021 has been removed because it is unmaintained upstream and had no remaining users; use tbb_2022"; # Added 2025-09-13
+  tbb_2020 = throw "tbb_2020 has been removed because it is unmaintained upstream and had no remaining users; use onetbb"; # Added 2025-09-14
+  tbb_2021 = throw "tbb_2021 has been removed because it is unmaintained upstream and had no remaining users; use onetbb"; # Added 2025-09-13
   tcl-fcgi = tclPackages.tcl-fcgi; # Added 2024-10-02
   tclcurl = tclPackages.tclcurl; # Added 2024-10-02
   tcllib = tclPackages.tcllib; # Added 2024-10-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d80c539011b8..67d7e3751a4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5630,6 +5630,7 @@ with pkgs;
   swi-prolog-gui = swi-prolog.override { withGui = true; };
 
   tbb = tbb_2022;
+  tbb_2022 = onetbb;
 
   teyjus = callPackage ../development/compilers/teyjus {
     inherit (ocaml-ng.ocamlPackages_4_14) buildDunePackage;
