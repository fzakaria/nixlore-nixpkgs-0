From: "Thies Oelerich" <thies.oelerich@tuwien.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Plotjuggler build works now
Date: Mon, 30 Mar 2026 11:33:27 +0000
Message-ID: <504969.patch.4561f6dc5547@nixpkgs.nixlore.dev>
In-Reply-To: <504969@nixpkgs.nixlore.dev>
References: <504969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504969/commits/4561f6dc554720cd14eea750f7100028e9142ac6
X-GitHub-Login: Thieso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/plotjuggler/default.nix  | 195 ++++++++++++++++--
 pkgs/top-level/all-packages.nix               |  17 --
 2 files changed, 177 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/science/robotics/plotjuggler/default.nix b/pkgs/applications/science/robotics/plotjuggler/default.nix
index 1af8679f7e31..5a0bac83a2ab 100644
--- a/pkgs/applications/science/robotics/plotjuggler/default.nix
+++ b/pkgs/applications/science/robotics/plotjuggler/default.nix
@@ -1,27 +1,49 @@
-{ lib
-, cmake
-, extra-cmake-modules
-, fetchFromGitHub
-, mkDerivation
-, mosquitto
-, protobuf
-, qtbase
-, qtsvg
-, qtwebsockets
-, qtx11extras
-, zeromq
-, zstd
+{
+  lib,
+  cmake,
+  extra-cmake-modules,
+  fetchFromGitHub,
+  fetchurl,
+  mkDerivation,
+  mosquitto,
+  protobuf,
+  qtbase,
+  qtsvg,
+  qtwebsockets,
+  qtx11extras,
+  zeromq,
+  zstd,
+  lz4,
+  lua5_4,
+  fmt,
+  nlohmann_json,
+  stdenv,
+  libglvnd,
 }:
 
 mkDerivation rec {
-  pname = "PlotJuggler";
-  version = "3.6.0";
+  pname = "plotjuggler";
+  version = "3.16.0";
 
   src = fetchFromGitHub {
     owner = "facontidavide";
     repo = "PlotJuggler";
     rev = version;
-    sha256 = "sha256-b/0ttdTF5BFTSP6DGMUg0bziwJQ2SRK3fsTeKoxkzjc=";
+    sha256 = "sha256-Bifhh/8C1ltvtpV/zRQabY4celNmHiD57hrCm8B8Bvg=";
+  };
+
+  # Fetch wasmer separately since it's a prebuilt binary
+  wasmer = fetchurl {
+    url = "https://github.com/wasmerio/wasmer/releases/download/v7.0.1/wasmer-linux-amd64.tar.gz";
+    sha256 = "sha256-EKVYhbEetRsGuyT/GE+s3owqg8JSeCoMBOekaSZjDXI=";
+  };
+
+  # Fetch data_tamer since it's not packaged in nixpkgs
+  dataTamer = fetchFromGitHub {
+    owner = "PickNikRobotics";
+    repo = "data_tamer";
+    rev = "1.0.3";
+    sha256 = "sha256-hGfoU6oK7vh39TRCBTYnlqEsvGLWCsLVRBXh3RDrmnY=";
   };
 
   nativeBuildInputs = [
@@ -38,11 +60,149 @@ mkDerivation rec {
     qtx11extras
     zeromq
     zstd
+    lz4
+    lua5_4
+    fmt
+    nlohmann_json
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    # OpenGL support on Linux
+    libglvnd
   ];
 
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DCPM_USE_LOCAL_PACKAGES=ON"
+    # Provide system dependencies
+    "-DLua_FOUND=TRUE"
+    "-DLUA_INCLUDE_DIR=${lua5_4}/include"
+    "-DLUA_LIBRARIES=${lua5_4}/lib/liblua.so"
+    "-Dfmt_FOUND=TRUE"
+    "-Dfmt_DIR=${fmt}/lib/cmake/fmt"
+    "-DNLOHMANN_JSON_INCLUDE_DIR=${nlohmann_json}/include"
+  ];
+
+  # Extract wasmer and setup data_tamer before building
+  preConfigure = ''
+    # Extract wasmer
+    mkdir -p wasmer_dir
+    tar -xzf ${wasmer} -C wasmer_dir
+    export WASMER_DIR=$PWD/wasmer_dir
+
+    # Setup data_tamer
+    mkdir -p $NIX_BUILD_TOP/data_tamer
+    cp -r ${dataTamer}/* $NIX_BUILD_TOP/data_tamer/
+    chmod -R u+w $NIX_BUILD_TOP/data_tamer
+
+    # Add WASMER_DIR to cmake flags
+    cmakeFlags="$cmakeFlags -DWASMER_DIR=$WASMER_DIR"
+  '';
+
+  # Rewrite cmake files to use system libraries
+  postPatch = ''
+        # Rewrite lz4 cmake to use system library
+        cat > cmake/find_or_download_lz4.cmake <<'CMAKEEOF'
+    function(find_or_download_lz4)
+      if(TARGET LZ4::lz4_static)
+        message(STATUS "LZ4 targets already defined")
+        return()
+      endif()
+
+      # Use system lz4
+      find_library(LZ4_LIBRARY NAMES lz4 REQUIRED)
+      find_path(LZ4_INCLUDE_DIR NAMES lz4.h REQUIRED)
+
+      add_library(lz4_static UNKNOWN IMPORTED)
+      set_target_properties(lz4_static PROPERTIES
+        IMPORTED_LOCATION "''${LZ4_LIBRARY}"
+        INTERFACE_INCLUDE_DIRECTORIES "''${LZ4_INCLUDE_DIR}")
+
+      add_library(LZ4::lz4_static ALIAS lz4_static)
+      set(LZ4_FOUND TRUE CACHE BOOL "LZ4 found")
+    endfunction()
+    CMAKEEOF
+
+        # Rewrite zstd cmake to use system library
+        cat > cmake/find_or_download_zstd.cmake <<'CMAKEEOF'
+    function(find_or_download_zstd)
+      if(TARGET zstd::libzstd_static)
+        message(STATUS "ZSTD targets already defined")
+        return()
+      endif()
+
+      # Use system zstd
+      find_library(ZSTD_LIBRARY NAMES zstd REQUIRED)
+      find_path(ZSTD_INCLUDE_DIR NAMES zstd.h REQUIRED)
+
+      add_library(libzstd_static UNKNOWN IMPORTED)
+      set_target_properties(libzstd_static PROPERTIES
+        IMPORTED_LOCATION "''${ZSTD_LIBRARY}"
+        INTERFACE_INCLUDE_DIRECTORIES "''${ZSTD_INCLUDE_DIR}")
+
+      add_library(zstd::libzstd_static ALIAS libzstd_static)
+      set(ZSTD_FOUND TRUE CACHE BOOL "ZSTD found")
+    endfunction()
+    CMAKEEOF
+
+        # Rewrite data_tamer cmake to use our downloaded copy
+        cat > cmake/find_or_download_data_tamer.cmake <<'CMAKEEOF'
+    function(find_or_download_data_tamer)
+      if(NOT TARGET data_tamer_parser AND NOT TARGET data_tamer::parser)
+        add_library(data_tamer_parser INTERFACE)
+        target_include_directories(
+          data_tamer_parser
+          INTERFACE "$ENV{NIX_BUILD_TOP}/data_tamer/data_tamer_cpp/include")
+        add_library(data_tamer::parser ALIAS data_tamer_parser)
+      endif()
+    endfunction()
+    CMAKEEOF
+
+        # Rewrite wasmer cmake to use our downloaded copy
+        cat > cmake/download_wasmer.cmake <<'CMAKEEOF'
+    function(download_wasmer)
+      if(TARGET wasmer::wasmer)
+        return()
+      endif()
+
+      set(wasmer_SOURCE_DIR ''${WASMER_DIR})
+
+      set(WASMER_STATIC_LIBRARY_NAME ''${CMAKE_STATIC_LIBRARY_PREFIX}wasmer''${CMAKE_STATIC_LIBRARY_SUFFIX})
+
+      if(WIN32 AND NOT MINGW)
+        add_library(wasmer::wasmer SHARED IMPORTED GLOBAL)
+        set_target_properties(wasmer::wasmer PROPERTIES
+            IMPORTED_IMPLIB   "''${wasmer_SOURCE_DIR}/lib/wasmer.dll.lib"
+            IMPORTED_LOCATION "''${wasmer_SOURCE_DIR}/lib/wasmer.dll"
+            INTERFACE_INCLUDE_DIRECTORIES "''${wasmer_SOURCE_DIR}/include"
+            INTERFACE_LINK_LIBRARIES "ws2_32;advapi32;userenv;ntdll;bcrypt")
+      else()
+        if(NOT EXISTS "''${wasmer_SOURCE_DIR}/lib/''${WASMER_STATIC_LIBRARY_NAME}")
+          message(FATAL_ERROR "wasmer library not found: ''${wasmer_SOURCE_DIR}/lib/''${WASMER_STATIC_LIBRARY_NAME}")
+        endif()
+        add_library(wasmer::wasmer UNKNOWN IMPORTED GLOBAL)
+        set_target_properties(wasmer::wasmer PROPERTIES
+            IMPORTED_LOCATION "''${wasmer_SOURCE_DIR}/lib/''${WASMER_STATIC_LIBRARY_NAME}"
+            INTERFACE_INCLUDE_DIRECTORIES "''${wasmer_SOURCE_DIR}/include")
+        if(WIN32)
+          set_property(TARGET wasmer::wasmer APPEND PROPERTY
+              INTERFACE_LINK_LIBRARIES "ws2_32;advapi32;userenv;ntdll;bcrypt")
+          set_property(TARGET wasmer::wasmer APPEND PROPERTY
+              INTERFACE_COMPILE_DEFINITIONS "WASM_API_EXTERN=;WASI_API_EXTERN=")
+        else()
+          set_property(TARGET wasmer::wasmer APPEND PROPERTY
+              INTERFACE_LINK_LIBRARIES "pthread;dl;m")
+        endif()
+      endif()
+
+      set(wasmer_FOUND TRUE CACHE BOOL "Whether wasmer was found or downloaded")
+    endfunction()
+    CMAKEEOF
+  '';
+
   # Remove executable bit from libraries so they don't get wrapped in wrap-qt-apps-hook
   preFixup = ''
-    chmod -x $out/bin/*.dylib $out/bin/*.so
+    chmod -x $out/bin/*.dylib $out/bin/*.so 2>/dev/null || true
   '';
 
   meta = with lib; {
@@ -53,4 +213,3 @@ mkDerivation rec {
     platforms = platforms.unix;
   };
 }
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c32d9a81c61..ea2e8210301a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9017,7 +9017,6 @@ with pkgs;
 
   libzim = callPackage ../development/libraries/libzim {};
 
-
   libzmf = callPackage ../development/libraries/libzmf {};
 
   libreddit = callPackage ../servers/libreddit {
@@ -13285,7 +13284,6 @@ with pkgs;
 
   zpool-iostat-viz = callPackage ../tools/filesystems/zpool-iostat-viz { };
 
-
   ### SHELLS
 
   runtimeShell = "${runtimeShellPackage}${runtimeShellPackage.shellPath}";
@@ -15779,7 +15777,6 @@ with pkgs;
 
   pachyderm = callPackage ../applications/networking/cluster/pachyderm { };
 
-
   # PHP interpreters, packages and extensions.
   #
   # Set default PHP interpreter, extensions and packages
@@ -15807,7 +15804,6 @@ with pkgs;
   php80Extensions = recurseIntoAttrs php80.extensions;
   php80Packages = recurseIntoAttrs php80.packages;
 
-
   picoc = callPackage ../development/interpreters/picoc {};
 
   picolisp = callPackage ../development/interpreters/picolisp {};
@@ -18280,7 +18276,6 @@ with pkgs;
 
   belle-sip = callPackage ../development/libraries/belle-sip { };
 
-
   bicpl = callPackage ../development/libraries/science/biology/bicpl { };
 
   bicgl = callPackage ../development/libraries/science/biology/bicgl { inherit (darwin.apple_sdk.frameworks) GLUT; };
@@ -18290,7 +18285,6 @@ with pkgs;
     then pkgs."androidndkPkgs_${stdenv.hostPlatform.ndkVer}".libraries
     else callPackage ../os-specific/linux/bionic-prebuilt { };
 
-
   bobcat = callPackage ../development/libraries/bobcat
     (lib.optionalAttrs (with stdenv.hostPlatform; isAarch64 && isLinux) {
       # C++20 is required, aarch64-linux has gcc 9 by default
@@ -19288,7 +19282,6 @@ with pkgs;
 
   qt-mobility = callPackage ../development/libraries/qt-mobility {};
 
-
   qtstyleplugin-kvantum-qt4 = callPackage ../development/libraries/qtstyleplugin-kvantum-qt4 { };
 
   qxmpp = libsForQt5.callPackage ../development/libraries/qxmpp {};
@@ -19428,7 +19421,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
   };
 
-
   # On darwin gtk uses cocoa by default instead of x11.
   gtk3-x11 = gtk3.override {
     cairo = cairo.override { x11Support = true; };
@@ -20390,7 +20382,6 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook264;
   };
 
-
   libhangul = callPackage ../development/libraries/libhangul { };
 
   libharu = callPackage ../development/libraries/libharu { };
@@ -23247,7 +23238,6 @@ with pkgs;
     jdk = jdk8;
   };
 
-
   ### DEVELOPMENT / LIBRARIES / JAVASCRIPT
 
   yuicompressor = callPackage ../development/tools/yuicompressor { };
@@ -23333,7 +23323,6 @@ with pkgs;
   # Alternative lisp-modules implementation
   lispPackages_new = recurseIntoAttrs (callPackage ../development/lisp-modules-new/lisp-packages.nix {});
 
-
   ### DEVELOPMENT / PERL MODULES
 
   perlInterpreters = callPackages ../development/interpreters/perl {};
@@ -25874,7 +25863,6 @@ with pkgs;
     withNetworkd = true;
   };
 
-
   udev = systemd; # TODO: change to systemdMinimal
 
   systemd-wait = callPackage ../os-specific/linux/systemd-wait { };
@@ -27457,7 +27445,6 @@ with pkgs;
     boost = boost175;
   };
 
-
   armcord = callPackage ../applications/networking/instant-messengers/armcord { };
 
   aumix = callPackage ../applications/audio/aumix {
@@ -33283,7 +33270,6 @@ with pkgs;
   };
   libfakeXinerama = callPackage ../tools/X11/xpra/libfakeXinerama.nix { };
 
-
   xplayer = callPackage ../applications/video/xplayer {
     inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad;
     inherit (cinnamon) xapp;
@@ -34964,7 +34950,6 @@ with pkgs;
 
   xmoto = callPackage ../games/xmoto { };
 
-
   inherit (callPackage ../games/xonotic { })
     xonotic-data
     xonotic;
@@ -34984,7 +34969,6 @@ with pkgs;
   xonotic-glx-unwrapped = xonotic-glx.xonotic-unwrapped;
   xonotic-dedicated-unwrapped = xonotic-dedicated.xonotic-unwrapped;
 
-
   xpilot-ng = callPackage ../games/xpilot { };
   bloodspilot-server = callPackage ../games/xpilot/bloodspilot-server.nix { };
   bloodspilot-client = callPackage ../games/xpilot/bloodspilot-client.nix { };
@@ -35977,7 +35961,6 @@ with pkgs;
     gmp-static = gmp.override { withStatic = true; };
   };
 
-
   inherit (callPackages ../applications/science/logic/z3 { python = python2; })
     z3_4_11
     z3_4_8
