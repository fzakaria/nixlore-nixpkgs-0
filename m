From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hedgewars: add Darwin packaging support
Date: Tue, 19 May 2026 14:26:38 +0000
Message-ID: <521958.patch.cedfb2484540@nixpkgs.nixlore.dev>
In-Reply-To: <521958@nixpkgs.nixlore.dev>
References: <521958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521958/commits/cedfb24845404168bff3e0bc63a5e2a2a4a06aee
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Hedgewars on Darwin and add the platform-specific CMake adjustments needed to build against its dependencies.

Assisted-by: Codex (gpt-6-luna)
---
 .../he/hedgewars/cmake-darwin-arm64.patch     |  52 ++++++
 pkgs/by-name/he/hedgewars/package.nix         | 172 ++++++++++++++----
 2 files changed, 190 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/he/hedgewars/cmake-darwin-arm64.patch

diff --git a/pkgs/by-name/he/hedgewars/cmake-darwin-arm64.patch b/pkgs/by-name/he/hedgewars/cmake-darwin-arm64.patch
new file mode 100644
index 000000000000..aac359d201b1
--- /dev/null
+++ b/pkgs/by-name/he/hedgewars/cmake-darwin-arm64.patch
@@ -0,0 +1,52 @@
+--- hedgewars-src-1.0.3/cmake_modules/platform.cmake	2021-06-23 14:58:09.000000000 -0400
++++ hedgewars-patch-work/cmake_modules/platform.cmake	2026-05-17 21:52:13.746344437 -0400
+@@ -45,6 +45,7 @@
+         string(REGEX MATCH "[pP][pP][cC]+" powerpc_build "${CMAKE_OSX_ARCHITECTURES}")
+         string(REGEX MATCH "[iI]386+" i386_build "${CMAKE_OSX_ARCHITECTURES}")
+         string(REGEX MATCH "[xX]86_64+" x86_64_build "${CMAKE_OSX_ARCHITECTURES}")
++        string(REGEX MATCH "[aA][rR][mM]64+" arm64_build "${CMAKE_OSX_ARCHITECTURES}")
+         if(x86_64_build)
+             add_flag_prepend(CMAKE_Pascal_FLAGS -Px86_64)
+         elseif(i386_build)
+@@ -51,6 +52,9 @@
+             add_flag_prepend(CMAKE_Pascal_FLAGS -Pi386)
+         elseif(powerpc_build)
+             add_flag_prepend(CMAKE_Pascal_FLAGS -Ppowerpc)
++        elseif(arm64_build)
++            add_flag_prepend(CMAKE_Pascal_FLAGS -Paarch64)
++            add_flag_prepend(CMAKE_Pascal_FLAGS -WM11.0)
+         else()
+             message(FATAL_ERROR "Unknown architecture present in CMAKE_OSX_ARCHITECTURES (${CMAKE_OSX_ARCHITECTURES})")
+         endif()
+@@ -58,6 +62,9 @@
+         if(num_of_archs GREATER 1)
+             message("*** Only one architecture in CMAKE_OSX_ARCHITECTURES is supported, picking the first one ***")
+         endif()
++    elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "arm64|aarch64")
++        add_flag_prepend(CMAKE_Pascal_FLAGS -Paarch64)
++        add_flag_prepend(CMAKE_Pascal_FLAGS -WM11.0)
+     elseif(CMAKE_SIZEOF_VOID_P MATCHES "8")
+         #if that variable is not set check if we are on x86_64 and if so force it, else use default
+         add_flag_prepend(CMAKE_Pascal_FLAGS -Px86_64)
+--- hedgewars-src-1.0.3/hedgewars/CMakeLists.txt	2025-07-22 13:12:55.000000000 -0400
++++ hedgewars-patch-work/hedgewars/CMakeLists.txt	2026-05-17 21:52:13.747145614 -0400
+@@ -132,3 +132,16 @@
+     #set the correct library or framework style depending on the main SDL
+-    string(FIND "${SDL2_LIBRARIES}" "dylib" sdl_framework)
++    # In nixpkgs SDL2_LIBRARIES is a cmake target name (SDL2::SDL2), not a file path,
++    # so string(FIND "dylib") always fails. Force the dylib path and extract library
++    # directories from cmake imported-target properties for FPC -Fl search paths.
++    set(sdl_framework 1)
++    get_target_property(_sdl2_loc SDL2::SDL2 IMPORTED_LOCATION_RELEASE)
++    if(NOT _sdl2_loc)
++        get_target_property(_sdl2_loc SDL2::SDL2 IMPORTED_LOCATION)
++    endif()
++    get_filename_component(_sdl2_dir ${_sdl2_loc} PATH)
++    get_filename_component(_sdl2_image_dir ${SDL2_IMAGE_LIBRARY} PATH)
++    get_filename_component(_sdl2_mixer_dir ${SDL2_MIXER_LIBRARY} PATH)
++    get_filename_component(_sdl2_ttf_dir ${SDL2_TTF_LIBRARY} PATH)
++    get_filename_component(_sdl2_net_dir ${SDL2_NET_LIBRARY} PATH)
++    add_flag_append(CMAKE_Pascal_FLAGS "-Fl${_sdl2_dir} -Fl${_sdl2_image_dir} -Fl${_sdl2_mixer_dir} -Fl${_sdl2_ttf_dir} -Fl${_sdl2_net_dir}")
+     if(${sdl_framework} GREATER -1)
+         add_flag_append(CMAKE_Pascal_FLAGS "-k-lsdl2 -k-lsdl2_image -k-lsdl2_mixer -k-lsdl2_ttf -k-lsdl2_net")
+     else()
diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 7cb53e0c47b3..cb067800d788 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -1,12 +1,11 @@
 {
-  stdenv,
   SDL2_image,
+  stdenv,
   SDL2_ttf,
   SDL2_net,
   fpc,
   haskell,
   ffmpeg,
-  libglut,
   lib,
   fetchurl,
   fetchpatch,
@@ -19,34 +18,21 @@
   libpng,
   libGL,
   libGLU,
+  libglut,
   physfs,
   qt5,
-  withServer ? true,
+  hicolor-icon-theme,
+  withServer ? !stdenv.hostPlatform.isDarwin,
 }:
 
 let
   inherit (qt5) qtbase qttools wrapQtAppsHook;
-
-  ghc = haskell.packages.ghc94.ghcWithPackages (
-    pkgs: with pkgs; [
-      SHA
-      bytestring
-      entropy
-      hslogger
-      network
-      pkgs.zlib
-      random
-      regex-tdfa
-      sandi
-      utf8-string
-      vector
-    ]
-  );
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hedgewars";
   version = "1.0.3";
 
+  # Fetchg is disabled due to adversarial auth conditions
   src = fetchurl {
     url = "https://hedgewars.org/download/releases/hedgewars-src-${finalAttrs.version}.tar.bz2";
     hash = "sha256-xcGHfAuuE1THXSuVJ7b5qfeemZMuXQix9vfeFwgGYTA=";
@@ -58,8 +44,54 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/hedgewars/-/raw/1b03bb9764d38fa6020552174676a9e024d8b18e/ffmpeg-9.patch?inline=false";
       hash = "sha256-J8W8WvQgcteKoUUVDxBINVhMzmec+UuWWltKZ2aq9Go=";
     })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ./cmake-darwin-arm64.patch
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-deprecated-declarations -Wno-format-security";
+
+  postPatch = ''
+    # cmake >= 3.20 rejects get_target_property with LOCATION.
+    substituteInPlace misc/liblua/CMakeLists.txt \
+      --replace-fail 'get_target_property(lua_fullpath lua LOCATION)' \
+                     'set(lua_fullpath "$<TARGET_FILE:lua>")'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Anchor the bundle prefix to the Nix store path so cmake installs into
+    # $out/Hedgewars.app/... rather than a bare relative path outside the store.
+    substituteInPlace cmake_modules/paths.cmake \
+      --replace-fail \
+        'set(CMAKE_INSTALL_PREFIX "Hedgewars.app/Contents/MacOS/")' \
+        'set(CMAKE_INSTALL_PREFIX "''${CMAKE_INSTALL_PREFIX}/Hedgewars.app/Contents/MacOS/")'
+
+    # hedgewars passes the full physfs dylib path to -Fl but should pass the dir.
+    substituteInPlace hedgewars/CMakeLists.txt \
+      --replace-fail \
+        'add_flag_append(CMAKE_Pascal_FLAGS "-Fl''${PHYSFS_LIBRARY}")' \
+        'add_flag_append(CMAKE_Pascal_FLAGS "-Fl''${PHYSFS_LIBRARY_DIR}")'
+
+    # Apple SDK 14+ no longer ships libz.tbd, so FPC cannot find it via the
+    # baked-in SDK path.
+    substituteInPlace hedgewars/CMakeLists.txt \
+      --replace-fail \
+        'add_flag_append(CMAKE_Pascal_FLAGS "-k-L''${PNG_LIBRARY_DIR} -Fl''${PNG_LIBRARY_DIR}")' \
+        'add_flag_append(CMAKE_Pascal_FLAGS "-k-L''${PNG_LIBRARY_DIR} -Fl''${PNG_LIBRARY_DIR} -Fl${zlib.out}/lib")'
+
+    # SDLInteraction.h explicitly undefs and resets MAC_OS_X_VERSION_MIN_REQUIRED
+    # to MAC_OS_X_VERSION_10_6 (= 1060) just before including SDL_mixer.h.
+    substituteInPlace QTfrontend/util/SDLInteraction.h \
+      --replace-fail 'MAC_OS_X_VERSION_10_6' 'MAC_OS_X_VERSION_10_7'
+
+  '';
+
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Reset to 10.13 so the Nix clang wrapper emits -mmacos-version-min=10.13
+    # rather than the nixpkgs apple-sdk default of 14.0, which would make
+    # MAC_OS_X_VERSION_MIN_REQUIRED resolve below the value sdl2-compat requires.
+    export MACOSX_DEPLOYMENT_TARGET=10.13
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -76,32 +108,76 @@ stdenv.mkDerivation (finalAttrs: {
     fpc
     lua5_1
     ffmpeg
-    libglut
     physfs
     qtbase
+    hicolor-icon-theme
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libGL
+    libGLU
+    libglut
   ]
-  ++ lib.optional withServer ghc;
+  ++ lib.optionals withServer [
+    (haskell.packages.ghc948.ghcWithPackages (
+      hpkgs: with hpkgs; [
+        SHA
+        aeson
+        bytestring
+        entropy
+        hslogger
+        mtl
+        network
+        network-bsd
+        random
+        regex-tdfa
+        sandi
+        text
+        utf8-string
+        vector
+        yaml
+        # This attribute must be explicit: the outer `zlib` argument is the C library.
+        hpkgs.zlib
+      ]
+    ))
+  ];
 
   cmakeFlags = [
-    "-DNOVERSIONINFOUPDATE=ON"
-    "-DNOSERVER=${if withServer then "OFF" else "ON"}"
+    (lib.cmakeBool "NOVERSIONINFOUPDATE" true)
+    (lib.cmakeBool "NOSERVER" (!withServer))
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Prevents fixup_bundle from running (it needs OggVorbis and fails in sandbox).
+    (lib.cmakeBool "SKIPBUNDLE" true)
+    (lib.cmakeOptionType "STRING" "CMAKE_OSX_DEPLOYMENT_TARGET" "10.13")
+    (lib.cmakeBool "NOAUTOUPDATE" true)
   ];
 
-  env.NIX_LDFLAGS = lib.concatMapStringsSep " " (e: "-rpath ${e}/lib") [
+  # runtimeDependencies adds -rpath entries via cc-wrapper so the Qt frontend
+  # and C helpers can find these libraries without LD_LIBRARY_PATH at runtime.
+  runtimeDependencies = [
     SDL2.out
     SDL2_image
     SDL2_mixer
     SDL2_net
     SDL2_ttf
-    libGL
-    libGLU
     libpng.out
     lua5_1
     physfs
     zlib.out
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libGL
+    libGLU
   ];
 
-  qtWrapperArgs = [
+  # Build system isn't well-behaved
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-framework Foundation -framework AppKit -lobjc";
+
+  # wrapQtAppsHook would wrap every executable it finds, including dylibs in
+  # Frameworks/, replacing them with shell scripts dyld cannot load.
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  qtWrapperArgs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
@@ -113,16 +189,43 @@ stdenv.mkDerivation (finalAttrs: {
     ])
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    wrapQtApp "$out/Hedgewars.app/Contents/MacOS/hedgewars"
+  '';
+
+  postInstall =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      install -Dm644 "$out/share/hedgewars/Data/misc/hedgewars.desktop" \
+        "$out/share/applications/hedgewars.desktop"
+
+      substituteInPlace "$out/share/applications/hedgewars.desktop" \
+        --replace-fail "Exec=hedgewars" "Exec=$out/bin/hedgewars"
+
+      for size in 16 32 48 64 128 256 512; do
+        install -Dm644 "$NIX_BUILD_TOP/$sourceRoot/misc/hedgewars.png" \
+          "$out/share/icons/hicolor/''${size}x''${size}/apps/hedgewars.png"
+      done
+
+      install -Dm644 "$NIX_BUILD_TOP/$sourceRoot/share/hedgewars.appdata.xml" \
+        "$out/share/metainfo/hedgewars.appdata.xml"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Expose the bundle binary on PATH so that wrapQtAppsHook wraps it and
+      # it is accessible without invoking the .app bundle directly.
+      mkdir -p "$out/bin"
+      ln -s "$out/Hedgewars.app/Contents/MacOS/hedgewars" "$out/bin/hedgewars"
+    ''
+    + ''
+      install -Dm644 "$NIX_BUILD_TOP/$sourceRoot/Fonts_LICENSE.txt" \
+        "$out/share/licenses/hedgewars/Fonts_LICENSE.txt"
+    '';
+
   meta = {
     description = "Funny turn-based artillery game, featuring fighting hedgehogs";
     homepage = "https://hedgewars.org/";
     license = with lib.licenses; [
       gpl2Only
-
-      # Assets
       fdl12Only
-
-      # Fonts
       bitstreamVera
       asl20
     ];
@@ -147,13 +250,14 @@ stdenv.mkDerivation (finalAttrs: {
       the island, or through a hole in the bottom of it), it is thrown off
       either side of the arena or when its health is reduced, typically from
       contact with explosions, to zero (the damage dealt to the attacked
-      hedgehog or hedgehogs after a player's or CPU turn is shown only when
-      all movement on the battlefield has ceased).'';
+      hedgehog or hedgehogs after a player's or CPU turn is shown only after
+      all movement on the battlefield has ceased).
+    '';
     maintainers = with lib.maintainers; [
       kragniz
       fpletz
       philocalyst
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
