From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/games/doom-ports: migrate to by-name
Date: Sat, 01 Nov 2025 01:42:02 +0000
Message-ID: <457411.patch.9b316df866ea@nixpkgs.nixlore.dev>
In-Reply-To: <457411@nixpkgs.nixlore.dev>
References: <457411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457411/commits/9b316df866ea4b3cc2ae2a3472fd98da2604198b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enyo-launcher/package.nix     |  33 +++++
 pkgs/by-name/fm/fmodex/package.nix            |  68 ++++++++++
 pkgs/by-name/za/zandronum-server/package.nix  |   7 +
 pkgs/by-name/za/zandronum/package.nix         | 126 ++++++++++++++++++
 pkgs/by-name/za/zandronum/sqlite.nix          |  29 ++++
 .../za/zandronum/zan_configure_impurity.patch |  67 ++++++++++
 .../doom-ports/enyo-launcher/default.nix      |  33 -----
 pkgs/games/doom-ports/zandronum/default.nix   | 126 ------------------
 pkgs/games/doom-ports/zandronum/fmod.nix      |  68 ----------
 pkgs/games/doom-ports/zandronum/sqlite.nix    |  29 ----
 .../zandronum/zan_configure_impurity.patch    |  67 ----------
 pkgs/top-level/all-packages.nix               |  12 --
 12 files changed, 330 insertions(+), 335 deletions(-)
 create mode 100644 pkgs/by-name/en/enyo-launcher/package.nix
 create mode 100644 pkgs/by-name/fm/fmodex/package.nix
 create mode 100644 pkgs/by-name/za/zandronum-server/package.nix
 create mode 100644 pkgs/by-name/za/zandronum/package.nix
 create mode 100644 pkgs/by-name/za/zandronum/sqlite.nix
 create mode 100644 pkgs/by-name/za/zandronum/zan_configure_impurity.patch
 delete mode 100644 pkgs/games/doom-ports/enyo-launcher/default.nix
 delete mode 100644 pkgs/games/doom-ports/zandronum/default.nix
 delete mode 100644 pkgs/games/doom-ports/zandronum/fmod.nix
 delete mode 100644 pkgs/games/doom-ports/zandronum/sqlite.nix
 delete mode 100644 pkgs/games/doom-ports/zandronum/zan_configure_impurity.patch

diff --git a/pkgs/by-name/en/enyo-launcher/package.nix b/pkgs/by-name/en/enyo-launcher/package.nix
new file mode 100644
index 000000000000..7db29bca5f6a
--- /dev/null
+++ b/pkgs/by-name/en/enyo-launcher/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  cmake,
+  qt6,
+}:
+stdenv.mkDerivation rec {
+  pname = "enyo-launcher";
+  version = "2.0.7";
+
+  src = fetchFromGitLab {
+    owner = "sdcofer70";
+    repo = "enyo-launcher";
+    rev = version;
+    hash = "sha256-Ig1b+JylRlxhl5k5ys9SOGMYw3eUxXyoVXt3YNeWNqI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [ qt6.qtbase ];
+
+  meta = {
+    homepage = "https://gitlab.com/sdcofer70/enyo-launcher";
+    description = "Frontend for Doom engines";
+    mainProgram = "enyo-launcher";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.usrfriendly ];
+  };
+}
diff --git a/pkgs/by-name/fm/fmodex/package.nix b/pkgs/by-name/fm/fmodex/package.nix
new file mode 100644
index 000000000000..030f20e084e4
--- /dev/null
+++ b/pkgs/by-name/fm/fmodex/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  alsa-lib,
+  libpulseaudio,
+  undmg,
+}:
+
+let
+  bits = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") "64";
+  libPath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    alsa-lib
+    libpulseaudio
+  ];
+
+in
+stdenv.mkDerivation rec {
+  pname = "fmod";
+  version = "4.44.64";
+  shortVersion = builtins.replaceStrings [ "." ] [ "" ] version;
+
+  src = fetchurl (
+    if stdenv.hostPlatform.isLinux then
+      {
+        url = "https://zdoom.org/files/fmod/fmodapi${shortVersion}linux.tar.gz";
+        sha256 = "047hk92xapwwqj281f4zwl0ih821rrliya70gfj82sdfjh9lz8i1";
+      }
+    else
+      {
+        url = "https://zdoom.org/files/fmod/fmodapi${shortVersion}mac-installer.dmg";
+        sha256 = "1m1y4cpcwpkl8x31d3s68xzp107f343ma09w2437i2adn5y7m8ii";
+      }
+  );
+
+  nativeBuildInputs = [ undmg ];
+
+  dontStrip = true;
+  dontPatchELF = true;
+  dontBuild = true;
+
+  installPhase =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm755 api/lib/libfmodex${bits}-${version}.so $out/lib/libfmodex-${version}.so
+      ln -s libfmodex-${version}.so $out/lib/libfmodex.so
+      patchelf --set-rpath ${libPath} $out/lib/libfmodex.so
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install -D api/lib/libfmodex.dylib $out/lib/libfmodex.dylib
+      install -D api/lib/libfmodexL.dylib $out/lib/libfmodexL.dylib
+    ''
+    + ''
+      cp -r api/inc $out/include
+    '';
+
+  meta = with lib; {
+    description = "Programming library and toolkit for the creation and playback of interactive audio";
+    homepage = "http://www.fmod.org/";
+    license = licenses.unfreeRedistributable;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+    ];
+    maintainers = [ maintainers.lassulus ];
+  };
+}
diff --git a/pkgs/by-name/za/zandronum-server/package.nix b/pkgs/by-name/za/zandronum-server/package.nix
new file mode 100644
index 000000000000..12056a754794
--- /dev/null
+++ b/pkgs/by-name/za/zandronum-server/package.nix
@@ -0,0 +1,7 @@
+{
+  zandronum,
+}:
+
+zandronum.override {
+  serverOnly = true;
+}
diff --git a/pkgs/by-name/za/zandronum/package.nix b/pkgs/by-name/za/zandronum/package.nix
new file mode 100644
index 000000000000..eaeddab5c79a
--- /dev/null
+++ b/pkgs/by-name/za/zandronum/package.nix
@@ -0,0 +1,126 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  makeWrapper,
+  callPackage,
+  soundfont-fluid,
+  SDL_compat,
+  libGL,
+  libopus,
+  glew,
+  bzip2,
+  zlib,
+  libjpeg,
+  fluidsynth,
+  fmodex,
+  openssl,
+  gtk2,
+  python3,
+  game-music-emu,
+  serverOnly ? false,
+}:
+
+let
+  suffix = lib.optionalString serverOnly "-server";
+  fmod = fmodex; # fmodex is on nixpkgs now
+  sqlite = callPackage ./sqlite.nix { };
+  clientLibPath = lib.makeLibraryPath [ fluidsynth ];
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zandronum${suffix}";
+  version = "3.2.1";
+
+  src = fetchFromGitLab {
+    domain = "foss.heptapod.net";
+    owner = "zandronum";
+    repo = "zandronum-stable";
+    tag = "ZA_${finalAttrs.version}";
+    hash = "sha256-A5sfZMiCypBxAUOsoB8yuinZf7b9D7+HH9rpVs3esgA=";
+  };
+
+  # zandronum tries to download sqlite now when running cmake, don't let it
+  patches = [
+    ./zan_configure_impurity.patch
+  ];
+
+  # I have no idea why would SDL and libjpeg be needed for the server part!
+  # But they are.
+  buildInputs = [
+    openssl
+    bzip2
+    zlib
+    SDL_compat
+    libjpeg
+    sqlite
+    game-music-emu
+  ]
+  ++ lib.optionals (!serverOnly) [
+    libGL
+    glew
+    fmod
+    fluidsynth
+    libopus
+    gtk2
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+    python3
+  ];
+
+  preConfigure = ''
+    ln -s ${sqlite}/* sqlite/
+    sed -i -e 's| restrict| _restrict|g' dumb/include/dumb.h \
+                                       dumb/src/it/*.c
+  ''
+  + lib.optionalString (!serverOnly) ''
+    sed -i \
+      -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
+      -e "s@FluidR3_GM.sf2@FluidR3_GM2-2.sf2@g" \
+      src/sound/music_fluidsynth_mididevice.cpp
+  '';
+
+  cmakeFlags = [
+    "-DFORCE_INTERNAL_GME=OFF"
+  ]
+  ++ (if serverOnly then [ "-DSERVERONLY=ON" ] else [ "-DFMOD_LIBRARY=${fmod}/lib/libfmodex.so" ]);
+
+  hardeningDisable = [ "format" ];
+
+  # Won't work well without C or en_US. Setting LANG might not be enough if the user is making use of LC_* so wrap with LC_ALL instead
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/lib/zandronum
+    cp zandronum${suffix} \
+       *.pk3 \
+       ${lib.optionalString (!serverOnly) "liboutput_sdl.so"} \
+       $out/lib/zandronum
+    makeWrapper $out/lib/zandronum/zandronum${suffix} $out/bin/zandronum${suffix}
+    wrapProgram $out/bin/zandronum${suffix} \
+      --set LC_ALL="C"
+  '';
+
+  postFixup = lib.optionalString (!serverOnly) ''
+    patchelf --set-rpath $(patchelf --print-rpath $out/lib/zandronum/zandronum):$out/lib/zandronum:${clientLibPath} \
+      $out/lib/zandronum/zandronum
+  '';
+
+  passthru = {
+    inherit fmod sqlite;
+  };
+
+  meta = {
+    homepage = "https://zandronum.com/";
+    description = "Multiplayer oriented port, based off Skulltag, for Doom and Doom II by id Software";
+    mainProgram = "zandronum-server";
+    maintainers = with lib.maintainers; [ lassulus ];
+    license = lib.licenses.sleepycat;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/za/zandronum/sqlite.nix b/pkgs/by-name/za/zandronum/sqlite.nix
new file mode 100644
index 000000000000..6565ff2f542a
--- /dev/null
+++ b/pkgs/by-name/za/zandronum/sqlite.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation {
+  pname = "sqlite-zandronum";
+  version = "3.0";
+
+  src = fetchurl {
+    url = "https://www.sqlite.org/2021/sqlite-autoconf-3360000.tar.gz";
+    sha256 = "1qxwkfvd185dfcqbakrzikrsw6ffr5jp1gl3dch9dsdyjvmw745x";
+  };
+
+  buildPhase = ''
+    mkdir -p $out
+    cp sqlite3.c $out/
+    cp sqlite3.h $out/
+    cp sqlite3ext.h $out/
+  '';
+
+  meta = {
+    homepage = "http://www.sqlite.org/";
+    description = "Single C code file, named sqlite3.c, that contains all C code for the core SQLite library and the FTS3 and RTREE extensions";
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.lassulus ];
+  };
+}
diff --git a/pkgs/by-name/za/zandronum/zan_configure_impurity.patch b/pkgs/by-name/za/zandronum/zan_configure_impurity.patch
new file mode 100644
index 000000000000..b0cef1c8f91e
--- /dev/null
+++ b/pkgs/by-name/za/zandronum/zan_configure_impurity.patch
@@ -0,0 +1,67 @@
+diff -r 4178904d7698 sqlite/CMakeLists.txt
+--- a/sqlite/CMakeLists.txt	Sat Dec 11 16:35:55 2021 -0500
++++ b/sqlite/CMakeLists.txt	Fri Dec 01 12:57:55 2023 -0300
+@@ -1,65 +1,5 @@
+-# [BB/EP] Download SQLite archive and extract the sources if necessary.
+-set( ZAN_SQLITE_VERSION 3360000 ) # SQL version 3.36.0
+-set( ZAN_SQLITE_YEAR 2021 )
+-set( ZAN_SQLITE_SHA1 "a4bcf9e951bfb9745214241ba08476299fc2dc1e" )
+-set( ZAN_SQLITE_DOWNLOAD_NAME "sqlite-autoconf-${ZAN_SQLITE_VERSION}" )
+-set( ZAN_SQLITE_TEMP_ARCHIVE "${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME}.tar.gz" )
+-set( ZAN_SQLITE_HASHED_ARCHIVE "${CMAKE_CURRENT_SOURCE_DIR}/sqlite-${ZAN_SQLITE_SHA1}.tar.gz" )
+-
+-if( IS_DIRECTORY ${ZAN_SQLITE_HASHED_ARCHIVE} OR IS_SYMLINK ${ZAN_SQLITE_HASHED_ARCHIVE} )
+-	message( FATAL_ERROR "SQLite: ${ZAN_SQLITE_HASHED_ARCHIVE} must be a valid file.\n"
+-				"SQLite: Please remove it and try again." )
+-elseif( ( NOT EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/sqlite3.c ) OR ( NOT EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/sqlite3.h ) OR ( NOT EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/sqlite3ext.h ) )
+-
+-	if( NOT EXISTS ${ZAN_SQLITE_HASHED_ARCHIVE} )
+-		if( IS_DIRECTORY ${ZAN_SQLITE_TEMP_ARCHIVE} OR IS_SYMLINK ${ZAN_SQLITE_TEMP_ARCHIVE} )
+-			message( FATAL_ERROR "SQLite: ${ZAN_SQLITE_TEMP_ARCHIVE} must be a valid file.\n"
+-					"SQLite: Please remove it and try again." )
+-		endif()
+-
+-		message( STATUS "SQLite: downloading the archive..." )
+-
+-		file( DOWNLOAD https://www.sqlite.org/${ZAN_SQLITE_YEAR}/${ZAN_SQLITE_DOWNLOAD_NAME}.tar.gz ${ZAN_SQLITE_TEMP_ARCHIVE}
+-				SHOW_PROGRESS
+-				STATUS ZAN_SQLITE_DOWNLOAD_STATUS )
+-
+-		# Report any problem if present and abort immediately.
+-		list( GET ZAN_SQLITE_DOWNLOAD_STATUS 0 ZAN_SQLITE_DOWNLOAD_ERROR_CODE )
+-		if( ZAN_SQLITE_DOWNLOAD_ERROR_CODE )
+-			list( GET ZAN_SQLITE_DOWNLOAD_STATUS 1 ZAN_SQLITE_DOWNLOAD_ERROR_MESSAGE )
+-			message( FATAL_ERROR "SQLite: download failed. Reason: ${ZAN_SQLITE_DOWNLOAD_ERROR_MESSAGE}" )
+-		endif()
+-
+-		# Check the hash. Abort immediately if it's not valid (something is wrong with the download)
+-		file( SHA1 ${ZAN_SQLITE_TEMP_ARCHIVE} ZAN_SQLITE_CURRENT_SHA1 )
+-		if( NOT ZAN_SQLITE_CURRENT_SHA1 STREQUAL ZAN_SQLITE_SHA1 )
+-			message( FATAL_ERROR "SQLite: download failed. The downloaded file has a different hash:\n"
+-						"SQLite:    valid:      ${ZAN_SQLITE_SHA1}\n"
+-						"SQLite:    downloaded: ${ZAN_SQLITE_CURRENT_SHA1}" )
+-		endif()
+-
+-		# Rename the archive.
+-		execute_process( COMMAND ${CMAKE_COMMAND} -E rename ${ZAN_SQLITE_TEMP_ARCHIVE} ${ZAN_SQLITE_HASHED_ARCHIVE} )
+-	endif()
+-
+-	message( STATUS "SQLite: saving the source files into the 'sqlite' directory." )
+-
+-	# Extract the archive.
+-	execute_process( COMMAND ${CMAKE_COMMAND} -E tar xzf ${ZAN_SQLITE_HASHED_ARCHIVE} WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR} )
+-
+-	# Copy the required files.
+-	execute_process( COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME}/sqlite3.c ${CMAKE_CURRENT_SOURCE_DIR} )
+-	execute_process( COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME}/sqlite3.h ${CMAKE_CURRENT_SOURCE_DIR} )
+-	execute_process( COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME}/sqlite3ext.h ${CMAKE_CURRENT_SOURCE_DIR} )
+-
+-	# Remove the extracted folder.
+-	execute_process( COMMAND ${CMAKE_COMMAND} -E remove_directory ${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME} )
+-
+-	message( STATUS "SQLite: done." )
+-endif()
+-
+ # [BB] Silence all GCC warnings
+ IF ( CMAKE_COMPILER_IS_GNUCXX )
+ 	ADD_DEFINITIONS ( -w )
diff --git a/pkgs/games/doom-ports/enyo-launcher/default.nix b/pkgs/games/doom-ports/enyo-launcher/default.nix
deleted file mode 100644
index 7db29bca5f6a..000000000000
--- a/pkgs/games/doom-ports/enyo-launcher/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  cmake,
-  qt6,
-}:
-stdenv.mkDerivation rec {
-  pname = "enyo-launcher";
-  version = "2.0.7";
-
-  src = fetchFromGitLab {
-    owner = "sdcofer70";
-    repo = "enyo-launcher";
-    rev = version;
-    hash = "sha256-Ig1b+JylRlxhl5k5ys9SOGMYw3eUxXyoVXt3YNeWNqI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qt6.wrapQtAppsHook
-  ];
-  buildInputs = [ qt6.qtbase ];
-
-  meta = {
-    homepage = "https://gitlab.com/sdcofer70/enyo-launcher";
-    description = "Frontend for Doom engines";
-    mainProgram = "enyo-launcher";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.usrfriendly ];
-  };
-}
diff --git a/pkgs/games/doom-ports/zandronum/default.nix b/pkgs/games/doom-ports/zandronum/default.nix
deleted file mode 100644
index eaeddab5c79a..000000000000
--- a/pkgs/games/doom-ports/zandronum/default.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  cmake,
-  pkg-config,
-  makeWrapper,
-  callPackage,
-  soundfont-fluid,
-  SDL_compat,
-  libGL,
-  libopus,
-  glew,
-  bzip2,
-  zlib,
-  libjpeg,
-  fluidsynth,
-  fmodex,
-  openssl,
-  gtk2,
-  python3,
-  game-music-emu,
-  serverOnly ? false,
-}:
-
-let
-  suffix = lib.optionalString serverOnly "-server";
-  fmod = fmodex; # fmodex is on nixpkgs now
-  sqlite = callPackage ./sqlite.nix { };
-  clientLibPath = lib.makeLibraryPath [ fluidsynth ];
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zandronum${suffix}";
-  version = "3.2.1";
-
-  src = fetchFromGitLab {
-    domain = "foss.heptapod.net";
-    owner = "zandronum";
-    repo = "zandronum-stable";
-    tag = "ZA_${finalAttrs.version}";
-    hash = "sha256-A5sfZMiCypBxAUOsoB8yuinZf7b9D7+HH9rpVs3esgA=";
-  };
-
-  # zandronum tries to download sqlite now when running cmake, don't let it
-  patches = [
-    ./zan_configure_impurity.patch
-  ];
-
-  # I have no idea why would SDL and libjpeg be needed for the server part!
-  # But they are.
-  buildInputs = [
-    openssl
-    bzip2
-    zlib
-    SDL_compat
-    libjpeg
-    sqlite
-    game-music-emu
-  ]
-  ++ lib.optionals (!serverOnly) [
-    libGL
-    glew
-    fmod
-    fluidsynth
-    libopus
-    gtk2
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-    python3
-  ];
-
-  preConfigure = ''
-    ln -s ${sqlite}/* sqlite/
-    sed -i -e 's| restrict| _restrict|g' dumb/include/dumb.h \
-                                       dumb/src/it/*.c
-  ''
-  + lib.optionalString (!serverOnly) ''
-    sed -i \
-      -e "s@/usr/share/sounds/sf2/@${soundfont-fluid}/share/soundfonts/@g" \
-      -e "s@FluidR3_GM.sf2@FluidR3_GM2-2.sf2@g" \
-      src/sound/music_fluidsynth_mididevice.cpp
-  '';
-
-  cmakeFlags = [
-    "-DFORCE_INTERNAL_GME=OFF"
-  ]
-  ++ (if serverOnly then [ "-DSERVERONLY=ON" ] else [ "-DFMOD_LIBRARY=${fmod}/lib/libfmodex.so" ]);
-
-  hardeningDisable = [ "format" ];
-
-  # Won't work well without C or en_US. Setting LANG might not be enough if the user is making use of LC_* so wrap with LC_ALL instead
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/lib/zandronum
-    cp zandronum${suffix} \
-       *.pk3 \
-       ${lib.optionalString (!serverOnly) "liboutput_sdl.so"} \
-       $out/lib/zandronum
-    makeWrapper $out/lib/zandronum/zandronum${suffix} $out/bin/zandronum${suffix}
-    wrapProgram $out/bin/zandronum${suffix} \
-      --set LC_ALL="C"
-  '';
-
-  postFixup = lib.optionalString (!serverOnly) ''
-    patchelf --set-rpath $(patchelf --print-rpath $out/lib/zandronum/zandronum):$out/lib/zandronum:${clientLibPath} \
-      $out/lib/zandronum/zandronum
-  '';
-
-  passthru = {
-    inherit fmod sqlite;
-  };
-
-  meta = {
-    homepage = "https://zandronum.com/";
-    description = "Multiplayer oriented port, based off Skulltag, for Doom and Doom II by id Software";
-    mainProgram = "zandronum-server";
-    maintainers = with lib.maintainers; [ lassulus ];
-    license = lib.licenses.sleepycat;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/games/doom-ports/zandronum/fmod.nix b/pkgs/games/doom-ports/zandronum/fmod.nix
deleted file mode 100644
index 030f20e084e4..000000000000
--- a/pkgs/games/doom-ports/zandronum/fmod.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  alsa-lib,
-  libpulseaudio,
-  undmg,
-}:
-
-let
-  bits = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") "64";
-  libPath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    alsa-lib
-    libpulseaudio
-  ];
-
-in
-stdenv.mkDerivation rec {
-  pname = "fmod";
-  version = "4.44.64";
-  shortVersion = builtins.replaceStrings [ "." ] [ "" ] version;
-
-  src = fetchurl (
-    if stdenv.hostPlatform.isLinux then
-      {
-        url = "https://zdoom.org/files/fmod/fmodapi${shortVersion}linux.tar.gz";
-        sha256 = "047hk92xapwwqj281f4zwl0ih821rrliya70gfj82sdfjh9lz8i1";
-      }
-    else
-      {
-        url = "https://zdoom.org/files/fmod/fmodapi${shortVersion}mac-installer.dmg";
-        sha256 = "1m1y4cpcwpkl8x31d3s68xzp107f343ma09w2437i2adn5y7m8ii";
-      }
-  );
-
-  nativeBuildInputs = [ undmg ];
-
-  dontStrip = true;
-  dontPatchELF = true;
-  dontBuild = true;
-
-  installPhase =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm755 api/lib/libfmodex${bits}-${version}.so $out/lib/libfmodex-${version}.so
-      ln -s libfmodex-${version}.so $out/lib/libfmodex.so
-      patchelf --set-rpath ${libPath} $out/lib/libfmodex.so
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install -D api/lib/libfmodex.dylib $out/lib/libfmodex.dylib
-      install -D api/lib/libfmodexL.dylib $out/lib/libfmodexL.dylib
-    ''
-    + ''
-      cp -r api/inc $out/include
-    '';
-
-  meta = with lib; {
-    description = "Programming library and toolkit for the creation and playback of interactive audio";
-    homepage = "http://www.fmod.org/";
-    license = licenses.unfreeRedistributable;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-      "x86_64-darwin"
-    ];
-    maintainers = [ maintainers.lassulus ];
-  };
-}
diff --git a/pkgs/games/doom-ports/zandronum/sqlite.nix b/pkgs/games/doom-ports/zandronum/sqlite.nix
deleted file mode 100644
index 6565ff2f542a..000000000000
--- a/pkgs/games/doom-ports/zandronum/sqlite.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation {
-  pname = "sqlite-zandronum";
-  version = "3.0";
-
-  src = fetchurl {
-    url = "https://www.sqlite.org/2021/sqlite-autoconf-3360000.tar.gz";
-    sha256 = "1qxwkfvd185dfcqbakrzikrsw6ffr5jp1gl3dch9dsdyjvmw745x";
-  };
-
-  buildPhase = ''
-    mkdir -p $out
-    cp sqlite3.c $out/
-    cp sqlite3.h $out/
-    cp sqlite3ext.h $out/
-  '';
-
-  meta = {
-    homepage = "http://www.sqlite.org/";
-    description = "Single C code file, named sqlite3.c, that contains all C code for the core SQLite library and the FTS3 and RTREE extensions";
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.lassulus ];
-  };
-}
diff --git a/pkgs/games/doom-ports/zandronum/zan_configure_impurity.patch b/pkgs/games/doom-ports/zandronum/zan_configure_impurity.patch
deleted file mode 100644
index b0cef1c8f91e..000000000000
--- a/pkgs/games/doom-ports/zandronum/zan_configure_impurity.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-diff -r 4178904d7698 sqlite/CMakeLists.txt
---- a/sqlite/CMakeLists.txt	Sat Dec 11 16:35:55 2021 -0500
-+++ b/sqlite/CMakeLists.txt	Fri Dec 01 12:57:55 2023 -0300
-@@ -1,65 +1,5 @@
--# [BB/EP] Download SQLite archive and extract the sources if necessary.
--set( ZAN_SQLITE_VERSION 3360000 ) # SQL version 3.36.0
--set( ZAN_SQLITE_YEAR 2021 )
--set( ZAN_SQLITE_SHA1 "a4bcf9e951bfb9745214241ba08476299fc2dc1e" )
--set( ZAN_SQLITE_DOWNLOAD_NAME "sqlite-autoconf-${ZAN_SQLITE_VERSION}" )
--set( ZAN_SQLITE_TEMP_ARCHIVE "${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME}.tar.gz" )
--set( ZAN_SQLITE_HASHED_ARCHIVE "${CMAKE_CURRENT_SOURCE_DIR}/sqlite-${ZAN_SQLITE_SHA1}.tar.gz" )
--
--if( IS_DIRECTORY ${ZAN_SQLITE_HASHED_ARCHIVE} OR IS_SYMLINK ${ZAN_SQLITE_HASHED_ARCHIVE} )
--	message( FATAL_ERROR "SQLite: ${ZAN_SQLITE_HASHED_ARCHIVE} must be a valid file.\n"
--				"SQLite: Please remove it and try again." )
--elseif( ( NOT EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/sqlite3.c ) OR ( NOT EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/sqlite3.h ) OR ( NOT EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/sqlite3ext.h ) )
--
--	if( NOT EXISTS ${ZAN_SQLITE_HASHED_ARCHIVE} )
--		if( IS_DIRECTORY ${ZAN_SQLITE_TEMP_ARCHIVE} OR IS_SYMLINK ${ZAN_SQLITE_TEMP_ARCHIVE} )
--			message( FATAL_ERROR "SQLite: ${ZAN_SQLITE_TEMP_ARCHIVE} must be a valid file.\n"
--					"SQLite: Please remove it and try again." )
--		endif()
--
--		message( STATUS "SQLite: downloading the archive..." )
--
--		file( DOWNLOAD https://www.sqlite.org/${ZAN_SQLITE_YEAR}/${ZAN_SQLITE_DOWNLOAD_NAME}.tar.gz ${ZAN_SQLITE_TEMP_ARCHIVE}
--				SHOW_PROGRESS
--				STATUS ZAN_SQLITE_DOWNLOAD_STATUS )
--
--		# Report any problem if present and abort immediately.
--		list( GET ZAN_SQLITE_DOWNLOAD_STATUS 0 ZAN_SQLITE_DOWNLOAD_ERROR_CODE )
--		if( ZAN_SQLITE_DOWNLOAD_ERROR_CODE )
--			list( GET ZAN_SQLITE_DOWNLOAD_STATUS 1 ZAN_SQLITE_DOWNLOAD_ERROR_MESSAGE )
--			message( FATAL_ERROR "SQLite: download failed. Reason: ${ZAN_SQLITE_DOWNLOAD_ERROR_MESSAGE}" )
--		endif()
--
--		# Check the hash. Abort immediately if it's not valid (something is wrong with the download)
--		file( SHA1 ${ZAN_SQLITE_TEMP_ARCHIVE} ZAN_SQLITE_CURRENT_SHA1 )
--		if( NOT ZAN_SQLITE_CURRENT_SHA1 STREQUAL ZAN_SQLITE_SHA1 )
--			message( FATAL_ERROR "SQLite: download failed. The downloaded file has a different hash:\n"
--						"SQLite:    valid:      ${ZAN_SQLITE_SHA1}\n"
--						"SQLite:    downloaded: ${ZAN_SQLITE_CURRENT_SHA1}" )
--		endif()
--
--		# Rename the archive.
--		execute_process( COMMAND ${CMAKE_COMMAND} -E rename ${ZAN_SQLITE_TEMP_ARCHIVE} ${ZAN_SQLITE_HASHED_ARCHIVE} )
--	endif()
--
--	message( STATUS "SQLite: saving the source files into the 'sqlite' directory." )
--
--	# Extract the archive.
--	execute_process( COMMAND ${CMAKE_COMMAND} -E tar xzf ${ZAN_SQLITE_HASHED_ARCHIVE} WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR} )
--
--	# Copy the required files.
--	execute_process( COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME}/sqlite3.c ${CMAKE_CURRENT_SOURCE_DIR} )
--	execute_process( COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME}/sqlite3.h ${CMAKE_CURRENT_SOURCE_DIR} )
--	execute_process( COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME}/sqlite3ext.h ${CMAKE_CURRENT_SOURCE_DIR} )
--
--	# Remove the extracted folder.
--	execute_process( COMMAND ${CMAKE_COMMAND} -E remove_directory ${CMAKE_CURRENT_SOURCE_DIR}/${ZAN_SQLITE_DOWNLOAD_NAME} )
--
--	message( STATUS "SQLite: done." )
--endif()
--
- # [BB] Silence all GCC warnings
- IF ( CMAKE_COMPILER_IS_GNUCXX )
- 	ADD_DEFINITIONS ( -w )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2faee7e207fb..45ea67a634f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12999,18 +12999,6 @@ with pkgs;
 
   vanillara = callPackage ../by-name/va/vanillatd/package.nix { appName = "vanillara"; };
 
-  ### GAMES/DOOM-PORTS
-
-  enyo-launcher = libsForQt5.callPackage ../games/doom-ports/enyo-launcher { };
-
-  zandronum = callPackage ../games/doom-ports/zandronum { };
-
-  zandronum-server = zandronum.override {
-    serverOnly = true;
-  };
-
-  fmodex = callPackage ../games/doom-ports/zandronum/fmod.nix { };
-
   anki-utils = callPackage ../by-name/an/anki/addons/anki-utils.nix { };
   ankiAddons = recurseIntoAttrs (callPackage ../by-name/an/anki/addons { });
 
