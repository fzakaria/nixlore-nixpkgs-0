From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/8]_redumper:_709_=E2=86=92_720?=
Date: Sun, 31 May 2026 03:56:02 +0000
Message-ID: <526210.patch.5fa32392245c@nixpkgs.nixlore.dev>
In-Reply-To: <526210@nixpkgs.nixlore.dev>
References: <526210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526210/commits/5fa32392245c98507b9240863c83a76506b8ddfe
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/superg/redumper/releases/tag/b720
Diff: https://github.com/superg/redumper/compare/b709...b720

redumper switched to gtest [1], so configure checkPhase to run the
test suite.

[1]: https://github.com/superg/redumper/commit/d6ec7f18c6c9c52c371b810bfcb908912be11c79
---
 pkgs/by-name/re/redumper/darwin-fixes.patch   | 38 ----------------
 pkgs/by-name/re/redumper/package.nix          | 12 +++--
 .../re/redumper/remove-static-linking.patch   | 44 +++++++++++++++++++
 3 files changed, 53 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/re/redumper/darwin-fixes.patch
 create mode 100644 pkgs/by-name/re/redumper/remove-static-linking.patch

diff --git a/pkgs/by-name/re/redumper/darwin-fixes.patch b/pkgs/by-name/re/redumper/darwin-fixes.patch
deleted file mode 100644
index 8ba0b0af4513..000000000000
--- a/pkgs/by-name/re/redumper/darwin-fixes.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 2abda97..e5d9760 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -218,33 +218,6 @@ target_link_libraries(redumper ${libs})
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
diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index fe41084214c9..b9e719cab1f2 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -2,25 +2,27 @@
   lib,
   fetchFromGitHub,
   cmake,
+  ctestCheckHook,
   ninja,
   llvmPackages,
+  gtest,
   nix-update-script,
 }:
 
 # redumper is using C++ modules, this requires latest C++20 compiler and build tools
 llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "709";
+  version = "720";
 
   src = fetchFromGitHub {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-3J+/v8Rhu5yT+MgAxcNBiHLAPAcNWc/YJXxFMgOZnPs=";
+    hash = "sha256-Gl+BJV9yWFGHk5HZudre+YUaaqCYcQpT50oeDcc39ds=";
   };
 
   patches = [
-    ./darwin-fixes.patch
+    ./remove-static-linking.patch
   ];
 
   __structuredAttrs = true;
@@ -29,6 +31,7 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    ctestCheckHook
     ninja
     llvmPackages.clang-tools
   ];
@@ -36,8 +39,11 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
   # https://github.com/superg/redumper/blob/main/.github/workflows/cmake.yml
   cmakeFlags = [
     "-DREDUMPER_VERSION_BUILD=${finalAttrs.version}"
+    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"
   ];
 
+  doCheck = true;
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
diff --git a/pkgs/by-name/re/redumper/remove-static-linking.patch b/pkgs/by-name/re/redumper/remove-static-linking.patch
new file mode 100644
index 000000000000..46e3e58b8809
--- /dev/null
+++ b/pkgs/by-name/re/redumper/remove-static-linking.patch
@@ -0,0 +1,44 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2f5d66a..e437573 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -221,39 +221,8 @@ endif()
+ 
+ target_link_libraries(redumper ${libs})
+ 
+-if(REDUMPER_TARGET_LINUX)
+-    target_link_options(redumper PRIVATE "-static")
+-endif()
+-
+ install(TARGETS redumper DESTINATION "bin")
+ 
+-# bundle LLVM libc++ for C++20 support (system libc++ is too old, static linking not allowed on macOS)
+-if(REDUMPER_TARGET_MACOS)
+-    set_target_properties(redumper PROPERTIES INSTALL_RPATH "@executable_path/../lib")
+-    
+-    install(FILES
+-        "${LLVM_LIB_PATH}/c++/libc++.1.0.dylib"
+-        "${LLVM_LIB_PATH}/c++/libc++.1.dylib"
+-        "${LLVM_LIB_PATH}/c++/libc++abi.1.0.dylib"
+-        "${LLVM_LIB_PATH}/c++/libc++abi.1.dylib"
+-        "${LLVM_LIB_PATH}/libunwind.1.0.dylib"
+-        "${LLVM_LIB_PATH}/libunwind.1.dylib"
+-        DESTINATION "lib"
+-    )
+-    
+-    # fix install names after files are copied & re-sign binaries after modification (install_name_tool invalidates signatures)
+-    install(CODE "
+-        execute_process(COMMAND install_name_tool -change ${LLVM_LIB_PATH}/c++/libc++.1.dylib @rpath/libc++.1.dylib \${CMAKE_INSTALL_PREFIX}/bin/redumper)
+-        execute_process(COMMAND install_name_tool -id @rpath/libc++.1.dylib \${CMAKE_INSTALL_PREFIX}/lib/libc++.1.0.dylib)
+-        execute_process(COMMAND install_name_tool -id @rpath/libc++abi.1.dylib \${CMAKE_INSTALL_PREFIX}/lib/libc++abi.1.0.dylib)
+-        execute_process(COMMAND install_name_tool -id @rpath/libunwind.1.dylib \${CMAKE_INSTALL_PREFIX}/lib/libunwind.1.0.dylib)
+-        execute_process(COMMAND codesign --force --sign - \${CMAKE_INSTALL_PREFIX}/bin/redumper)
+-        execute_process(COMMAND codesign --force --sign - \${CMAKE_INSTALL_PREFIX}/lib/libc++.1.0.dylib)
+-        execute_process(COMMAND codesign --force --sign - \${CMAKE_INSTALL_PREFIX}/lib/libc++abi.1.0.dylib)
+-        execute_process(COMMAND codesign --force --sign - \${CMAKE_INSTALL_PREFIX}/lib/libunwind.1.0.dylib)
+-    ")
+-endif()
+-
+ # Windows 7 requires administrative access in order to access the disc drive
+ if(MSVC AND CMAKE_SYSTEM_VERSION VERSION_EQUAL "6.1")
+     set_target_properties(redumper PROPERTIES LINK_FLAGS "/MANIFESTUAC:\"level='requireAdministrator' uiAccess='false'\"")
