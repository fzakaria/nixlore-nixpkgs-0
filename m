From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] redumper: 726 -> 770
Date: Sun, 11 Oct 2026 12:15:22 +0000
Message-ID: <572787.patch.e9b30783e040@nixpkgs.nixlore.dev>
In-Reply-To: <572787@nixpkgs.nixlore.dev>
References: <572787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572787/commits/e9b30783e0402884cb3adf085d536594c669e392
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix          |  7 +--
 .../re/redumper/remove-macos-bundling.patch   | 38 ++++++++++++++++
 .../re/redumper/remove-static-linking.patch   | 44 -------------------
 3 files changed, 42 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/re/redumper/remove-macos-bundling.patch
 delete mode 100644 pkgs/by-name/re/redumper/remove-static-linking.patch

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 5643f4910637..1a004d984a1a 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -13,17 +13,17 @@
 # redumper is using C++ modules, this requires latest C++20 compiler and build tools
 llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "726";
+  version = "770";
 
   src = fetchFromGitHub {
     owner = "superg";
     repo = "redumper";
     tag = "b${finalAttrs.version}";
-    hash = "sha256-887r4SatrybmG4tSJRLpOQNcxwvMVF0iTZoWWNQ4m8A=";
+    hash = "sha256-TW2Pf1w2nzgc8r/k+jT8AbmxLK0b+a9MBFV0oGi00XA=";
   };
 
   patches = [
-    ./remove-static-linking.patch
+    ./remove-macos-bundling.patch
   ];
 
   __structuredAttrs = true;
@@ -41,6 +41,7 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "REDUMPER_VERSION_BUILD" "${finalAttrs.src.tag}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
+    (lib.cmakeFeature "REDUMPER_LINKER_FLAGS" "")
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/re/redumper/remove-macos-bundling.patch b/pkgs/by-name/re/redumper/remove-macos-bundling.patch
new file mode 100644
index 000000000000..e4ec70d5c40d
--- /dev/null
+++ b/pkgs/by-name/re/redumper/remove-macos-bundling.patch
@@ -0,0 +1,38 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 5b7fa5e..55af99e 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -250,33 +250,6 @@ endif()
+ 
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
diff --git a/pkgs/by-name/re/redumper/remove-static-linking.patch b/pkgs/by-name/re/redumper/remove-static-linking.patch
deleted file mode 100644
index 46e3e58b8809..000000000000
--- a/pkgs/by-name/re/redumper/remove-static-linking.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 2f5d66a..e437573 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -221,39 +221,8 @@ endif()
- 
- target_link_libraries(redumper ${libs})
- 
--if(REDUMPER_TARGET_LINUX)
--    target_link_options(redumper PRIVATE "-static")
--endif()
--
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
