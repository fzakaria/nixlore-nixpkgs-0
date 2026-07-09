From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: fix building with musl
Date: Thu, 09 Jul 2026 15:55:52 +0000
Message-ID: <540039.patch.a45212e57dc5@nixpkgs.nixlore.dev>
In-Reply-To: <540039@nixpkgs.nixlore.dev>
References: <540039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540039/commits/a45212e57dc5ef655965e1f17f4bbecc40adfc54
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...time-destructor-to-clear-local-cache.patch | 32 +++++++++++++++
 pkgs/by-name/fo/folly/elf-native-class.patch  | 23 +++++++++++
 pkgs/by-name/fo/folly/lzma-dependency.patch   | 22 ++++++++++
 pkgs/by-name/fo/folly/package.nix             | 41 +++++++++++++++++++
 4 files changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/fo/folly/Modify-LocalLifetime-destructor-to-clear-local-cache.patch
 create mode 100644 pkgs/by-name/fo/folly/elf-native-class.patch
 create mode 100644 pkgs/by-name/fo/folly/lzma-dependency.patch

diff --git a/pkgs/by-name/fo/folly/Modify-LocalLifetime-destructor-to-clear-local-cache.patch b/pkgs/by-name/fo/folly/Modify-LocalLifetime-destructor-to-clear-local-cache.patch
new file mode 100644
index 000000000000..35a28b9f891e
--- /dev/null
+++ b/pkgs/by-name/fo/folly/Modify-LocalLifetime-destructor-to-clear-local-cache.patch
@@ -0,0 +1,32 @@
+From f09ac09e7f5e097e4bbc1d8af3c17d581ef0ee4c Mon Sep 17 00:00:00 2001
+From: Henri Menke <henri@henrimenke.de>
+Date: Fri, 10 Jul 2026 14:57:15 +0200
+Subject: [PATCH] Modify LocalLifetime destructor to clear local cache
+
+`destroy(getWrapper())` re-enters `ThreadLocalPtr::get()` while TLS destructors
+are already running. This crashes sometimes, see e.g. #2002. Instead avoid
+re-entering `ThreadLocal` in the TLS destructor and only clears the local
+fast-path cache `getLocalCache().object = nullptr`, which is sufficient to
+prevent stale reuse.
+
+Signed-off-by: Henri Menke <henri@henrimenke.de>
+---
+ folly/SingletonThreadLocal.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/folly/SingletonThreadLocal.h b/folly/SingletonThreadLocal.h
+index c71f87c3b..5249812ad 100644
+--- a/folly/SingletonThreadLocal.h
++++ b/folly/SingletonThreadLocal.h
+@@ -126,7 +126,7 @@ class SingletonThreadLocal {
+   using WrapperTL = ThreadLocal<Wrapper, TLTag>;
+ 
+   struct LocalLifetime : State::LocalLifetime {
+-    ~LocalLifetime() { destroy(getWrapper()); }
++    ~LocalLifetime() { getLocalCache().object = nullptr; }
+   };
+ 
+   SingletonThreadLocal() = delete;
+-- 
+2.55.0
+
diff --git a/pkgs/by-name/fo/folly/elf-native-class.patch b/pkgs/by-name/fo/folly/elf-native-class.patch
new file mode 100644
index 000000000000..dabd6a401d5b
--- /dev/null
+++ b/pkgs/by-name/fo/folly/elf-native-class.patch
@@ -0,0 +1,23 @@
+--- a/folly/debugging/symbolizer/Elf.cpp
++++ b/folly/debugging/symbolizer/Elf.cpp
+@@ -18,6 +18,7 @@
+ 
+ #include <fcntl.h>
+ #include <sys/stat.h>
++#include <cstdint>
+ #include <cstring>
+ 
+ #include <glog/logging.h>
+@@ -46,6 +47,12 @@
+ #endif
+ #elif defined(__ANDROID__)
+ #define FOLLY_ELF_NATIVE_CLASS __WORDSIZE
++#else
++  #if INTPTR_MAX == INT64_MAX
++    #define FOLLY_ELF_NATIVE_CLASS 64
++  #elif INTPTR_MAX == INT32_MAX
++    #define FOLLY_ELF_NATIVE_CLASS 32
++  #endif
+ #endif // __ELF_NATIVE_CLASS
+ 
+ namespace folly {
diff --git a/pkgs/by-name/fo/folly/lzma-dependency.patch b/pkgs/by-name/fo/folly/lzma-dependency.patch
new file mode 100644
index 000000000000..367df0a90389
--- /dev/null
+++ b/pkgs/by-name/fo/folly/lzma-dependency.patch
@@ -0,0 +1,22 @@
+--- a/build/fbcode_builder/CMake/FindLibUnwind.cmake
++++ b/build/fbcode_builder/CMake/FindLibUnwind.cmake
+@@ -18,12 +18,18 @@ mark_as_advanced(LIBUNWIND_INCLUDE_DIR)
+ find_library(LIBUNWIND_LIBRARY NAMES unwind)
+ mark_as_advanced(LIBUNWIND_LIBRARY)
+ 
++# Awkward hack to attach liblzma dependency to libunwind
++if (NOT LIBLZMA_LIBRARIES)
++  find_library(LIBLZMA_LIBRARIES NAMES lzma)
++  mark_as_advanced(LIBLZMA_LIBRARIES)
++endif ()
++
+ include(FindPackageHandleStandardArgs)
+ FIND_PACKAGE_HANDLE_STANDARD_ARGS(
+   LIBUNWIND
+   REQUIRED_VARS LIBUNWIND_LIBRARY LIBUNWIND_INCLUDE_DIR)
+ 
+ if(LIBUNWIND_FOUND)
+-  set(LIBUNWIND_LIBRARIES ${LIBUNWIND_LIBRARY})
++  set(LIBUNWIND_LIBRARIES ${LIBUNWIND_LIBRARY} ${LIBLZMA_LIBRARIES})
+   set(LIBUNWIND_INCLUDE_DIRS ${LIBUNWIND_INCLUDE_DIR})
+ endif()
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 0ae344bb364b..8c2673d5ea35 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -98,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "BOOST_LINK_STATIC" stdenv.hostPlatform.isStatic)
+    (lib.cmakeBool "FOLLY_NO_EXCEPTION_TRACER" stdenv.hostPlatform.isStatic)
 
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
 
@@ -116,6 +118,11 @@ stdenv.mkDerivation (finalAttrs: {
       # /build/source/folly/algorithm/simd/Movemask.h:156:32: error: cannot convert '__Uint64x1_t' to '__Uint8x8_t'
       "-flax-vector-conversions"
     ]
+    ++ lib.optionals stdenv.hostPlatform.isMusl [
+      # To support off64_t
+      "-D_LARGEFILE_SOURCE"
+      "-D_LARGEFILE64_SOURCE"
+    ]
   );
 
   # https://github.com/facebook/folly/blob/main/folly/DiscriminatedPtr.h
@@ -156,6 +163,21 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/facebook/folly/commit/fdde9bc360d525a1b2889b9ba89d671c3a13e72e.patch?full_index=1";
       hash = "sha256-+1XJRAl4o9YubjqdIgQZpyrMmcb2imBfQUmiHNmFMRE=";
     })
+
+    # On musl compilation fails with `error: 'ELFCLASSFOLLY_ELF_NATIVE_CLASS'
+    # was not declared in this scope`, because musl doesn't define
+    # `__ELF_NATIVE_CLASS`.  Work around by setting
+    # `ELFCLASSFOLLY_ELF_NATIVE_CLASS` to `__WORDSIZE`.
+    # https://github.com/facebook/folly/issues/1478
+    ./elf-native-class.patch
+
+    # libunwind depends on liblzma (from xz) but when linking statically Folly's
+    # CMake does not detect that dependency, because it doesn't use libunwind's
+    # pkg-config files.
+    ./lzma-dependency.patch
+
+    # https://github.com/facebook/folly/pull/2670
+    ./Modify-LocalLifetime-destructor-to-clear-local-cache.patch
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/144170
@@ -221,6 +243,25 @@ stdenv.mkDerivation (finalAttrs: {
     # No idea why these fail.
     "logging_xlog_test.XlogTest.perFileCategoryHandling"
     "futures_future_test.Future.makeFutureFromMoveOnlyException"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMusl [
+    # assertion failure: expected thread name [foo], got [Unknown]
+    "logging_glog_formatter_test.GlogFormatter.logThreadNameChanged"
+
+    # assertion failure: expected EINVAL (22), got ENOTTY (25)
+    "memory_test.alignedMalloc.examples"
+
+    # terminate called after throwing an instance of 'folly::OptionalEmptyException'
+    "system_thread_name_test.ThreadName.getCurrentThreadName"
+  ] ++ lib.optionals stdenv.hostPlatform.isStatic [
+    # FileUtilTest.cpp uses dlsym
+    "file_util_test.WriteFileAtomic.writeNew"
+    "file_util_test.WriteFileAtomic.withSync"
+    "file_util_test.WriteFileAtomic.overwrite"
+    "file_util_test.WriteFileAtomic.directoryPermissions"
+    "file_util_test.WriteFileAtomic.multipleFiles"
+    "file_util_test.WriteFileAtomic.WriteWithCustomTempPath"
+    "file_util_test.WriteFileAtomic.chmodFailure"
   ];
 
   passthru = {
