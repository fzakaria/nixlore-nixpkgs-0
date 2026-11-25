From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redumper: 773 -> 775
Date: Wed, 25 Nov 2026 14:46:58 +0000
Message-ID: <593109.patch.f54d0e9fbd17@nixpkgs.nixlore.dev>
In-Reply-To: <593109@nixpkgs.nixlore.dev>
References: <593109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593109/commits/f54d0e9fbd17df7b4117411dd03b72630c75dc6e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 ...undle-libcxx-only-with-llvm-lib-path.patch | 26 -------------
 pkgs/by-name/re/redumper/package.nix          | 10 +----
 .../re/redumper/remove-macos-bundling.patch   | 38 -------------------
 3 files changed, 2 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/re/redumper/bundle-libcxx-only-with-llvm-lib-path.patch
 delete mode 100644 pkgs/by-name/re/redumper/remove-macos-bundling.patch

diff --git a/pkgs/by-name/re/redumper/bundle-libcxx-only-with-llvm-lib-path.patch b/pkgs/by-name/re/redumper/bundle-libcxx-only-with-llvm-lib-path.patch
deleted file mode 100644
index 3c22d17b1330..000000000000
--- a/pkgs/by-name/re/redumper/bundle-libcxx-only-with-llvm-lib-path.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 3ea78e3460ea38cc1686644417a7467d3ee26555 Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Tue, 24 Nov 2026 03:34:36 -0300
-Subject: [PATCH] Only bundle libc++ on macOS when LLVM_LIB_PATH is set
-
----
- CMakeLists.txt | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 046b7c2..428332d 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -255,7 +255,8 @@ endif()
- install(TARGETS redumper DESTINATION "bin")
- 
- # bundle LLVM libc++ for C++20 support (system libc++ is too old, static linking not allowed on macOS)
--if(REDUMPER_TARGET_MACOS)
-+# LLVM_LIB_PATH is set by the macOS toolchain files, builds without them use the libc++ they link to
-+if(REDUMPER_TARGET_MACOS AND LLVM_LIB_PATH)
-     set_target_properties(redumper PROPERTIES INSTALL_RPATH "@executable_path/../lib")
-     
-     install(FILES
--- 
-2.56.0
-
diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 679e2cb98a18..b3a0e0d68774 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -12,7 +12,7 @@
 
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "773";
+  version = "775";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,15 +21,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-fYw2ShXyhQ1Urdj69pxRvfXLGS9Vwe3f7yWjqQwN5uE=";
+    hash = "sha256-0fX1Eph5EYAzQJJVQR2B+C1aUnFB3AUtqwZ/BVxwrG4=";
   };
 
-  patches = [
-    # Don't bundle Homebrew's libc++ on darwin, nixpkgs links its own
-    # https://github.com/superg/redumper/pull/485
-    ./bundle-libcxx-only-with-llvm-lib-path.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
diff --git a/pkgs/by-name/re/redumper/remove-macos-bundling.patch b/pkgs/by-name/re/redumper/remove-macos-bundling.patch
deleted file mode 100644
index e4ec70d5c40d..000000000000
--- a/pkgs/by-name/re/redumper/remove-macos-bundling.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 5b7fa5e..55af99e 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -250,33 +250,6 @@ endif()
- 
- install(TARGETS redumper DESTINATION "bin")
- 
--# bundle LLVM libc++ for C++20 support (system libc++ is too old, static linking not allowed on macOS)
--if(REDUMPER_TARGET_MACOS)
--    set_target_properties(redumper PROPERTIES INSTALL_RPATH "@executable_path/../lib")
--    
--    install(FILES
--        "${LLVM_LIB_PATH}/c++/libc++.1.0.dylib"
--        "${LLVM_LIB_PATH}/c++/libc++.1.dylib"
--        "${LLVM_LIB_PATH}/c++/libc++abi.1.0.dylib"
--        "${LLVM_LIB_PATH}/c++/libc++abi.1.dylib"
--        "${LLVM_LIB_PATH}/libunwind.1.0.dylib"
--        "${LLVM_LIB_PATH}/libunwind.1.dylib"
--        DESTINATION "lib"
--    )
--    
--    # fix install names after files are copied & re-sign binaries after modification (install_name_tool invalidates signatures)
--    install(CODE "
--        execute_process(COMMAND install_name_tool -change ${LLVM_LIB_PATH}/c++/libc++.1.dylib @rpath/libc++.1.dylib \${CMAKE_INSTALL_PREFIX}/bin/redumper)
--        execute_process(COMMAND install_name_tool -id @rpath/libc++.1.dylib \${CMAKE_INSTALL_PREFIX}/lib/libc++.1.0.dylib)
--        execute_process(COMMAND install_name_tool -id @rpath/libc++abi.1.dylib \${CMAKE_INSTALL_PREFIX}/lib/libc++abi.1.0.dylib)
--        execute_process(COMMAND install_name_tool -id @rpath/libunwind.1.dylib \${CMAKE_INSTALL_PREFIX}/lib/libunwind.1.0.dylib)
--        execute_process(COMMAND codesign --force --sign - \${CMAKE_INSTALL_PREFIX}/bin/redumper)
--        execute_process(COMMAND codesign --force --sign - \${CMAKE_INSTALL_PREFIX}/lib/libc++.1.0.dylib)
--        execute_process(COMMAND codesign --force --sign - \${CMAKE_INSTALL_PREFIX}/lib/libc++abi.1.0.dylib)
--        execute_process(COMMAND codesign --force --sign - \${CMAKE_INSTALL_PREFIX}/lib/libunwind.1.0.dylib)
--    ")
--endif()
--
- # Windows 7 requires administrative access in order to access the disc drive
- if(MSVC AND CMAKE_SYSTEM_VERSION VERSION_EQUAL "6.1")
-     set_target_properties(redumper PROPERTIES LINK_FLAGS "/MANIFESTUAC:\"level='requireAdministrator' uiAccess='false'\"")
