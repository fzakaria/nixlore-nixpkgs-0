From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crawl: modernize
Date: Sat, 05 Dec 2026 03:13:38 +0000
Message-ID: <597775.patch.765f88516f8f@nixpkgs.nixlore.dev>
In-Reply-To: <597775@nixpkgs.nixlore.dev>
References: <597775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597775/commits/765f88516f8fae205ac45a11b267a11703b615b3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cr/crawl/package.nix | 144 ++++++++++++++++--------------
 pkgs/top-level/all-packages.nix   |   4 +-
 2 files changed, 78 insertions(+), 70 deletions(-)

diff --git a/pkgs/by-name/cr/crawl/package.nix b/pkgs/by-name/cr/crawl/package.nix
index eec6d2bdbcdd..b69e3a35566f 100644
--- a/pkgs/by-name/cr/crawl/package.nix
+++ b/pkgs/by-name/cr/crawl/package.nix
@@ -1,122 +1,131 @@
 {
-  stdenv,
   lib,
+  stdenv,
+  buildPackages,
   fetchFromGitHub,
-  which,
-  sqlite,
+  advancecomp,
+  dejavu_fonts,
+  freetype,
+  libGL,
+  libGLU,
+  libpng,
   lua5_4,
+  ncurses,
   perl,
-  python3,
-  zlib,
   pkg-config,
-  ncurses,
-  dejavu_fonts,
-  libpng,
+  pngcrush,
+  python3,
   SDL2,
   SDL2_image,
   SDL2_mixer,
-  libGLU,
-  libGL,
-  freetype,
-  pngcrush,
-  advancecomp,
+  sqlite,
+  versionCheckHook,
+  which,
+  writableTmpDirAsHomeHook,
+  zlib,
   tileMode ? false,
   enableSound ? tileMode,
-  buildPackages,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "crawl${lib.optionalString tileMode "-tiles"}";
+let
+  binaryName = if tileMode then "crawl-tiles" else "crawl";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = binaryName;
   version = "0.35.0";
 
   src = fetchFromGitHub {
     owner = "crawl";
     repo = "crawl";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-kk99TplNjeJ6s9E9baA2B3V2nlfJ39ni3GujIZjUTRI=";
   };
 
-  # Patch hard-coded paths and remove force library builds
+  sourceRoot = "${finalAttrs.src.name}/crawl-ref";
+
   postPatch = ''
-    substituteInPlace crawl-ref/source/util/find_font \
-      --replace '/usr/share/fonts /usr/local/share/fonts /usr/*/lib/X11/fonts' '${fontsPath}/share/fonts'
-    substituteInPlace crawl-ref/source/windowmanager-sdl.cc \
-      --replace 'SDL_image.h' 'SDL2/SDL_image.h'
+    echo "${finalAttrs.version}" > source/util/release_ver
+    patchShebangs source/util
+
+    # Use the libraries from nixpkgs
+    rm -rf source/contrib
+  ''
+  + lib.optionalString tileMode ''
+    substituteInPlace source/util/find_font \
+      --replace-fail '/usr/share/fonts /usr/local/share/fonts /usr/*/lib/X11/fonts' '${dejavu_fonts}/share/fonts'
+    substituteInPlace source/windowmanager-sdl.cc \
+      --replace-fail '<SDL_image.h>' '<SDL2/SDL_image.h>'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [
-    pkg-config
-    which
+    advancecomp
     perl
+    pkg-config
     pngcrush
-    advancecomp
+    (python3.withPackages (ps: [ ps.pyyaml ]))
+    which
   ];
 
   # Still unstable with luajit
   buildInputs = [
     lua5_4
-    zlib
-    sqlite
     ncurses
+    sqlite
+    zlib
   ]
-  ++ (with python3.pkgs; [ pyyaml ])
   ++ lib.optionals tileMode [
-    libpng
     SDL2
     SDL2_image
     freetype
-    libGLU
     libGL
+    libGLU
+    libpng
   ]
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
+  ++ lib.optionals enableSound [ SDL2_mixer ];
 
   makeFlags = [
+    "--directory=source"
     "prefix=${placeholder "out"}"
+    "DATADIR=${placeholder "out"}/share/crawl"
+    "SAVEDIR=~/.crawl"
+    "GAME=${binaryName}"
     "FORCE_CC=${stdenv.cc.targetPrefix}cc"
     "FORCE_CXX=${stdenv.cc.targetPrefix}c++"
     "HOSTCXX=${buildPackages.stdenv.cc.targetPrefix}c++"
     "FORCE_PKGCONFIG=y"
-    "SAVEDIR=~/.crawl"
-    "sqlite=${sqlite.dev}"
-    "DATADIR=${placeholder "out"}"
   ]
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
+  ++ lib.optionals tileMode [ "TILES=y" ]
+  ++ lib.optionals enableSound [ "SOUND=y" ];
 
   enableParallelBuilding = true;
 
+  installTargets = [
+    "install"
+    "install-xdg-data"
+  ];
+
+  postInstall = ''
+    substituteInPlace $out/share/applications/*.desktop \
+      --replace-fail "Exec=$out/bin/" "Exec="
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "-version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
   meta = {
     description = "Open-source, single-player, role-playing roguelike game";
-    homepage = "http://crawl.develz.org/";
+    homepage = "https://crawl.develz.org/";
+    changelog = "https://github.com/crawl/crawl/blob/${finalAttrs.version}/crawl-ref/docs/changelog.txt";
     longDescription = ''
       Dungeon Crawl: Stone Soup, an open-source, single-player, role-playing
       roguelike game of exploration and treasure-hunting in dungeons filled
@@ -133,5 +142,6 @@ stdenv.mkDerivation rec {
       cc0
     ];
     maintainers = [ ];
+    mainProgram = binaryName;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5f0b765b809..70497ccd8450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8917,9 +8917,7 @@ with pkgs;
     withLibglut = false;
   };
 
-  crawlTiles = callPackage ../by-name/cr/crawl/package.nix {
-    tileMode = true;
-  };
+  crawlTiles = crawl.override { tileMode = true; };
 
   curseofwar-sdl = curseofwar.override {
     withSDL = true;
