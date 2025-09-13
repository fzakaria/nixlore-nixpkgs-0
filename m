From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] tbb_2022: add patch to fix macOS crashes
Date: Sat, 13 Sep 2025 05:27:50 +0000
Message-ID: <442554.patch.09bb3d872b59@nixpkgs.nixlore.dev>
In-Reply-To: <442554@nixpkgs.nixlore.dev>
References: <442554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442554/commits/09bb3d872b592d30da42548207928b80d3ba9486
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #407674
---
 .../tb/tbb_2022/fix-libtbbmalloc-dlopen.patch | 69 +++++++++++++++++++
 pkgs/by-name/tb/tbb_2022/package.nix          |  7 ++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/tb/tbb_2022/fix-libtbbmalloc-dlopen.patch

diff --git a/pkgs/by-name/tb/tbb_2022/fix-libtbbmalloc-dlopen.patch b/pkgs/by-name/tb/tbb_2022/fix-libtbbmalloc-dlopen.patch
new file mode 100644
index 000000000000..e7377b36ef2e
--- /dev/null
+++ b/pkgs/by-name/tb/tbb_2022/fix-libtbbmalloc-dlopen.patch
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
diff --git a/pkgs/by-name/tb/tbb_2022/package.nix b/pkgs/by-name/tb/tbb_2022/package.nix
index 53d7878764d0..807ca45e9038 100644
--- a/pkgs/by-name/tb/tbb_2022/package.nix
+++ b/pkgs/by-name/tb/tbb_2022/package.nix
@@ -29,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     # <https://github.com/uxlfoundation/oneTBB/pull/987>
     ./fix-32-bit-powerpc-build.patch
+
+    # Fix an assumption that `libtbbmalloc` can pass a relative path to
+    # `dlopen(3)` to find itself. This caused mysterious crashes on
+    # macOS, where we do not use run paths by default.
+    #
+    # <https://github.com/uxlfoundation/oneTBB/pull/1849>
+    ./fix-libtbbmalloc-dlopen.patch
   ];
 
   nativeBuildInputs = [
