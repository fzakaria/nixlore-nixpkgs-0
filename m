From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] aws-lc: prefix symbols by default
Date: Sat, 31 Oct 2026 21:26:37 +0000
Message-ID: <581545.patch.e527e5e4dcf6@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545/commits/e527e5e4dcf6fbd3a2472347c7dc58092d43b881
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symbol prefixing avoids collisions with other libraries from the OpenSSL
family in the same process.

It can be turned off if needed using `aws-lc.override { symbolPrefix = null; }`
---
 .../aw/aws-lc/fix-dynamic-loading-test.patch  | 94 +++++++++++++++++++
 pkgs/by-name/aw/aws-lc/package.nix            | 53 ++++++++++-
 2 files changed, 142 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/aw/aws-lc/fix-dynamic-loading-test.patch

diff --git a/pkgs/by-name/aw/aws-lc/fix-dynamic-loading-test.patch b/pkgs/by-name/aw/aws-lc/fix-dynamic-loading-test.patch
new file mode 100644
index 000000000000..b2b69c21ca4c
--- /dev/null
+++ b/pkgs/by-name/aw/aws-lc/fix-dynamic-loading-test.patch
@@ -0,0 +1,94 @@
+diff --git i/crypto/CMakeLists.txt w/crypto/CMakeLists.txt
+index 7bac21b..da56759 100644
+--- i/crypto/CMakeLists.txt
++++ w/crypto/CMakeLists.txt
+@@ -895,20 +895,23 @@ if(BUILD_TESTING)
+   add_dependencies(${DYNAMIC_LOADING_TEST_EXEC} crypto)
+   set_test_location(${DYNAMIC_LOADING_TEST_EXEC})
+ 
+   set(DYNAMIC_LINKER_LIB "")
+   if(CMAKE_SYSTEM_NAME STREQUAL "Linux" OR APPLE OR ANDROID)
+     set(DYNAMIC_LINKER_LIB "dl")
+   endif()
+ 
+   if (BUILD_SHARED_LIBS AND NOT WIN32)
+     target_compile_options(${DYNAMIC_LOADING_TEST_EXEC} PUBLIC "-DLIBCRYPTO_PATH=\"$<TARGET_FILE:crypto>\"")
++    if(BORINGSSL_PREFIX)
++      target_compile_options(${DYNAMIC_LOADING_TEST_EXEC} PUBLIC "-DSYMBOL_PREFIX=\"${BORINGSSL_PREFIX}_\"")
++    endif()
+     # Do not link to boringssl_gtest_main or any library that might be linked to libcrypto.so.
+     if(ANDROID)
+       target_link_libraries(${DYNAMIC_LOADING_TEST_EXEC} PUBLIC boringssl_gtest ${DYNAMIC_LINKER_LIB})
+     else()
+       target_link_libraries(${DYNAMIC_LOADING_TEST_EXEC} PUBLIC boringssl_gtest pthread ${DYNAMIC_LINKER_LIB})
+     endif()
+   endif()
+ 
+   add_dependencies(all_tests ${DYNAMIC_LOADING_TEST_EXEC})
+ 
+diff --git i/crypto/dynamic_loading_test.c w/crypto/dynamic_loading_test.c
+index 4c37c28..88002dc 100644
+--- i/crypto/dynamic_loading_test.c
++++ w/crypto/dynamic_loading_test.c
+@@ -20,53 +20,57 @@
+ 
+ #include <stdio.h>
+ 
+ #ifdef LIBCRYPTO_PATH
+ 
+ #include <stdint.h>
+ #include <stdlib.h>
+ #include <dlfcn.h>
+ #include <pthread.h>
+ 
++#ifndef SYMBOL_PREFIX
++#define SYMBOL_PREFIX ""
++#endif
++
+ typedef void (*fp_lc_clear_error_t)(void);
+ typedef int (*fp_lc_tl_func_t)(void);
+ typedef int (*fp_rand_bytes_t)(uint8_t *buf, size_t len);
+ 
+ #define BUFFER_SIZE 16
+ #define TEST_ITERS 10
+ #define THREAD_COUNT 10
+ 
+ static void *cycle_thread_local_setup(void *lc_so) {
+   uint8_t buffer[BUFFER_SIZE];
+-  fp_lc_clear_error_t lc_clear_error = dlsym(lc_so, "ERR_clear_error");
+-  fp_rand_bytes_t lc_rand_bytes = dlsym(lc_so, "RAND_bytes");
+-  fp_lc_tl_func_t lc_tl_clear = dlsym(lc_so, "AWSLC_thread_local_clear");
++  fp_lc_clear_error_t lc_clear_error = dlsym(lc_so, SYMBOL_PREFIX "ERR_clear_error");
++  fp_rand_bytes_t lc_rand_bytes = dlsym(lc_so, SYMBOL_PREFIX "RAND_bytes");
++  fp_lc_tl_func_t lc_tl_clear = dlsym(lc_so, SYMBOL_PREFIX "AWSLC_thread_local_clear");
+ 
+   for (int i = 0; i < TEST_ITERS; i++) {
+     (*lc_clear_error)();
+     if (1 != (*lc_rand_bytes)(buffer, BUFFER_SIZE)) {
+       fprintf(stderr, "Call to RAND_bytes failed.");
+       exit(1);
+     }
+     if (1 != (*lc_tl_clear)()) {
+       fprintf(stderr, "Call to AWSLC_thread_local_clear failed.");
+       exit(1);
+     }
+   }
+ 
+   return NULL;
+ }
+ 
+ static void *load_unload(void *ctx) {
+   const char* path = ctx;
+   void *lc_so = dlopen(path, RTLD_NOW);
+-  fp_lc_tl_func_t lc_tl_shutdown = dlsym(lc_so, "AWSLC_thread_local_shutdown");
++  fp_lc_tl_func_t lc_tl_shutdown = dlsym(lc_so, SYMBOL_PREFIX "AWSLC_thread_local_shutdown");
+ 
+   pthread_t thread_id[THREAD_COUNT];
+   for (int i = 0; i < THREAD_COUNT; i++) {
+     if (pthread_create(&thread_id[i], NULL, cycle_thread_local_setup, lc_so)) {
+       fprintf(stderr, "Call to pthread_create in load_unload failed.");
+       exit(1);
+     }
+   }
+ 
+   // Also cycle on the current thread
diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 98c3d92116b6..a3e17f5ab249 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -10,14 +10,44 @@
   rust-bindgen,
   testers,
   nix-update-script,
+  aws-lc,
   writableTmpDirAsHomeHook,
+  runCommand,
   useSharedLibraries ? !stdenv.hostPlatform.isStatic,
   withRustBindings ? true,
+  symbolPrefix ? "AWS_LC",
 }:
+
+let
+  aws-lc' = aws-lc.override {
+    useSharedLibraries = false;
+    symbolPrefix = null;
+  };
+  symbols =
+    runCommand "aws-lc-symbols"
+      {
+        inherit (aws-lc) src;
+        nativeBuildInputs = [
+          writableTmpDirAsHomeHook
+          go
+        ];
+      }
+      ''
+        cd "$src"
+        go run ./util/read_symbols.go -out "$TMPDIR/symbols_crypto.txt" ${aws-lc'}/lib/libcrypto-awslc.a
+        go run ./util/read_symbols.go -out "$TMPDIR/symbols_ssl.txt" ${aws-lc'}/lib/libssl-awslc.a
+        cat "$TMPDIR"/symbols_{crypto,ssl}.txt > $out
+      '';
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
   version = "5.12.0";
 
+  patches = [
+    ./fix-dynamic-loading-test.patch
+  ];
+
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -51,6 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
       vendorHash = "sha256-495bUr3Cuo7kuhuNLMVhrVg9NXTAXyFmnXRmBrCHovA=";
     }).goModules;
 
+  # it seems that ENABLE_DIST_PKG rejects apple because of symbol versioning,
+  # but we disable symbol versioning ourselves.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "if(NOT UNIX OR APPLE)" "if(NOT UNIX)"
+  '';
+
   preConfigure = ''
     ln -s ${finalAttrs.goDeps} vendor
   '';
@@ -58,10 +95,16 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" useSharedLibraries)
     (lib.cmakeBool "GENERATE_RUST_BINDINGS" withRustBindings)
+    (lib.cmakeBool "ENABLE_DIST_PKG" true)
+    (lib.cmakeBool "ENABLE_SYMBOL_VERSIONING" false)
   ]
   ++ lib.optionals stdenv.cc.isGNU [
     # Needed with gcc but breaks with clang
     (lib.cmakeFeature "CMAKE_C_FLAGS" "-Wno-error=stringop-overflow")
+  ]
+  ++ lib.optionals (symbolPrefix != null) [
+    (lib.cmakeFeature "BORINGSSL_PREFIX" symbolPrefix)
+    (lib.cmakeFeature "BORINGSSL_PREFIX_SYMBOLS" (toString symbols))
   ];
 
   doCheck = true;
@@ -93,9 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
+      unprefixed = aws-lc.override { symbolPrefix = null; };
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
-        command = "bssl version";
+        command = "aws-lc-bssl version";
       };
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
@@ -115,15 +159,14 @@ stdenv.mkDerivation (finalAttrs: {
         asl20
         isc
       ];
-    mainProgram = "bssl";
+    mainProgram = "aws-lc-bssl";
     maintainers = with lib.maintainers; [
       whispersofthedawn
     ];
     pkgConfigModules = [
       "aws-lc"
-      "libcrypto"
-      "libssl"
-      "openssl"
+      "libcrypto-awslc"
+      "libssl-awslc"
     ];
     platforms = lib.platforms.unix;
   };
