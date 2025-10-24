From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] crawl: move to by-name/
Date: Fri, 24 Oct 2025 23:58:18 +0000
Message-ID: <455402.patch.7c0514d13583@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/7c0514d13583bbdb7cfa80c8d672cc7d640a5c5c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crawl/package.nix | 137 ++++++++++++++++++++++++++++++
 pkgs/games/crawl/default.nix      | 137 ------------------------------
 pkgs/top-level/all-packages.nix   |   4 +-
 3 files changed, 138 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/cr/crawl/package.nix
 delete mode 100644 pkgs/games/crawl/default.nix

diff --git a/pkgs/by-name/cr/crawl/package.nix b/pkgs/by-name/cr/crawl/package.nix
new file mode 100644
index 000000000000..09f7600b0244
--- /dev/null
+++ b/pkgs/by-name/cr/crawl/package.nix
@@ -0,0 +1,137 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  which,
+  sqlite,
+  lua5_1,
+  perl,
+  python3,
+  zlib,
+  pkg-config,
+  ncurses,
+  dejavu_fonts,
+  libpng,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  libGLU,
+  libGL,
+  freetype,
+  pngcrush,
+  advancecomp,
+  tileMode ? false,
+  enableSound ? tileMode,
+  buildPackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "crawl${lib.optionalString tileMode "-tiles"}";
+  version = "0.33.1";
+
+  src = fetchFromGitHub {
+    owner = "crawl";
+    repo = "crawl";
+    rev = version;
+    hash = "sha256-GXrYLGoQ1UwDHs+kLLcaBNpJ2BVMv4NhmpyfNFxPmg8=";
+  };
+
+  # Patch hard-coded paths and remove force library builds
+  postPatch = ''
+    substituteInPlace crawl-ref/source/util/find_font \
+      --replace '/usr/share/fonts /usr/local/share/fonts /usr/*/lib/X11/fonts' '${fontsPath}/share/fonts'
+    substituteInPlace crawl-ref/source/windowmanager-sdl.cc \
+      --replace 'SDL_image.h' 'SDL2/SDL_image.h'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    which
+    perl
+    pngcrush
+    advancecomp
+  ];
+
+  # Still unstable with luajit
+  buildInputs = [
+    lua5_1
+    zlib
+    sqlite
+    ncurses
+  ]
+  ++ (with python3.pkgs; [ pyyaml ])
+  ++ lib.optionals tileMode [
+    libpng
+    SDL2
+    SDL2_image
+    freetype
+    libGLU
+    libGL
+  ]
+  ++ lib.optional enableSound SDL2_mixer;
+
+  preBuild = ''
+    cd crawl-ref/source
+    echo "${version}" > util/release_ver
+    patchShebangs 'util'
+    patchShebangs util/gen-mi-enum
+    rm -rf contrib
+    mkdir -p $out/xdg-data
+  ''
+  + lib.optionalString tileMode "mv xdg-data/*_tiles.* $out/xdg-data"
+  + lib.optionalString (!tileMode) "mv xdg-data/*_console.* $out/xdg-data";
+
+  fontsPath = lib.optionalString tileMode dejavu_fonts;
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+    "FORCE_CC=${stdenv.cc.targetPrefix}cc"
+    "FORCE_CXX=${stdenv.cc.targetPrefix}c++"
+    "HOSTCXX=${buildPackages.stdenv.cc.targetPrefix}c++"
+    "FORCE_PKGCONFIG=y"
+    "SAVEDIR=~/.crawl"
+    "sqlite=${sqlite.dev}"
+    "DATADIR=${placeholder "out"}"
+  ]
+  ++ lib.optional tileMode "TILES=y"
+  ++ lib.optional enableSound "SOUND=y";
+
+  postInstall =
+    lib.optionalString tileMode ''
+      mv $out/bin/crawl $out/bin/crawl-tiles
+      echo "Exec=crawl-tiles" >> $out/xdg-data/org.develz.Crawl_tiles.desktop
+      echo "Icon=crawl" >> $out/xdg-data/org.develz.Crawl_tiles.desktop
+      install -Dm444 $out/xdg-data/org.develz.Crawl_tiles.desktop -t $out/share/applications
+      install -Dm444 $out/xdg-data/org.develz.Crawl_tiles.appdata.xml -t $out/share/metainfo
+    ''
+    + lib.optionalString (!tileMode) ''
+      echo "Exec=crawl" >> $out/xdg-data/org.develz.Crawl_console.desktop
+      echo "Icon=crawl" >> $out/xdg-data/org.develz.Crawl_console.desktop
+      install -Dm444 $out/xdg-data/org.develz.Crawl_console.desktop -t $out/share/applications
+      install -Dm444 $out/xdg-data/org.develz.Crawl_console.appdata.xml -t $out/share/metainfo
+    ''
+    + "install -Dm444 dat/tiles/stone_soup_icon-512x512.png $out/share/icons/hicolor/512x512/apps/crawl.png";
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Open-source, single-player, role-playing roguelike game";
+    homepage = "http://crawl.develz.org/";
+    longDescription = ''
+      Dungeon Crawl: Stone Soup, an open-source, single-player, role-playing
+      roguelike game of exploration and treasure-hunting in dungeons filled
+      with dangerous and unfriendly monsters in a quest to rescue the
+      mystifyingly fabulous Orb of Zot.
+    '';
+    platforms = platforms.linux ++ platforms.darwin;
+    license = with licenses; [
+      gpl2Plus
+      bsd2
+      bsd3
+      mit
+      licenses.zlib
+      cc0
+    ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
deleted file mode 100644
index 09f7600b0244..000000000000
--- a/pkgs/games/crawl/default.nix
+++ /dev/null
@@ -1,137 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  which,
-  sqlite,
-  lua5_1,
-  perl,
-  python3,
-  zlib,
-  pkg-config,
-  ncurses,
-  dejavu_fonts,
-  libpng,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  libGLU,
-  libGL,
-  freetype,
-  pngcrush,
-  advancecomp,
-  tileMode ? false,
-  enableSound ? tileMode,
-  buildPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "crawl${lib.optionalString tileMode "-tiles"}";
-  version = "0.33.1";
-
-  src = fetchFromGitHub {
-    owner = "crawl";
-    repo = "crawl";
-    rev = version;
-    hash = "sha256-GXrYLGoQ1UwDHs+kLLcaBNpJ2BVMv4NhmpyfNFxPmg8=";
-  };
-
-  # Patch hard-coded paths and remove force library builds
-  postPatch = ''
-    substituteInPlace crawl-ref/source/util/find_font \
-      --replace '/usr/share/fonts /usr/local/share/fonts /usr/*/lib/X11/fonts' '${fontsPath}/share/fonts'
-    substituteInPlace crawl-ref/source/windowmanager-sdl.cc \
-      --replace 'SDL_image.h' 'SDL2/SDL_image.h'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    which
-    perl
-    pngcrush
-    advancecomp
-  ];
-
-  # Still unstable with luajit
-  buildInputs = [
-    lua5_1
-    zlib
-    sqlite
-    ncurses
-  ]
-  ++ (with python3.pkgs; [ pyyaml ])
-  ++ lib.optionals tileMode [
-    libpng
-    SDL2
-    SDL2_image
-    freetype
-    libGLU
-    libGL
-  ]
-  ++ lib.optional enableSound SDL2_mixer;
-
-  preBuild = ''
-    cd crawl-ref/source
-    echo "${version}" > util/release_ver
-    patchShebangs 'util'
-    patchShebangs util/gen-mi-enum
-    rm -rf contrib
-    mkdir -p $out/xdg-data
-  ''
-  + lib.optionalString tileMode "mv xdg-data/*_tiles.* $out/xdg-data"
-  + lib.optionalString (!tileMode) "mv xdg-data/*_console.* $out/xdg-data";
-
-  fontsPath = lib.optionalString tileMode dejavu_fonts;
-
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-    "FORCE_CC=${stdenv.cc.targetPrefix}cc"
-    "FORCE_CXX=${stdenv.cc.targetPrefix}c++"
-    "HOSTCXX=${buildPackages.stdenv.cc.targetPrefix}c++"
-    "FORCE_PKGCONFIG=y"
-    "SAVEDIR=~/.crawl"
-    "sqlite=${sqlite.dev}"
-    "DATADIR=${placeholder "out"}"
-  ]
-  ++ lib.optional tileMode "TILES=y"
-  ++ lib.optional enableSound "SOUND=y";
-
-  postInstall =
-    lib.optionalString tileMode ''
-      mv $out/bin/crawl $out/bin/crawl-tiles
-      echo "Exec=crawl-tiles" >> $out/xdg-data/org.develz.Crawl_tiles.desktop
-      echo "Icon=crawl" >> $out/xdg-data/org.develz.Crawl_tiles.desktop
-      install -Dm444 $out/xdg-data/org.develz.Crawl_tiles.desktop -t $out/share/applications
-      install -Dm444 $out/xdg-data/org.develz.Crawl_tiles.appdata.xml -t $out/share/metainfo
-    ''
-    + lib.optionalString (!tileMode) ''
-      echo "Exec=crawl" >> $out/xdg-data/org.develz.Crawl_console.desktop
-      echo "Icon=crawl" >> $out/xdg-data/org.develz.Crawl_console.desktop
-      install -Dm444 $out/xdg-data/org.develz.Crawl_console.desktop -t $out/share/applications
-      install -Dm444 $out/xdg-data/org.develz.Crawl_console.appdata.xml -t $out/share/metainfo
-    ''
-    + "install -Dm444 dat/tiles/stone_soup_icon-512x512.png $out/share/icons/hicolor/512x512/apps/crawl.png";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Open-source, single-player, role-playing roguelike game";
-    homepage = "http://crawl.develz.org/";
-    longDescription = ''
-      Dungeon Crawl: Stone Soup, an open-source, single-player, role-playing
-      roguelike game of exploration and treasure-hunting in dungeons filled
-      with dangerous and unfriendly monsters in a quest to rescue the
-      mystifyingly fabulous Orb of Zot.
-    '';
-    platforms = platforms.linux ++ platforms.darwin;
-    license = with licenses; [
-      gpl2Plus
-      bsd2
-      bsd3
-      mit
-      licenses.zlib
-      cc0
-    ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f7f0da94d49..89d54e0b19b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13104,12 +13104,10 @@ with pkgs;
     inherit libGL libGLU libglut;
   };
 
-  crawlTiles = callPackage ../games/crawl {
+  crawlTiles = callPackage ../by-name/cr/crawl/package.nix {
     tileMode = true;
   };
 
-  crawl = callPackage ../games/crawl { };
-
   curseofwar = callPackage ../games/curseofwar { SDL = null; };
   curseofwar-sdl = callPackage ../games/curseofwar { ncurses = null; };
 
