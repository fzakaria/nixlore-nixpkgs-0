From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-umd: 0.9.6 -> 0.9.12
Date: Sat, 03 Oct 2026 10:18:26 +0000
Message-ID: <569742.patch.6b8e907be23a@nixpkgs.nixlore.dev>
In-Reply-To: <569742@nixpkgs.nixlore.dev>
References: <569742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569742/commits/6b8e907be23a3656c19fe90108781419754d0d69
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-umd/fix-targets.patch      | 35 -------------------
 ...shared-yaml-cpp-into-baremetal-tests.patch | 24 +++++++++++++
 pkgs/by-name/tt/tt-umd/package.nix            |  9 ++---
 3 files changed, 29 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/tt/tt-umd/fix-targets.patch
 create mode 100644 pkgs/by-name/tt/tt-umd/link-shared-yaml-cpp-into-baremetal-tests.patch

diff --git a/pkgs/by-name/tt/tt-umd/fix-targets.patch b/pkgs/by-name/tt/tt-umd/fix-targets.patch
deleted file mode 100644
index df35f4d8a650..000000000000
--- a/pkgs/by-name/tt/tt-umd/fix-targets.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/third_party/CMakeLists.txt b/third_party/CMakeLists.txt
-index 96d71990..1db71f88 100644
---- a/third_party/CMakeLists.txt
-+++ b/third_party/CMakeLists.txt
-@@ -43,6 +43,7 @@ CPMAddPackage(
-         "YAML_CPP_BUILD_TESTS OFF"
-         "YAML_CPP_BUILD_TOOLS OFF"
-         "YAML_BUILD_SHARED_LIBS OFF"
-+    FIND_PACKAGE_ARGUMENTS GLOBAL
- )
- 
- if(yaml-cpp_ADDED)
-@@ -146,7 +147,13 @@ CPMAddPackage(
- ####################################################################################################################
- # tt-logger
- ####################################################################################################################
--CPMAddPackage(NAME tt-logger GITHUB_REPOSITORY tenstorrent/tt-logger VERSION 1.1.8 SYSTEM YES)
-+CPMAddPackage(
-+    NAME tt-logger
-+    GITHUB_REPOSITORY tenstorrent/tt-logger
-+    VERSION 1.1.8
-+    SYSTEM YES
-+    FIND_PACKAGE_ARGUMENTS GLOBAL
-+)
- 
- ####################################################################################################################
- # cxxopts
-@@ -159,6 +166,7 @@ CPMAddPackage(
-     SYSTEM YES
-     OPTIONS
-         "CMAKE_MESSAGE_LOG_LEVEL NOTICE"
-+    FIND_PACKAGE_ARGUMENTS GLOBAL
- )
- 
- ####################################################################################################################
diff --git a/pkgs/by-name/tt/tt-umd/link-shared-yaml-cpp-into-baremetal-tests.patch b/pkgs/by-name/tt/tt-umd/link-shared-yaml-cpp-into-baremetal-tests.patch
new file mode 100644
index 000000000000..7061cce25b50
--- /dev/null
+++ b/pkgs/by-name/tt/tt-umd/link-shared-yaml-cpp-into-baremetal-tests.patch
@@ -0,0 +1,24 @@
+From da577871393fe65710d2040944e5610507e11dfd Mon Sep 17 00:00:00 2001
+From: liberodark <liberodark@gmail.com>
+Date: Sat, 3 Oct 2026 12:39:45 +0200
+Subject: [PATCH] Link a shared yaml-cpp into baremetal_tests
+
+---
+ tests/baremetal/CMakeLists.txt | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/tests/baremetal/CMakeLists.txt b/tests/baremetal/CMakeLists.txt
+index 0971048ecaca13ae2438ca4905dc0d2ccf8ddaa5..6d417739360305c8467b581931cb830d3553b155 100644
+--- a/tests/baremetal/CMakeLists.txt
++++ b/tests/baremetal/CMakeLists.txt
+@@ -33,6 +33,10 @@ target_link_libraries(baremetal_tests PRIVATE test_common)
+ # the library would place a second copy of it in this binary beside the one already inside
+ # libtt-umd.so, which ASan reports as an ODR violation on YAML::Exception's typeinfo.
+ target_include_directories(baremetal_tests PRIVATE $<TARGET_PROPERTY:yaml-cpp::yaml-cpp,INTERFACE_INCLUDE_DIRECTORIES>)
++get_target_property(YAML_CPP_TYPE yaml-cpp::yaml-cpp TYPE)
++if(YAML_CPP_TYPE STREQUAL "SHARED_LIBRARY")
++    target_link_libraries(baremetal_tests PRIVATE yaml-cpp::yaml-cpp)
++endif()
+ if(TT_UMD_BUILD_EMULE)
+     target_sources(baremetal_tests PRIVATE test_sw_emule_chip.cpp)
+     target_link_libraries(baremetal_tests PRIVATE tt-emule::headers)
diff --git a/pkgs/by-name/tt/tt-umd/package.nix b/pkgs/by-name/tt/tt-umd/package.nix
index 23b2e44c2cf8..09370f83a208 100644
--- a/pkgs/by-name/tt/tt-umd/package.nix
+++ b/pkgs/by-name/tt/tt-umd/package.nix
@@ -18,7 +18,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tt-umd";
-  version = "0.9.6";
+  version = "0.9.12";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tenstorrent";
     repo = "tt-umd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3IrgsKRaJP/rEXiMvi2LnzS9n2+Giu5d05RohzRgPw4=";
+    hash = "sha256-lhcNZuCV8n3ebbUU1MveZXR49qaybmOiSTLpitG96/s=";
   };
 
   cpm = fetchurl {
@@ -40,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # https://github.com/tenstorrent/tt-umd/pull/2187
-    ./fix-targets.patch
+    # https://github.com/tenstorrent/tt-umd/pull/3593
+    ./link-shared-yaml-cpp-into-baremetal-tests.patch
   ];
 
   postPatch = ''
@@ -82,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "TT_UMD_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "TT_UMD_BUILD_STATIC" stdenv.hostPlatform.isStatic)
     (lib.cmakeBool "TT_UMD_BUILD_PYTHON" true)
+    (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
     (lib.cmakeFeature "nanobind_DIR" "${python3.pkgs.nanobind}/${python3.sitePackages}/nanobind/cmake")
   ];
 
