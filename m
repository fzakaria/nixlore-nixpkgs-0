From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_LAStools:_2.0.3_=E2=86=92_2.0.4?=
Date: Sun, 26 Oct 2025 08:07:57 +0000
Message-ID: <455750.patch.f1539eb8c093@nixpkgs.nixlore.dev>
In-Reply-To: <455750@nixpkgs.nixlore.dev>
References: <455750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455750/commits/f1539eb8c0933ee3c534a44d7e2f7bc255dc0d92
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/LAStools/cmake.diff           | 57 -------------------
 pkgs/by-name/la/LAStools/drop-64-suffix.patch | 17 +++---
 pkgs/by-name/la/LAStools/package.nix          |  6 +-
 3 files changed, 9 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/by-name/la/LAStools/cmake.diff

diff --git a/pkgs/by-name/la/LAStools/cmake.diff b/pkgs/by-name/la/LAStools/cmake.diff
deleted file mode 100644
index a28719d01b80..000000000000
--- a/pkgs/by-name/la/LAStools/cmake.diff
+++ /dev/null
@@ -1,57 +0,0 @@
-diff --git i/CMakeLists.txt w/CMakeLists.txt
-index 6a0ea6e..70de632 100644
---- i/CMakeLists.txt
-+++ w/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 3.1 FATAL_ERROR)
-+cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
- set(CMAKE_SUPPRESS_REGENERATION true)
- set(CMAKE_CXX_STANDARD 17)
- project("LAStools" CXX C)
-diff --git i/LASlib/CMakeLists.txt w/LASlib/CMakeLists.txt
-index 5efb193..907b381 100644
---- i/LASlib/CMakeLists.txt
-+++ w/LASlib/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 2.8 FATAL_ERROR)
-+cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
- set(CMAKE_SUPPRESS_REGENERATION true)
- project("LASlib")
- 
-diff --git i/LASlib/src/CMakeLists.txt w/LASlib/src/CMakeLists.txt
-index 51dca48..28242e6 100644
---- i/LASlib/src/CMakeLists.txt
-+++ w/LASlib/src/CMakeLists.txt
-@@ -70,7 +70,7 @@ file(GLOB_RECURSE LAS_INCLUDES
- 
- add_library(LASlib ${LAS_SRC} ${LAZ_SRC_FULL})
- set_property(TARGET LASlib PROPERTY POSITION_INDEPENDENT_CODE ON)
--set_property(TARGET LASlib PROPERTY CXX_STANDARD 11)
-+set_property(TARGET LASlib PROPERTY CXX_STANDARD 14)
- 
- if (BUILD_SHARED_LIBS)
- 	target_compile_definitions(LASlib PRIVATE "COMPILE_AS_DLL")
-diff --git i/src/CMakeLists.txt w/src/CMakeLists.txt
-index ebdf98a..3b66b82 100644
---- i/src/CMakeLists.txt
-+++ w/src/CMakeLists.txt
-@@ -5,6 +5,7 @@ add_definitions(-DNDEBUG )
- 
- include_directories(../LASzip/src)
- include_directories(../LASlib/inc)
-+include_directories(.)
- 
- set(GEOPROJECTION_TARGETS
- 	laszip
-diff --git i/src/geoprojectionconverter.cpp w/src/geoprojectionconverter.cpp
-index 1e3298d..5306c32 100644
---- i/src/geoprojectionconverter.cpp
-+++ w/src/geoprojectionconverter.cpp
-@@ -33,6 +33,7 @@
- */
- #include "geoprojectionconverter.hpp"
- 
-+#include <algorithm>
- #include <math.h>
- #include <stdio.h>
- #include <stdlib.h>
diff --git a/pkgs/by-name/la/LAStools/drop-64-suffix.patch b/pkgs/by-name/la/LAStools/drop-64-suffix.patch
index 2090baeb3b2b..ef065fc61be2 100644
--- a/pkgs/by-name/la/LAStools/drop-64-suffix.patch
+++ b/pkgs/by-name/la/LAStools/drop-64-suffix.patch
@@ -1,13 +1,10 @@
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
-@@ -32,6 +32,6 @@ endforeach(TARGET)
- foreach(TARGET ${ALL_TARGETS})
- 	target_link_libraries(${TARGET} LASlib)
- 	set_target_properties(${TARGET} PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../bin64)
--	set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET}64)
-+	set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET})
- 	install(TARGETS ${TARGET} RUNTIME DESTINATION bin)
+@@ -40,6 +41,6 @@
+   set_property(TARGET ${TARGET} PROPERTY CXX_STANDARD 17)
+   target_link_libraries(${TARGET} LASlib ${CMAKE_DL_LIBS})
+   set_target_properties(${TARGET} PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/../bin64)
+-  set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET}64)
++  set_target_properties(${TARGET} PROPERTIES OUTPUT_NAME ${TARGET})
+   install(TARGETS ${TARGET} RUNTIME DESTINATION bin)
  endforeach(TARGET)
--- 
-2.28.0
-
diff --git a/pkgs/by-name/la/LAStools/package.nix b/pkgs/by-name/la/LAStools/package.nix
index 6c8ffce71017..f19157f28750 100644
--- a/pkgs/by-name/la/LAStools/package.nix
+++ b/pkgs/by-name/la/LAStools/package.nix
@@ -7,19 +7,17 @@
 
 stdenv.mkDerivation rec {
   pname = "LAStools";
-  version = "2.0.3";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "LAStools";
     repo = "LAStools";
     rev = "v${version}";
-    sha256 = "sha256-IyZjM8YvIVB0VPNuEhmHHw7EuKw5RanB2qhCnBD1fRY=";
+    sha256 = "sha256-ow7zcvkenJ2j+tj2TxuEtK0dQEwzUtJ9f0wzt5/qimM=";
   };
 
   patches = [
     ./drop-64-suffix.patch # necessary to prevent '64' from being appended to the names of the executables
-    # https://github.com/lastools/LAStools/pull/234
-    ./cmake.diff
   ];
 
   hardeningDisable = [
