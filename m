From: "Philipp" <philipp@trsk.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oven-media-engine: 0.20.5 -> 0.21.0
Date: Sun, 18 Oct 2026 08:46:34 +0000
Message-ID: <575532.patch.5e865ba46b8e@nixpkgs.nixlore.dev>
In-Reply-To: <575532@nixpkgs.nixlore.dev>
References: <575532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575532/commits/5e865ba46b8e59a223cb9cfbb9e89d841a040c69
X-GitHub-Login: findus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 538991b52a2f9e36c2c49ec6edb0aae9f93030e5)
---
 maintainers/maintainer-list.nix               |  7 ++
 .../by-name/ov/oven-media-engine/compat.patch | 47 ++++++++++++++
 pkgs/by-name/ov/oven-media-engine/package.nix | 65 +++++++++----------
 3 files changed, 85 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/ov/oven-media-engine/compat.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 42f204dc1cc8..ab5092521fd0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8985,6 +8985,13 @@
     githubId = 41450706;
     name = "fin-w";
   };
+  findus = {
+    email = "findus-nix@trsk.cc";
+    github = "findus";
+    githubId = 7995019;
+    matrix = "@findus:stratum0.org";
+    name = "findus";
+  };
   fionera = {
     email = "nix@fionera.de";
     github = "fionera";
diff --git a/pkgs/by-name/ov/oven-media-engine/compat.patch b/pkgs/by-name/ov/oven-media-engine/compat.patch
new file mode 100644
index 000000000000..6ef18ca05b93
--- /dev/null
+++ b/pkgs/by-name/ov/oven-media-engine/compat.patch
@@ -0,0 +1,47 @@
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
+@@ -8,7 +8,7 @@
+ //==============================================================================
+ #pragma once
+ 
+-#include <spdlog/fmt/bundled/format.h>
++#include <spdlog/fmt/fmt.h>
+ 
+ #include <functional>
+ #include <iostream>
+diff -ruN ome-orig/src/base/ovlibrary/logger/logger.h ome-test-src/src/base/ovlibrary/logger/logger.h
+--- a/src/base/ovlibrary/logger/logger.h	2026-09-29 23:28:36.074466267 +0200
++++ b/src/base/ovlibrary/logger/logger.h	2026-09-29 23:28:36.114294545 +0200
+@@ -8,7 +8,7 @@
+ //==============================================================================
+ #pragma once
+ 
+-#include <spdlog/fmt/bundled/format.h>
++#include <spdlog/fmt/fmt.h>
+ 
+ #include <cstdarg>
+ #include <map>
diff --git a/pkgs/by-name/ov/oven-media-engine/package.nix b/pkgs/by-name/ov/oven-media-engine/package.nix
index 359ac998a8d9..d2b60c4db708 100644
--- a/pkgs/by-name/ov/oven-media-engine/package.nix
+++ b/pkgs/by-name/ov/oven-media-engine/package.nix
@@ -2,95 +2,92 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cmake,
   srt,
-  bc,
   pkg-config,
-  perl,
   openssl,
   zlib,
-  ffmpeg,
   libvpx,
+  libaom,
   libopus,
   libuuid,
   srtp,
   jemalloc,
   pcre2,
   hiredis,
+  spdlog,
+  whisper-cpp,
+  ffmpeg_7,
 }:
 
 stdenv.mkDerivation rec {
   pname = "oven-media-engine";
-  version = "0.17.1";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
-    owner = "AirenSoft";
+    owner = "OvenMediaLabs";
     repo = "OvenMediaEngine";
     rev = "v${version}";
-    sha256 = "sha256-fYvP1mk32lrnYxWdpI1WqEUxAfHsQH3Ng0JLC/GbjrY=";
+    sha256 = "sha256-T/ec3Ac9Kwu2GjdszfbXlGroSuDeOuiz/zxoPA3HBlo=";
   };
 
   patches = [
-    # ffmpeg 7.0 Update: Use new channel layout
-    # https://github.com/AirenSoft/OvenMediaEngine/pull/1626
-    ./support-ffmpeg-7.patch
+    ./compat.patch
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
-    ffmpeg
+    ffmpeg_7
     libvpx
+    libaom
     libopus
     srtp
     jemalloc
     pcre2
     libuuid
     hiredis
+    spdlog
+    whisper-cpp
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
-    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-    broken = true;
     description = "Open-source streaming video service with sub-second latency";
     mainProgram = "OvenMediaEngine";
     homepage = "https://ovenmediaengine.com";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ lukegb ];
+    maintainers = with lib.maintainers; [
+      lukegb
+      findus
+    ];
     platforms = lib.platforms.linux;
   };
 }
