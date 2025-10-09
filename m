From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeciv: move to by-name, modernize
Date: Thu, 09 Oct 2025 19:03:56 +0000
Message-ID: <450397.patch.7d123712d5a3@nixpkgs.nixlore.dev>
In-Reply-To: <450397@nixpkgs.nixlore.dev>
References: <450397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450397/commits/7d123712d5a3f9bd1813d41faacb22dd029800e2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeciv/package.nix | 137 ++++++++++++++++++++++++++++
 pkgs/games/freeciv/default.nix      | 137 ----------------------------
 pkgs/top-level/all-packages.nix     |   2 +-
 3 files changed, 138 insertions(+), 138 deletions(-)
 create mode 100644 pkgs/by-name/fr/freeciv/package.nix
 delete mode 100644 pkgs/games/freeciv/default.nix

diff --git a/pkgs/by-name/fr/freeciv/package.nix b/pkgs/by-name/fr/freeciv/package.nix
new file mode 100644
index 000000000000..8e25266351cb
--- /dev/null
+++ b/pkgs/by-name/fr/freeciv/package.nix
@@ -0,0 +1,137 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  lua5_3,
+  pkg-config,
+  python3,
+  zlib,
+  bzip2,
+  curl,
+  xz,
+  gettext,
+  libiconv,
+  icu,
+  SDL2,
+  SDL2_mixer,
+  SDL2_image,
+  SDL2_ttf,
+  SDL2_gfx,
+  freetype,
+  fluidsynth,
+  sdl2Client ? false,
+  gtkClient ? true,
+  gtk3,
+  wrapGAppsHook3,
+  qtClient ? false,
+  qt5,
+  server ? true,
+  readline,
+  enableSqlite ? true,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freeciv";
+  version = "3.2.0";
+
+  src = fetchFromGitHub {
+    owner = "freeciv";
+    repo = "freeciv";
+    tag = "R${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-IlJ51ryoQ7qzIY9n8dmPQdwH8aPjXvRXXO2COOxWRcc=";
+  };
+
+  postPatch = ''
+    for f in {common,utility}/*.py; do
+      substituteInPlace $f \
+        --replace-fail '/usr/bin/env python3' ${python3.interpreter}
+    done
+    for f in bootstrap/*.sh; do
+      patchShebangs $f
+    done
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ]
+  ++ lib.optionals qtClient [ qt5.wrapQtAppsHook ]
+  ++ lib.optionals gtkClient [ wrapGAppsHook3 ];
+
+  buildInputs = [
+    lua5_3
+    zlib
+    bzip2
+    curl
+    xz
+    gettext
+    libiconv
+    icu
+  ]
+  ++ lib.optionals sdl2Client [
+    SDL2
+    SDL2_mixer
+    SDL2_image
+    SDL2_ttf
+    SDL2_gfx
+    freetype
+    fluidsynth
+  ]
+  ++ lib.optionals gtkClient [ gtk3 ]
+  ++ lib.optionals qtClient [ qt5.qtbase ]
+  ++ lib.optional server readline
+  ++ lib.optional enableSqlite sqlite;
+
+  dontWrapQtApps = true;
+  dontWrapGApps = true;
+
+  # configure is not smart enough to look for SDL2 headers under
+  # .../SDL2, but thankfully $SDL2_PATH is almost exactly what we want
+  preConfigure = ''
+    export CPPFLAGS="$(echo $SDL2_PATH | sed 's#/nix/store/#-I/nix/store/#g')"
+  '';
+  configureFlags = [
+    "--enable-shared"
+  ]
+  ++ lib.optionals sdl2Client [
+    "--enable-client=sdl2"
+    "--enable-sdl-mixer=sdl2"
+  ]
+  ++ lib.optionals qtClient [
+    "--enable-client=qt"
+    "--with-qtver=qt5"
+    "--with-qt5-includes=${qt5.qtbase.dev}/include"
+  ]
+  ++ lib.optionals gtkClient [ "--enable-client=gtk3.22" ]
+  ++ lib.optional enableSqlite "--enable-fcdb=sqlite3"
+  ++ lib.optional (!gtkClient) "--enable-fcmp=cli"
+  ++ lib.optional (!server) "--disable-server";
+
+  postFixup =
+    lib.optionalString qtClient ''
+      wrapQtApp $out/bin/freeciv-qt
+    ''
+    + lib.optionalString gtkClient ''
+      wrapGApp $out/bin/freeciv-gtk3.22
+    '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Multiplayer (or single player), turn-based strategy game";
+    longDescription = ''
+      Freeciv is a Free and Open Source empire-building strategy game
+      inspired by the history of human civilization. The game commences in
+      prehistory and your mission is to lead your tribe from the stone age
+      to the space age...
+    '';
+    homepage = "https://freeciv.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ pierron ];
+    platforms = lib.platforms.unix;
+    hydraPlatforms = lib.platforms.linux; # sdl-config times out on darwin
+    broken = qtClient && stdenv.hostPlatform.isDarwin; # Missing Qt5 development files
+  };
+})
diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
deleted file mode 100644
index 59eba192d76b..000000000000
--- a/pkgs/games/freeciv/default.nix
+++ /dev/null
@@ -1,137 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  lua5_3,
-  pkg-config,
-  python3,
-  zlib,
-  bzip2,
-  curl,
-  xz,
-  gettext,
-  libiconv,
-  icu,
-  SDL2,
-  SDL2_mixer,
-  SDL2_image,
-  SDL2_ttf,
-  SDL2_gfx,
-  freetype,
-  fluidsynth,
-  sdl2Client ? false,
-  gtkClient ? true,
-  gtk3,
-  wrapGAppsHook3,
-  qtClient ? false,
-  qt5,
-  server ? true,
-  readline,
-  enableSqlite ? true,
-  sqlite,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "freeciv";
-  version = "3.2.0";
-
-  src = fetchFromGitHub {
-    owner = "freeciv";
-    repo = "freeciv";
-    rev = "R${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-IlJ51ryoQ7qzIY9n8dmPQdwH8aPjXvRXXO2COOxWRcc=";
-  };
-
-  postPatch = ''
-    for f in {common,utility}/*.py; do
-      substituteInPlace $f \
-        --replace '/usr/bin/env python3' ${python3.interpreter}
-    done
-    for f in bootstrap/*.sh; do
-      patchShebangs $f
-    done
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ]
-  ++ lib.optionals qtClient [ qt5.wrapQtAppsHook ]
-  ++ lib.optionals gtkClient [ wrapGAppsHook3 ];
-
-  buildInputs = [
-    lua5_3
-    zlib
-    bzip2
-    curl
-    xz
-    gettext
-    libiconv
-    icu
-  ]
-  ++ lib.optionals sdl2Client [
-    SDL2
-    SDL2_mixer
-    SDL2_image
-    SDL2_ttf
-    SDL2_gfx
-    freetype
-    fluidsynth
-  ]
-  ++ lib.optionals gtkClient [ gtk3 ]
-  ++ lib.optionals qtClient [ qt5.qtbase ]
-  ++ lib.optional server readline
-  ++ lib.optional enableSqlite sqlite;
-
-  dontWrapQtApps = true;
-  dontWrapGApps = true;
-
-  # configure is not smart enough to look for SDL2 headers under
-  # .../SDL2, but thankfully $SDL2_PATH is almost exactly what we want
-  preConfigure = ''
-    export CPPFLAGS="$(echo $SDL2_PATH | sed 's#/nix/store/#-I/nix/store/#g')"
-  '';
-  configureFlags = [
-    "--enable-shared"
-  ]
-  ++ lib.optionals sdl2Client [
-    "--enable-client=sdl2"
-    "--enable-sdl-mixer=sdl2"
-  ]
-  ++ lib.optionals qtClient [
-    "--enable-client=qt"
-    "--with-qtver=qt5"
-    "--with-qt5-includes=${qt5.qtbase.dev}/include"
-  ]
-  ++ lib.optionals gtkClient [ "--enable-client=gtk3.22" ]
-  ++ lib.optional enableSqlite "--enable-fcdb=sqlite3"
-  ++ lib.optional (!gtkClient) "--enable-fcmp=cli"
-  ++ lib.optional (!server) "--disable-server";
-
-  postFixup =
-    lib.optionalString qtClient ''
-      wrapQtApp $out/bin/freeciv-qt
-    ''
-    + lib.optionalString gtkClient ''
-      wrapGApp $out/bin/freeciv-gtk3.22
-    '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Multiplayer (or single player), turn-based strategy game";
-    longDescription = ''
-      Freeciv is a Free and Open Source empire-building strategy game
-      inspired by the history of human civilization. The game commences in
-      prehistory and your mission is to lead your tribe from the stone age
-      to the space age...
-    '';
-    homepage = "http://www.freeciv.org"; # http only
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ pierron ];
-    platforms = lib.platforms.unix;
-    hydraPlatforms = lib.platforms.linux; # sdl-config times out on darwin
-    broken = qtClient && stdenv.hostPlatform.isDarwin; # Missing Qt5 development files
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a1c7a5c4ce0..7622d2541117 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13431,7 +13431,7 @@ with pkgs;
 
   flightgear = libsForQt5.callPackage ../games/flightgear { };
 
-  freeciv = callPackage ../games/freeciv {
+  freeciv = callPackage ../by-name/fr/freeciv/package.nix {
     sdl2Client = false;
     gtkClient = true;
     qtClient = false;
