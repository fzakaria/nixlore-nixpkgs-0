From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crawl, crawl-tiles: move to by-name, modernize
Date: Mon, 13 Oct 2025 06:01:22 +0000
Message-ID: <451569.patch.d2d299685722@nixpkgs.nixlore.dev>
In-Reply-To: <451569@nixpkgs.nixlore.dev>
References: <451569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451569/commits/d2d29968572222e5fe6f6c56a5399d90175b02b0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crawl-tiles/package.nix |   7 ++
 pkgs/by-name/cr/crawl/package.nix       | 137 ++++++++++++++++++++++++
 pkgs/games/crawl/default.nix            | 137 ------------------------
 pkgs/top-level/aliases.nix              |   1 +
 pkgs/top-level/all-packages.nix         |   6 --
 5 files changed, 145 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/by-name/cr/crawl-tiles/package.nix
 create mode 100644 pkgs/by-name/cr/crawl/package.nix
 delete mode 100644 pkgs/games/crawl/default.nix

diff --git a/pkgs/by-name/cr/crawl-tiles/package.nix b/pkgs/by-name/cr/crawl-tiles/package.nix
new file mode 100644
index 000000000000..c824a8e2bf8d
--- /dev/null
+++ b/pkgs/by-name/cr/crawl-tiles/package.nix
@@ -0,0 +1,7 @@
+{
+  crawl,
+}:
+
+crawl.override {
+  tileMode = true;
+}
diff --git a/pkgs/by-name/cr/crawl/package.nix b/pkgs/by-name/cr/crawl/package.nix
new file mode 100644
index 000000000000..d5a553abe332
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
+      --replace-fail '/usr/share/fonts /usr/local/share/fonts /usr/*/lib/X11/fonts' '${fontsPath}/share/fonts'
+    substituteInPlace crawl-ref/source/windowmanager-sdl.cc \
+      --replace-fail 'SDL_image.h' 'SDL2/SDL_image.h'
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
+  enableParallelBuilding = false;
+
+  meta = {
+    description = "Open-source, single-player, role-playing roguelike game";
+    homepage = "http://crawl.develz.org/";
+    longDescription = ''
+      Dungeon Crawl: Stone Soup, an open-source, single-player, role-playing
+      roguelike game of exploration and treasure-hunting in dungeons filled
+      with dangerous and unfriendly monsters in a quest to rescue the
+      mystifyingly fabulous Orb of Zot.
+    '';
+    platforms = lib.platforms.unix;
+    license = with lib.licenses; [
+      gpl2Plus
+      bsd2
+      bsd3
+      mit
+      zlib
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fea2ea4000c8..4dbacb18725e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -700,6 +700,7 @@ mapAliases {
   containerpilot = throw "'containerpilot' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-09
   crack_attack = throw "'crack_attack' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   crackmapexec = throw "'crackmapexec' has been removed as it was unmaintained. Use 'netexec' instead"; # 2024-08-11
+  crawlTiles = lib.warnOnInstantiate "'crawlTiles' has been renamed to 'crawl-tiles'" crawl-tiles; # Added 2025-10-13
   create-react-app = throw "'create-react-app' has been removed as it was deprecated. Upstream suggests using a framework for React."; # Added 2025-05-17
   critcl = tclPackages.critcl; # Added 2024-10-02
   crunchy-cli = throw "'crunchy-cli' was sunset, see <https://github.com/crunchy-labs/crunchy-cli/issues/362>"; # Added 2025-03-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e4951cd2d36..e90e395376d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13325,12 +13325,6 @@ with pkgs;
     inherit libGL libGLU libglut;
   };
 
-  crawlTiles = callPackage ../games/crawl {
-    tileMode = true;
-  };
-
-  crawl = callPackage ../games/crawl { };
-
   curseofwar = callPackage ../games/curseofwar { SDL = null; };
   curseofwar-sdl = callPackage ../games/curseofwar { ncurses = null; };
 
