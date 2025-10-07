From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] assimp: unvendor deps, fix build on darwin
Date: Tue, 07 Oct 2025 16:18:31 +0000
Message-ID: <449554.patch.78c818be510c@nixpkgs.nixlore.dev>
In-Reply-To: <449554@nixpkgs.nixlore.dev>
References: <449554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449554/commits/78c818be510ca8d678ae15a491efda45a8afebf6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix:
```
/private/tmp/nix-build-assimp-6.0.2.drv-0/source/contrib/googletest/googletest/include/gtest/gtest-printers.h:498:35:
error: implicit conversion from 'char16_t' to 'char32_t' may change the meaning of the represented code unit [-Werror,-Wcharacter-conversion]
  498 |   PrintTo(ImplicitCast_<char32_t>(c), os);
      |           ~~~~~~~~~~~~~           ^
```
---
 pkgs/by-name/as/assimp/package.nix    |  65 ++++++++++++-
 pkgs/by-name/as/assimp/unvendor.patch | 127 ++++++++++++++++++++++++++
 2 files changed, 190 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/as/assimp/unvendor.patch

diff --git a/pkgs/by-name/as/assimp/package.nix b/pkgs/by-name/as/assimp/package.nix
index 20132f2d8061..853aa6ac7e15 100644
--- a/pkgs/by-name/as/assimp/package.nix
+++ b/pkgs/by-name/as/assimp/package.nix
@@ -1,15 +1,38 @@
 {
   lib,
+
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
+  replaceVars,
+
+  # nativeBuildInputs
   cmake,
+  pkg-config,
+
+  # buildInputs
+  bzip2,
+  kuba-zip,
+  minizip-ng,
+  openddl-parser,
+  openssl,
+  pugixml,
+  stb,
+  utf8cpp,
+  zip,
   zlib,
-  nix-update-script,
+  xz,
+  zstd,
+
+  # checkInputs
+  gtest,
+  rapidjson,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "assimp";
   version = "6.0.2";
+
   outputs = [
     "out"
     "lib"
@@ -23,10 +46,47 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ixtqK+3iiL17GEbEVHz5S6+gJDDQP7bVuSfRMJMGEOY=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  patches = [
+    (replaceVars ./unvendor.patch {
+      inherit stb;
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace code/AssetLib/OpenGEX/OpenGEXImporter.cpp --replace-fail \
+      "prop->m_key->m_text.m_buffer" \
+      "prop->m_key->m_buffer"
+    substituteInPlace /build/source/code/AssetLib/OpenGEX/OpenGEXImporter.cpp --replace-fail \
+      "currentName->m_id->m_text.m_buffer" \
+      "currentName->m_id->m_buffer" 
+    substituteInPlace /build/source/code/AssetLib/OpenGEX/OpenGEXImporter.cpp --replace-fail \
+      "&prop->m_key->m_text" \
+      "prop->m_key"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
   buildInputs = [
+    bzip2
+    kuba-zip
+    minizip-ng
+    openddl-parser
+    openssl
+    pugixml
+    stb
+    utf8cpp
+    xz
+    zip
     zlib
+    zstd
+  ];
+
+  checkInputs = [
+    gtest
+    rapidjson
   ];
 
   strictDeps = true;
@@ -34,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "ASSIMP_BUILD_ASSIMP_TOOLS" true)
+    (lib.cmakeBool "ASSIMP_HUNTER_ENABLED" true) # Tell assimp we have a package manager. But we wont use it.
   ];
 
   # Some matrix tests fail on non-86_64-linux:
diff --git a/pkgs/by-name/as/assimp/unvendor.patch b/pkgs/by-name/as/assimp/unvendor.patch
new file mode 100644
index 000000000000..3c13a0079c91
--- /dev/null
+++ b/pkgs/by-name/as/assimp/unvendor.patch
@@ -0,0 +1,127 @@
+From f56d0ae1b602e210bc4cdfda6ab9781dd125b325 Mon Sep 17 00:00:00 2001
+From: Guilhem Saurel <guilhem.saurel@laas.fr>
+Date: Fri, 3 Oct 2025 13:54:02 +0200
+Subject: [PATCH] unvendor
+
+---
+ CMakeLists.txt                     | 12 ++++--------
+ code/AssetLib/IFC/IFCLoader.cpp    |  2 +-
+ code/CMakeLists.txt                | 18 +++++++++++-------
+ code/Common/ZipArchiveIOSystem.cpp |  2 +-
+ 4 files changed, 17 insertions(+), 17 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index cd8f51537..174e53967 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -96,11 +96,8 @@ ENDIF()
+ option(ASSIMP_HUNTER_ENABLED "Enable Hunter package manager support" OFF)
+ 
+ IF(ASSIMP_HUNTER_ENABLED)
+-  include("cmake-modules/HunterGate.cmake")
+-  HunterGate(
+-    URL "https://github.com/cpp-pm/hunter/archive/v0.25.8.tar.gz"
+-    SHA1 "26c79d587883ec910bce168e25f6ac4595f97033"
+-  )
++  macro(hunter_add_package)
++  endmacro()
+   ADD_DEFINITIONS(-DASSIMP_USE_HUNTER)
+ ENDIF()
+ 
+@@ -537,12 +534,11 @@ ENDIF()
+ # Search for zlib
+ IF(ASSIMP_HUNTER_ENABLED)
+   hunter_add_package(ZLIB)
+-  find_package(ZLIB CONFIG REQUIRED)
++  cmake_pkg_config(IMPORT zlib REQUIRED)
+ 
+   add_definitions(-DASSIMP_BUILD_NO_OWN_ZLIB)
+   SET(ZLIB_FOUND TRUE)
+-  SET(ZLIB_LIBRARIES ZLIB::zlib)
+-  SET(ASSIMP_BUILD_MINIZIP TRUE)
++  SET(ZLIB_LIBRARIES PkgConfig::zlib)
+ ELSE()
+   # If the zlib is already found outside, add an export in case assimpTargets can't find it.
+   IF( ZLIB_FOUND AND ASSIMP_INSTALL)
+diff --git a/code/AssetLib/IFC/IFCLoader.cpp b/code/AssetLib/IFC/IFCLoader.cpp
+index 373752609..3a7c36261 100644
+--- a/code/AssetLib/IFC/IFCLoader.cpp
++++ b/code/AssetLib/IFC/IFCLoader.cpp
+@@ -51,7 +51,7 @@ OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+ 
+ #ifndef ASSIMP_BUILD_NO_COMPRESSED_IFC
+ #ifdef ASSIMP_USE_HUNTER
+-#include <minizip/unzip.h>
++#include <minizip-ng/unzip.h>
+ #else
+ #include <unzip.h>
+ #endif
+diff --git a/code/CMakeLists.txt b/code/CMakeLists.txt
+index 8728188b7..aa3c6c773 100644
+--- a/code/CMakeLists.txt
++++ b/code/CMakeLists.txt
+@@ -1173,7 +1173,7 @@ ENDIF()
+ # minizip/unzip
+ IF(ASSIMP_HUNTER_ENABLED)
+   hunter_add_package(minizip)
+-  find_package(minizip CONFIG REQUIRED)
++  find_package(minizip-ng CONFIG REQUIRED)
+ ELSE()
+   SET( unzip_SRCS
+     ../contrib/unzip/crypt.h
+@@ -1289,6 +1289,7 @@ ENDIF ()
+ IF(ASSIMP_HUNTER_ENABLED)
+   hunter_add_package(RapidJSON)
+   find_package(RapidJSON CONFIG REQUIRED)
++  add_library(RapidJSON::rapidjson ALIAS RapidJSON)
+ ELSE()
+   INCLUDE_DIRECTORIES("../contrib/rapidjson/include")
+   ADD_DEFINITIONS( -DRAPIDJSON_HAS_STDSTRING=1)
+@@ -1301,7 +1302,6 @@ ENDIF()
+ # stb
+ IF(ASSIMP_HUNTER_ENABLED)
+   hunter_add_package(stb)
+-  find_package(stb CONFIG REQUIRED)
+ ELSE()
+   SET( stb_SRCS
+     ../contrib/stb/stb_image.h
+@@ -1488,14 +1488,18 @@ TARGET_INCLUDE_DIRECTORIES ( assimp PUBLIC
+ IF(ASSIMP_HUNTER_ENABLED)
+   TARGET_LINK_LIBRARIES(assimp
+       PUBLIC
+-      openddlparser::openddl_parser
+-      minizip::minizip
+-      ZLIB::zlib
++      openddlparser::openddlparser
++      MINIZIP::minizip-ng
++      PkgConfig::zlib
+       RapidJSON::rapidjson
+-      utf8cpp
++      utf8cpp::utf8cpp
+       pugixml
+-      stb::stb
+   )
++  TARGET_INCLUDE_DIRECTORIES(assimp
++          PUBLIC
++          "@stb@/include"
++  )
++
+   if(TARGET zip::zip)
+     target_link_libraries(assimp PUBLIC zip::zip)
+   endif()
+diff --git a/code/Common/ZipArchiveIOSystem.cpp b/code/Common/ZipArchiveIOSystem.cpp
+index e2234e27e..972d0b9c6 100644
+--- a/code/Common/ZipArchiveIOSystem.cpp
++++ b/code/Common/ZipArchiveIOSystem.cpp
+@@ -52,7 +52,7 @@ OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+ #include <memory>
+ 
+ #ifdef ASSIMP_USE_HUNTER
+-#    include <minizip/unzip.h>
++#    include <minizip-ng/unzip.h>
+ #else
+ #    include <unzip.h>
+ #endif
+-- 
+2.51.0
+
