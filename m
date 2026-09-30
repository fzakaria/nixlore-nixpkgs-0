From: "Philipp" <philipp@trsk.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oven-media-engine: 0.20.5 -> 0.21.0
Date: Wed, 30 Sep 2026 18:48:25 +0000
Message-ID: <568755.patch.538991b52a2f@nixpkgs.nixlore.dev>
In-Reply-To: <568755@nixpkgs.nixlore.dev>
References: <568755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568755/commits/538991b52a2f9e36c2c49ec6edb0aae9f93030e5
X-GitHub-Login: findus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ov/oven-media-engine/compat.patch | 54 +++++++++++--------
 pkgs/by-name/ov/oven-media-engine/package.nix | 49 ++++++++---------
 2 files changed, 54 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/ov/oven-media-engine/compat.patch b/pkgs/by-name/ov/oven-media-engine/compat.patch
index 746bf6c40b10..6ef18ca05b93 100644
--- a/pkgs/by-name/ov/oven-media-engine/compat.patch
+++ b/pkgs/by-name/ov/oven-media-engine/compat.patch
@@ -1,35 +1,47 @@
-diff -ruN a/src/projects/base/ovlibrary/logger/formatters/common.h b/src/projects/base/ovlibrary/logger/formatters/common.h
---- a/src/projects/base/ovlibrary/logger/formatters/common.h	2026-06-21 10:52:00.801662172 +0200
-+++ b/src/projects/base/ovlibrary/logger/formatters/common.h	2026-06-21 10:52:17.244406242 +0200
+diff -ruN ome-orig/cmake/Dependencies.cmake ome-test-src/cmake/Dependencies.cmake
+--- a/cmake/Dependencies.cmake	2026-09-29 23:28:36.050374926 +0200
++++ b/cmake/Dependencies.cmake	2026-09-30 18:40:38.410433375 +0200
+@@ -69,7 +69,7 @@
+ 
+     ome_parse_dep_version(${version_var} _FP_VERIFY_VERSION _FP_SOURCE_REF _FP_HAS_OVERRIDE)
+     if(NOT _FP_VERSION_OP)
+-        set(_FP_VERSION_OP "=")
++        set(_FP_VERSION_OP ">=")
+     endif()
+     set(_FP_PKG_STRING "${pkg}${_FP_VERSION_OP}${_FP_VERIFY_VERSION}")
+ 
+@@ -379,7 +379,9 @@
+ # Whisper GGML
+ if(PKG_WHISPER_FOUND)
+     find_library(GGML_CPU_LIB   ggml-cpu        HINTS ${OME_DEP_PREFIX}/lib ${OME_DEP_PREFIX}/lib64)
+-    set_property(TARGET PkgConfig::PKG_WHISPER APPEND PROPERTY INTERFACE_LINK_LIBRARIES "${GGML_CPU_LIB}")
++    if(GGML_CPU_LIB)
++        set_property(TARGET PkgConfig::PKG_WHISPER APPEND PROPERTY INTERFACE_LINK_LIBRARIES "${GGML_CPU_LIB}")
++    endif()
+     set_property(TARGET PkgConfig::PKG_WHISPER APPEND PROPERTY INTERFACE_LINK_LIBRARIES gomp)
+     
+     if(OME_HWACCEL_NVIDIA)  
+diff -ruN ome-orig/src/base/ovlibrary/logger/formatters/common.h ome-test-src/src/base/ovlibrary/logger/formatters/common.h
+--- a/src/base/ovlibrary/logger/formatters/common.h	2026-09-29 23:28:36.074466267 +0200
++++ b/src/base/ovlibrary/logger/formatters/common.h	2026-09-29 23:28:36.115297945 +0200
 @@ -8,7 +8,7 @@
  //==============================================================================
  #pragma once
-
+ 
 -#include <spdlog/fmt/bundled/format.h>
 +#include <spdlog/fmt/fmt.h>
-
+ 
  #include <functional>
  #include <iostream>
-diff -ruN a/src/projects/base/ovlibrary/logger/logger.h b/src/projects/base/ovlibrary/logger/logger.h
---- a/src/projects/base/ovlibrary/logger/logger.h	2026-06-21 10:52:00.787662469 +0200
-+++ b/src/projects/base/ovlibrary/logger/logger.h	2026-06-21 10:52:17.242315692 +0200
+diff -ruN ome-orig/src/base/ovlibrary/logger/logger.h ome-test-src/src/base/ovlibrary/logger/logger.h
+--- a/src/base/ovlibrary/logger/logger.h	2026-09-29 23:28:36.074466267 +0200
++++ b/src/base/ovlibrary/logger/logger.h	2026-09-29 23:28:36.114294545 +0200
 @@ -8,7 +8,7 @@
  //==============================================================================
  #pragma once
-
+ 
 -#include <spdlog/fmt/bundled/format.h>
 +#include <spdlog/fmt/fmt.h>
-
+ 
  #include <cstdarg>
  #include <map>
-diff -ruN a/src/projects/base/ovlibrary/string.h b/src/projects/base/ovlibrary/string.h
---- a/src/projects/base/ovlibrary/string.h	2026-06-21 10:52:00.774662744 +0200
-+++ b/src/projects/base/ovlibrary/string.h	2026-06-21 10:52:17.252315483 +0200
-@@ -11,6 +11,7 @@
- #include <memory.h>
-
- #include <cstdarg>
-+#include <cstdint>
- #include <cstdio>
- #include <cstdlib>
- #include <cstring>
diff --git a/pkgs/by-name/ov/oven-media-engine/package.nix b/pkgs/by-name/ov/oven-media-engine/package.nix
index 33423950c2ff..d2b60c4db708 100644
--- a/pkgs/by-name/ov/oven-media-engine/package.nix
+++ b/pkgs/by-name/ov/oven-media-engine/package.nix
@@ -2,15 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  callPackage,
-  ffmpeg-ome ? callPackage ./ffmpeg-ome-minimal.nix { },
+  cmake,
   srt,
-  bc,
   pkg-config,
-  perl,
   openssl,
   zlib,
   libvpx,
+  libaom,
   libopus,
   libuuid,
   srtp,
@@ -19,45 +17,46 @@
   hiredis,
   spdlog,
   whisper-cpp,
+  ffmpeg_7,
 }:
 
 stdenv.mkDerivation rec {
   pname = "oven-media-engine";
-  version = "0.20.5";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "OvenMediaLabs";
     repo = "OvenMediaEngine";
     rev = "v${version}";
-    sha256 = "sha256-GIjQ8lTZ0jEcZkhvx7lQ8sbHJ9KbJT77FsNt2Ca997Y=";
+    sha256 = "sha256-T/ec3Ac9Kwu2GjdszfbXlGroSuDeOuiz/zxoPA3HBlo=";
   };
 
   patches = [
     ./compat.patch
   ];
 
-  makeFlags = [
-    "release"
-    "CONFIG_LIBRARY_PATHS="
-    "CONFIG_PKG_PATHS="
-    "GLOBAL_CC=$(CC)"
-    "GLOBAL_CXX=$(CXX)"
-    "GLOBAL_LD=$(CXX)"
-    "SHELL=${stdenv.shell}"
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DOME_USE_CLANG=OFF"
+    "-DOME_SKIP_DEPENDENCY_CHECK=ON"
+    "-DOME_BUILD_TESTS=OFF"
+    "-DOME_HWACCEL_NVIDIA=OFF"
+    "-DOME_HWACCEL_XMA=OFF"
   ];
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    bc
+    cmake
     pkg-config
-    perl
   ];
   buildInputs = [
     openssl
     srt
     zlib
-    ffmpeg-ome
+    ffmpeg_7
     libvpx
+    libaom
     libopus
     srtp
     jemalloc
@@ -68,22 +67,16 @@ stdenv.mkDerivation rec {
     whisper-cpp
   ];
 
-  preBuild = ''
-    cd src
-
-    patchShebangs core/colorg++
-    patchShebangs core/colorgcc
-    patchShebangs projects/main/update_git_info.sh
-
-    sed -i -e '/^CC =/d' -e '/^CXX =/d' -e '/^AR =/d' projects/third_party/pugixml-1.9/scripts/pugixml.make
-  '';
-
   installPhase = ''
-    install -Dm0755 bin/RELEASE/OvenMediaEngine $out/bin/OvenMediaEngine
+    runHook preInstall
+
+    install -Dm0755 bin/OvenMediaEngine $out/bin/OvenMediaEngine
     install -Dm0644 ../misc/conf_examples/Origin.xml $out/share/examples/origin_conf/Server.xml
     install -Dm0644 ../misc/conf_examples/Logger.xml $out/share/examples/origin_conf/Logger.xml
     install -Dm0644 ../misc/conf_examples/Edge.xml $out/share/examples/edge_conf/Server.xml
     install -Dm0644 ../misc/conf_examples/Logger.xml $out/share/examples/edge_conf/Logger.xml
+
+    runHook postInstall
   '';
 
   meta = {
