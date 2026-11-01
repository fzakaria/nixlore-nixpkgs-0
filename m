From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cataclysm-dda: move to by-name
Date: Sun, 01 Nov 2026 10:29:39 +0000
Message-ID: <581702.patch.8a0893d160e6@nixpkgs.nixlore.dev>
In-Reply-To: <581702@nixpkgs.nixlore.dev>
References: <581702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581702/commits/8a0893d160e6978e3eaf2a0201038223242667b6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move pkgs/games/cataclysm-dda to pkgs/by-name/ca/cataclysm-dda.
stable.nix becomes package.nix, so cataclysm-dda now comes from
by-name. As by-name calls it with the top-level callPackage, it takes
cataclysmDDA and gets callPackage, pkgs and attachPkgs from that scope
instead. Its tiles, debug and useXdgDir arguments stay, so the
documented cataclysm-dda.override { useXdgDir = true; } keeps working.

cataclysmDDA and cataclysm-dda-git stay in all-packages.nix.

No rebuilds: the stable and git builds, their curses variants, the
documented overrides, withMods and the mods are all unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/cataclysm-dda/builder.nix     |  68 +++++++++
 pkgs/by-name/ca/cataclysm-dda/common.nix      | 132 ++++++++++++++++++
 pkgs/by-name/ca/cataclysm-dda/default.nix     |  41 ++++++
 pkgs/by-name/ca/cataclysm-dda/git.nix         |  45 ++++++
 pkgs/by-name/ca/cataclysm-dda/lib.nix         |  47 +++++++
 .../ca/cataclysm-dda/locale-path-git.patch    |  17 +++
 .../ca/cataclysm-dda/locale-path.patch        |  17 +++
 pkgs/by-name/ca/cataclysm-dda/package.nix     |  36 +++++
 .../by-name/ca/cataclysm-dda/pkgs/default.nix |  34 +++++
 .../pkgs/tilesets/UndeadPeople/default.nix    |  27 ++++
 pkgs/by-name/ca/cataclysm-dda/wrapper.nix     |  50 +++++++
 pkgs/games/cataclysm-dda/builder.nix          |  68 ---------
 pkgs/games/cataclysm-dda/common.nix           | 132 ------------------
 pkgs/games/cataclysm-dda/default.nix          |  41 ------
 pkgs/games/cataclysm-dda/git.nix              |  45 ------
 pkgs/games/cataclysm-dda/lib.nix              |  47 -------
 .../games/cataclysm-dda/locale-path-git.patch |  17 ---
 pkgs/games/cataclysm-dda/locale-path.patch    |  17 ---
 pkgs/games/cataclysm-dda/pkgs/default.nix     |  34 -----
 .../pkgs/tilesets/UndeadPeople/default.nix    |  27 ----
 pkgs/games/cataclysm-dda/stable.nix           |  38 -----
 pkgs/games/cataclysm-dda/wrapper.nix          |  50 -------
 pkgs/top-level/all-packages.nix               |   4 +-
 23 files changed, 515 insertions(+), 519 deletions(-)
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/builder.nix
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/common.nix
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/default.nix
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/git.nix
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/lib.nix
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/locale-path-git.patch
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/locale-path.patch
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/package.nix
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/pkgs/default.nix
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
 create mode 100644 pkgs/by-name/ca/cataclysm-dda/wrapper.nix
 delete mode 100644 pkgs/games/cataclysm-dda/builder.nix
 delete mode 100644 pkgs/games/cataclysm-dda/common.nix
 delete mode 100644 pkgs/games/cataclysm-dda/default.nix
 delete mode 100644 pkgs/games/cataclysm-dda/git.nix
 delete mode 100644 pkgs/games/cataclysm-dda/lib.nix
 delete mode 100644 pkgs/games/cataclysm-dda/locale-path-git.patch
 delete mode 100644 pkgs/games/cataclysm-dda/locale-path.patch
 delete mode 100644 pkgs/games/cataclysm-dda/pkgs/default.nix
 delete mode 100644 pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
 delete mode 100644 pkgs/games/cataclysm-dda/stable.nix
 delete mode 100644 pkgs/games/cataclysm-dda/wrapper.nix

diff --git a/pkgs/by-name/ca/cataclysm-dda/builder.nix b/pkgs/by-name/ca/cataclysm-dda/builder.nix
new file mode 100644
index 000000000000..96e9a5758bd6
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/builder.nix
@@ -0,0 +1,68 @@
+{
+  stdenvNoCC,
+  lib,
+  type,
+}:
+
+assert lib.elem type [
+  "mod"
+  "soundpack"
+  "tileset"
+];
+
+{
+  modName,
+  version,
+  src,
+  ...
+}@args:
+
+stdenvNoCC.mkDerivation (
+  args
+  // rec {
+    pname = args.pname or "cataclysm-dda-${type}-${modName}";
+
+    modRoot = args.modRoot or ".";
+
+    configurePhase =
+      args.configurePhase or ''
+        runHook preConfigure
+        runHook postConfigure
+      '';
+
+    buildPhase =
+      args.buildPhase or ''
+        runHook preBuild
+        runHook postBuild
+      '';
+
+    checkPhase =
+      args.checkPhase or ''
+        runHook preCheck
+        runHook postCheck
+      '';
+
+    installPhase =
+      let
+        baseDir =
+          {
+            mod = "mods";
+            soundpack = "sound";
+            tileset = "gfx";
+          }
+          .${type};
+      in
+      args.installPhase or ''
+        runHook preInstall
+        destdir="$out/share/cataclysm-dda/${baseDir}"
+        mkdir -p "$destdir"
+        cp -R "${modRoot}" "$destdir/${modName}"
+        runHook postInstall
+      '';
+
+    passthru = {
+      forTiles = true;
+      forCurses = type == "mod";
+    };
+  }
+)
diff --git a/pkgs/by-name/ca/cataclysm-dda/common.nix b/pkgs/by-name/ca/cataclysm-dda/common.nix
new file mode 100644
index 000000000000..f22c3645f7af
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/common.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  pkg-config,
+  gettext,
+  ncurses,
+  tiles,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_ttf,
+  libx11,
+  freetype,
+  zlib,
+  debug,
+  useXdgDir,
+}:
+
+let
+  inherit (lib) optionals optionalString;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cataclysm-dda";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gettext
+    zlib
+  ]
+  ++ lib.optionals tiles [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_ttf
+    libx11
+    freetype
+  ]
+  ++ lib.optional (!tiles) ncurses;
+
+  postPatch = ''
+    patchShebangs lang/compile_mo.sh
+    substituteInPlace data/fontdata.json \
+      --replace-fail 'data/font/' 'font/'
+  '';
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    optionals stdenv.hostPlatform.isDarwin [ "-Wno-missing-noreturn" ]
+    # GCC 16's -Wsfinae-incomplete fires on forward-declared types used in SFINAE traits;
+    # upstream demotes it to a warning in https://github.com/CleverRaven/Cataclysm-DDA/pull/86841
+    ++ optionals stdenv.cc.isGNU [ "-Wno-error=sfinae-incomplete" ]
+  );
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "LANGUAGES=all"
+    (if useXdgDir then "USE_XDG_DIR=1" else "USE_HOME_DIR=1")
+  ]
+  ++ optionals (!debug) [
+    "RELEASE=1"
+  ]
+  ++ optionals tiles [
+    "TILES=1"
+    "SOUND=1"
+  ]
+  ++ optionals stdenv.hostPlatform.isDarwin [
+    "NATIVE=osx"
+    "CLANG=1"
+    "OSX_MIN=${stdenv.hostPlatform.darwinMinVersion}"
+  ];
+
+  postInstall =
+    optionalString tiles ''
+      install -Dm644 data/xdg/org.cataclysmdda.CataclysmDDA.svg \
+        $out/share/icons/hicolor/scalable/apps/org.cataclysmdda.CataclysmDDA.svg
+
+      install -Dm644 data/xdg/org.cataclysmdda.CataclysmDDA.appdata.xml \
+        $out/share/metainfo/org.cataclysmdda.CataclysmDDA.appdata.xml
+    ''
+    + optionalString (tiles && stdenv.hostPlatform.isDarwin) ''
+      app=$out/Applications/Cataclysm.app
+
+      install -Dm444 build-data/osx/Info.plist -t $app/Contents
+      install -Dm444 build-data/osx/AppIcon.icns -t $app/Contents/Resources
+      install -Dm555 build-data/osx/Cataclysm.sh $app/Contents/MacOS/Cataclysm.sh
+      ln -sf $out/bin/cataclysm-tiles $app/Contents/Resources/cataclysm-tiles
+    '';
+
+  dontStrip = debug;
+  enableParallelBuilding = true;
+
+  passthru = {
+    isTiles = tiles;
+    isCurses = !tiles;
+  };
+
+  meta = {
+    description = "Free post-apocalyptic zombie-infested roguelike";
+    mainProgram = "cataclysm-tiles";
+    longDescription = ''
+      Cataclysm: Dark Days Ahead is a roguelike set in a post-apocalyptic world.
+      Surviving is difficult: you have been thrown, ill-equipped, into a
+      landscape now riddled with monstrosities of which flesh eating zombies are
+      neither the strangest nor the deadliest.
+
+      Yet with care and a little luck, many things are possible. You may try to
+      eke out an existence in the forests silently executing threats and
+      providing sustenance with your longbow. You can ride into town in a
+      jerry-rigged vehicle, all guns blazing, to settle matters in a fug of
+      smoke from your molotovs. You could take a more measured approach and
+      construct an impregnable fortress, surrounded by traps to protect you from
+      the horrors without. The longer you survive, the more skilled and adapted
+      you will get and the better equipped and armed to deal with the threats
+      you are presented with.
+
+      In the course of your ordeal there will be opportunities and temptations
+      to improve or change your very nature. There are tales of survivors fitted
+      with extraordinary cybernetics giving great power and stories too of
+      gravely mutated survivors who, warped by their ingestion of exotic
+      substances or radiation, now more closely resemble insects, birds or fish
+      than their original form.
+    '';
+    homepage = "https://cataclysmdda.org/";
+    license = lib.licenses.cc-by-sa-30;
+    maintainers = with lib.maintainers; [
+      mnacamura
+      DeeUnderscore
+      philocalyst
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ca/cataclysm-dda/default.nix b/pkgs/by-name/ca/cataclysm-dda/default.nix
new file mode 100644
index 000000000000..ca7e0f7cab07
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/default.nix
@@ -0,0 +1,41 @@
+{ newScope }:
+
+let
+  callPackage = newScope self;
+
+  stable = rec {
+    tiles = callPackage ./package.nix { };
+
+    curses = tiles.override { tiles = false; };
+  };
+
+  git = rec {
+    tiles = callPackage ./git.nix { };
+
+    curses = tiles.override { tiles = false; };
+  };
+
+  lib = callPackage ./lib.nix { };
+
+  pkgs = callPackage ./pkgs { };
+
+  self = {
+    inherit
+      callPackage
+      stable
+      git
+      ;
+
+    inherit (lib)
+      buildMod
+      buildSoundPack
+      buildTileSet
+      wrapCDDA
+      attachPkgs
+      ;
+
+    inherit pkgs;
+  };
+in
+
+self
diff --git a/pkgs/by-name/ca/cataclysm-dda/git.nix b/pkgs/by-name/ca/cataclysm-dda/git.nix
new file mode 100644
index 000000000000..a8b3e562573a
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/git.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  pkgs,
+  attachPkgs,
+  tiles ? true,
+  debug ? false,
+  useXdgDir ? false,
+  version ? "2024-12-11",
+  rev ? "b871679a2d54dbc6bf3e6566033fadd2dc651592",
+  sha256 ? "sha256-t9R0QPky7zvjgGMq4kV8DdQFToJ/qngbJCw+8FlQztM=",
+}:
+
+let
+  common = callPackage ./common.nix {
+    inherit tiles debug useXdgDir;
+  };
+
+  self = common.overrideAttrs (common: rec {
+    pname = common.pname + "-git";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "CleverRaven";
+      repo = "Cataclysm-DDA";
+      inherit rev sha256;
+    };
+
+    patches = [
+      # Unconditionally look for translation files in $out/share/locale
+      ./locale-path-git.patch
+    ];
+
+    makeFlags = common.makeFlags ++ [
+      "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
+    ];
+
+    meta = common.meta // {
+      maintainers = common.meta.maintainers ++ [ ];
+    };
+  });
+in
+
+attachPkgs pkgs self
diff --git a/pkgs/by-name/ca/cataclysm-dda/lib.nix b/pkgs/by-name/ca/cataclysm-dda/lib.nix
new file mode 100644
index 000000000000..aed4a1efd38c
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/lib.nix
@@ -0,0 +1,47 @@
+{ callPackage }:
+
+rec {
+  buildMod = callPackage ./builder.nix {
+    type = "mod";
+  };
+
+  buildSoundPack = callPackage ./builder.nix {
+    type = "soundpack";
+  };
+
+  buildTileSet = callPackage ./builder.nix {
+    type = "tileset";
+  };
+
+  wrapCDDA = callPackage ./wrapper.nix { };
+
+  # Required to fix `pkgs` and `withMods` attrs after applying `overrideAttrs`.
+  #
+  # Example:
+  #     let
+  #       myBuild = cataclysmDDA.jenkins.latest.tiles.overrideAttrs (_: {
+  #         x = "hello";
+  #       });
+  #
+  #       # This refers to the derivation before overriding! So, `badExample.x` is not accessible.
+  #       badExample = myBuild.withMods (_: []);
+  #
+  #       # `myBuild` is correctly referred by `withMods` and `goodExample.x` is accessible.
+  #       goodExample = let
+  #         inherit (cataclysmDDA) attachPkgs pkgs;
+  #       in
+  #       (attachPkgs pkgs myBuild).withMods (_: []);
+  #     in
+  #     goodExample.x  # returns "hello"
+  attachPkgs =
+    pkgs: super:
+    let
+      self = super.overrideAttrs (old: {
+        passthru = old.passthru // {
+          pkgs = pkgs.override { build = self; };
+          withMods = wrapCDDA self;
+        };
+      });
+    in
+    self;
+}
diff --git a/pkgs/by-name/ca/cataclysm-dda/locale-path-git.patch b/pkgs/by-name/ca/cataclysm-dda/locale-path-git.patch
new file mode 100644
index 000000000000..480f7107946e
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/locale-path-git.patch
@@ -0,0 +1,17 @@
+diff --git a/src/translations.cpp b/src/translations.cpp
+--- a/src/translations.cpp
++++ b/src/translations.cpp
+@@ -52,13 +52,11 @@ std::string locale_dir()
+ #define CATA_IS_ON_BSD
+ #endif
+ 
+-#if !defined(__ANDROID__) && ((defined(__linux__) || defined(CATA_IS_ON_BSD) || (defined(MACOSX) && !defined(TILES))))
+     if( !PATH_INFO::base_path().get_logical_root_path().empty() ) {
+         loc_dir = ( PATH_INFO::base_path() / "share" / "locale" ).generic_u8string();
+     } else {
+         loc_dir = PATH_INFO::langdir();
+     }
+-#endif
+ #endif // LOCALIZE
+     return loc_dir;
+ }
diff --git a/pkgs/by-name/ca/cataclysm-dda/locale-path.patch b/pkgs/by-name/ca/cataclysm-dda/locale-path.patch
new file mode 100644
index 000000000000..b36fa8845ba7
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/locale-path.patch
@@ -0,0 +1,17 @@
+diff --git a/src/translations.cpp b/src/translations.cpp
+--- a/src/translations.cpp
++++ b/src/translations.cpp
+@@ -52,13 +52,11 @@ std::string locale_dir()
+ #define CATA_IS_ON_BSD
+ #endif
+
+-#if !defined(__ANDROID__) && ((defined(__linux__) || defined(CATA_IS_ON_BSD) || (defined(MACOSX) && !defined(TILES))))
+     if( !PATH_INFO::base_path().get_logical_root_path().empty() ) {
+         loc_dir = ( PATH_INFO::base_path() / "share" / "locale" ).generic_u8string();
+     } else {
+         loc_dir = PATH_INFO::langdir();
+     }
+-#endif
+ #endif // LOCALIZE
+     return loc_dir;
+ }
diff --git a/pkgs/by-name/ca/cataclysm-dda/package.nix b/pkgs/by-name/ca/cataclysm-dda/package.nix
new file mode 100644
index 000000000000..f046a5fc535d
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/package.nix
@@ -0,0 +1,36 @@
+{
+  cataclysmDDA,
+  fetchFromGitHub,
+  tiles ? true,
+  debug ? false,
+  useXdgDir ? false,
+}:
+
+let
+  common = cataclysmDDA.callPackage ./common.nix {
+    inherit tiles debug useXdgDir;
+  };
+
+  self = common.overrideAttrs (common: rec {
+    # 0.I-1 is the latest stable release (https://github.com/CleverRaven/Cataclysm-DDA/releases/tag/0.I-1)
+    version = "0.I-1";
+
+    src = fetchFromGitHub {
+      owner = "CleverRaven";
+      repo = "Cataclysm-DDA";
+      tag = version;
+      hash = "sha256-FO9Gn6fbmz1jGAKIbpATnnu6C1zRFJbTlkJ5IytVpIA=";
+    };
+
+    patches = [
+      # Unconditionally look for translation files in $out/share/locale
+      ./locale-path.patch
+    ];
+
+    meta = common.meta // {
+      changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${version}/data/changelog.txt";
+    };
+  });
+in
+
+cataclysmDDA.attachPkgs cataclysmDDA.pkgs self
diff --git a/pkgs/by-name/ca/cataclysm-dda/pkgs/default.nix b/pkgs/by-name/ca/cataclysm-dda/pkgs/default.nix
new file mode 100644
index 000000000000..3d098d51ea51
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/pkgs/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  callPackage,
+  build ? null,
+}:
+
+let
+  pkgs = {
+    mod = {
+    };
+
+    soundpack = {
+    };
+
+    tileset = {
+      UndeadPeople = callPackage ./tilesets/UndeadPeople { };
+    };
+  };
+
+  pkgs' = lib.mapAttrs (_: mods: lib.filterAttrs isAvailable mods) pkgs;
+
+  isAvailable =
+    _: mod:
+    if (build == null) then
+      true
+    else if build.isTiles then
+      mod.forTiles or false
+    else if build.isCurses then
+      mod.forCurses or false
+    else
+      false;
+in
+
+lib.makeExtensible (_: pkgs')
diff --git a/pkgs/by-name/ca/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix b/pkgs/by-name/ca/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
new file mode 100644
index 000000000000..4b3039fbefb6
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildTileSet,
+  fetchFromGitHub,
+}:
+
+buildTileSet {
+  modName = "UndeadPeople";
+  version = "2020-07-08";
+
+  src = fetchFromGitHub {
+    owner = "jmz-b";
+    repo = "UndeadPeopleTileset";
+    rev = "f7f13b850fafe2261deee051f45d9c611a661534";
+    sha256 = "0r06srjr7rq51jk9yfyxz80nfgb98mkn86cbcjfxpibgbqvcp0zm";
+  };
+
+  modRoot = "MSX++UnDeadPeopleEdition";
+
+  meta = {
+    description = "Cataclysm DDA tileset based on MSX++ tileset";
+    homepage = "https://github.com/jmz-b/UndeadPeopleTileset";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ mnacamura ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ca/cataclysm-dda/wrapper.nix b/pkgs/by-name/ca/cataclysm-dda/wrapper.nix
new file mode 100644
index 000000000000..8d377e7fe080
--- /dev/null
+++ b/pkgs/by-name/ca/cataclysm-dda/wrapper.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  symlinkJoin,
+  makeWrapper,
+}:
+
+unwrapped:
+
+pkgsSpec:
+
+let
+  mods = if lib.isFunction pkgsSpec then pkgsSpec unwrapped.pkgs else pkgsSpec;
+in
+
+if builtins.length mods == 0 then
+  unwrapped
+else
+  symlinkJoin {
+    name = unwrapped.name + "-with-mods";
+
+    paths = [ unwrapped ] ++ mods;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    postBuild = ''
+      if [ -x $out/bin/cataclysm ]; then
+          wrapProgram $out/bin/cataclysm \
+              --add-flags "--datadir $out/share/cataclysm-dda/"
+      fi
+      if [ -x $out/bin/cataclysm-tiles ]; then
+          wrapProgram $out/bin/cataclysm-tiles \
+              --add-flags "--datadir $out/share/cataclysm-dda/"
+      fi
+
+      # Launch the wrapped program
+      replaceProgram() {
+          cp "$1" "''${1}.bk"
+          unlink "$1"
+          mv "''${1}.bk" "$1"
+          sed -i "$1" -e "s,${builtins.storeDir}/.\+\(/bin/cataclysm-tiles\),$out\1,"
+      }
+      for script in "$out/share/applications/org.cataclysmdda.CataclysmDDA.desktop" \
+                    "$out/Applications/Cataclysm.app/Contents/MacOS/Cataclysm.sh"
+      do
+          if [ -e "$script" ]; then
+              replaceProgram "$script"
+          fi
+      done
+    '';
+  }
diff --git a/pkgs/games/cataclysm-dda/builder.nix b/pkgs/games/cataclysm-dda/builder.nix
deleted file mode 100644
index 96e9a5758bd6..000000000000
--- a/pkgs/games/cataclysm-dda/builder.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  type,
-}:
-
-assert lib.elem type [
-  "mod"
-  "soundpack"
-  "tileset"
-];
-
-{
-  modName,
-  version,
-  src,
-  ...
-}@args:
-
-stdenvNoCC.mkDerivation (
-  args
-  // rec {
-    pname = args.pname or "cataclysm-dda-${type}-${modName}";
-
-    modRoot = args.modRoot or ".";
-
-    configurePhase =
-      args.configurePhase or ''
-        runHook preConfigure
-        runHook postConfigure
-      '';
-
-    buildPhase =
-      args.buildPhase or ''
-        runHook preBuild
-        runHook postBuild
-      '';
-
-    checkPhase =
-      args.checkPhase or ''
-        runHook preCheck
-        runHook postCheck
-      '';
-
-    installPhase =
-      let
-        baseDir =
-          {
-            mod = "mods";
-            soundpack = "sound";
-            tileset = "gfx";
-          }
-          .${type};
-      in
-      args.installPhase or ''
-        runHook preInstall
-        destdir="$out/share/cataclysm-dda/${baseDir}"
-        mkdir -p "$destdir"
-        cp -R "${modRoot}" "$destdir/${modName}"
-        runHook postInstall
-      '';
-
-    passthru = {
-      forTiles = true;
-      forCurses = type == "mod";
-    };
-  }
-)
diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
deleted file mode 100644
index f22c3645f7af..000000000000
--- a/pkgs/games/cataclysm-dda/common.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{
-  lib,
-  stdenv,
-  pkg-config,
-  gettext,
-  ncurses,
-  tiles,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  SDL2_ttf,
-  libx11,
-  freetype,
-  zlib,
-  debug,
-  useXdgDir,
-}:
-
-let
-  inherit (lib) optionals optionalString;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cataclysm-dda";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    gettext
-    zlib
-  ]
-  ++ lib.optionals tiles [
-    SDL2
-    SDL2_image
-    SDL2_mixer
-    SDL2_ttf
-    libx11
-    freetype
-  ]
-  ++ lib.optional (!tiles) ncurses;
-
-  postPatch = ''
-    patchShebangs lang/compile_mo.sh
-    substituteInPlace data/fontdata.json \
-      --replace-fail 'data/font/' 'font/'
-  '';
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    optionals stdenv.hostPlatform.isDarwin [ "-Wno-missing-noreturn" ]
-    # GCC 16's -Wsfinae-incomplete fires on forward-declared types used in SFINAE traits;
-    # upstream demotes it to a warning in https://github.com/CleverRaven/Cataclysm-DDA/pull/86841
-    ++ optionals stdenv.cc.isGNU [ "-Wno-error=sfinae-incomplete" ]
-  );
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "LANGUAGES=all"
-    (if useXdgDir then "USE_XDG_DIR=1" else "USE_HOME_DIR=1")
-  ]
-  ++ optionals (!debug) [
-    "RELEASE=1"
-  ]
-  ++ optionals tiles [
-    "TILES=1"
-    "SOUND=1"
-  ]
-  ++ optionals stdenv.hostPlatform.isDarwin [
-    "NATIVE=osx"
-    "CLANG=1"
-    "OSX_MIN=${stdenv.hostPlatform.darwinMinVersion}"
-  ];
-
-  postInstall =
-    optionalString tiles ''
-      install -Dm644 data/xdg/org.cataclysmdda.CataclysmDDA.svg \
-        $out/share/icons/hicolor/scalable/apps/org.cataclysmdda.CataclysmDDA.svg
-
-      install -Dm644 data/xdg/org.cataclysmdda.CataclysmDDA.appdata.xml \
-        $out/share/metainfo/org.cataclysmdda.CataclysmDDA.appdata.xml
-    ''
-    + optionalString (tiles && stdenv.hostPlatform.isDarwin) ''
-      app=$out/Applications/Cataclysm.app
-
-      install -Dm444 build-data/osx/Info.plist -t $app/Contents
-      install -Dm444 build-data/osx/AppIcon.icns -t $app/Contents/Resources
-      install -Dm555 build-data/osx/Cataclysm.sh $app/Contents/MacOS/Cataclysm.sh
-      ln -sf $out/bin/cataclysm-tiles $app/Contents/Resources/cataclysm-tiles
-    '';
-
-  dontStrip = debug;
-  enableParallelBuilding = true;
-
-  passthru = {
-    isTiles = tiles;
-    isCurses = !tiles;
-  };
-
-  meta = {
-    description = "Free post-apocalyptic zombie-infested roguelike";
-    mainProgram = "cataclysm-tiles";
-    longDescription = ''
-      Cataclysm: Dark Days Ahead is a roguelike set in a post-apocalyptic world.
-      Surviving is difficult: you have been thrown, ill-equipped, into a
-      landscape now riddled with monstrosities of which flesh eating zombies are
-      neither the strangest nor the deadliest.
-
-      Yet with care and a little luck, many things are possible. You may try to
-      eke out an existence in the forests silently executing threats and
-      providing sustenance with your longbow. You can ride into town in a
-      jerry-rigged vehicle, all guns blazing, to settle matters in a fug of
-      smoke from your molotovs. You could take a more measured approach and
-      construct an impregnable fortress, surrounded by traps to protect you from
-      the horrors without. The longer you survive, the more skilled and adapted
-      you will get and the better equipped and armed to deal with the threats
-      you are presented with.
-
-      In the course of your ordeal there will be opportunities and temptations
-      to improve or change your very nature. There are tales of survivors fitted
-      with extraordinary cybernetics giving great power and stories too of
-      gravely mutated survivors who, warped by their ingestion of exotic
-      substances or radiation, now more closely resemble insects, birds or fish
-      than their original form.
-    '';
-    homepage = "https://cataclysmdda.org/";
-    license = lib.licenses.cc-by-sa-30;
-    maintainers = with lib.maintainers; [
-      mnacamura
-      DeeUnderscore
-      philocalyst
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
deleted file mode 100644
index 3502d7c0fb54..000000000000
--- a/pkgs/games/cataclysm-dda/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ newScope }:
-
-let
-  callPackage = newScope self;
-
-  stable = rec {
-    tiles = callPackage ./stable.nix { };
-
-    curses = tiles.override { tiles = false; };
-  };
-
-  git = rec {
-    tiles = callPackage ./git.nix { };
-
-    curses = tiles.override { tiles = false; };
-  };
-
-  lib = callPackage ./lib.nix { };
-
-  pkgs = callPackage ./pkgs { };
-
-  self = {
-    inherit
-      callPackage
-      stable
-      git
-      ;
-
-    inherit (lib)
-      buildMod
-      buildSoundPack
-      buildTileSet
-      wrapCDDA
-      attachPkgs
-      ;
-
-    inherit pkgs;
-  };
-in
-
-self
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
deleted file mode 100644
index a8b3e562573a..000000000000
--- a/pkgs/games/cataclysm-dda/git.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  callPackage,
-  fetchFromGitHub,
-  pkgs,
-  attachPkgs,
-  tiles ? true,
-  debug ? false,
-  useXdgDir ? false,
-  version ? "2024-12-11",
-  rev ? "b871679a2d54dbc6bf3e6566033fadd2dc651592",
-  sha256 ? "sha256-t9R0QPky7zvjgGMq4kV8DdQFToJ/qngbJCw+8FlQztM=",
-}:
-
-let
-  common = callPackage ./common.nix {
-    inherit tiles debug useXdgDir;
-  };
-
-  self = common.overrideAttrs (common: rec {
-    pname = common.pname + "-git";
-    inherit version;
-
-    src = fetchFromGitHub {
-      owner = "CleverRaven";
-      repo = "Cataclysm-DDA";
-      inherit rev sha256;
-    };
-
-    patches = [
-      # Unconditionally look for translation files in $out/share/locale
-      ./locale-path-git.patch
-    ];
-
-    makeFlags = common.makeFlags ++ [
-      "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
-    ];
-
-    meta = common.meta // {
-      maintainers = common.meta.maintainers ++ [ ];
-    };
-  });
-in
-
-attachPkgs pkgs self
diff --git a/pkgs/games/cataclysm-dda/lib.nix b/pkgs/games/cataclysm-dda/lib.nix
deleted file mode 100644
index aed4a1efd38c..000000000000
--- a/pkgs/games/cataclysm-dda/lib.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ callPackage }:
-
-rec {
-  buildMod = callPackage ./builder.nix {
-    type = "mod";
-  };
-
-  buildSoundPack = callPackage ./builder.nix {
-    type = "soundpack";
-  };
-
-  buildTileSet = callPackage ./builder.nix {
-    type = "tileset";
-  };
-
-  wrapCDDA = callPackage ./wrapper.nix { };
-
-  # Required to fix `pkgs` and `withMods` attrs after applying `overrideAttrs`.
-  #
-  # Example:
-  #     let
-  #       myBuild = cataclysmDDA.jenkins.latest.tiles.overrideAttrs (_: {
-  #         x = "hello";
-  #       });
-  #
-  #       # This refers to the derivation before overriding! So, `badExample.x` is not accessible.
-  #       badExample = myBuild.withMods (_: []);
-  #
-  #       # `myBuild` is correctly referred by `withMods` and `goodExample.x` is accessible.
-  #       goodExample = let
-  #         inherit (cataclysmDDA) attachPkgs pkgs;
-  #       in
-  #       (attachPkgs pkgs myBuild).withMods (_: []);
-  #     in
-  #     goodExample.x  # returns "hello"
-  attachPkgs =
-    pkgs: super:
-    let
-      self = super.overrideAttrs (old: {
-        passthru = old.passthru // {
-          pkgs = pkgs.override { build = self; };
-          withMods = wrapCDDA self;
-        };
-      });
-    in
-    self;
-}
diff --git a/pkgs/games/cataclysm-dda/locale-path-git.patch b/pkgs/games/cataclysm-dda/locale-path-git.patch
deleted file mode 100644
index 480f7107946e..000000000000
--- a/pkgs/games/cataclysm-dda/locale-path-git.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/translations.cpp b/src/translations.cpp
---- a/src/translations.cpp
-+++ b/src/translations.cpp
-@@ -52,13 +52,11 @@ std::string locale_dir()
- #define CATA_IS_ON_BSD
- #endif
- 
--#if !defined(__ANDROID__) && ((defined(__linux__) || defined(CATA_IS_ON_BSD) || (defined(MACOSX) && !defined(TILES))))
-     if( !PATH_INFO::base_path().get_logical_root_path().empty() ) {
-         loc_dir = ( PATH_INFO::base_path() / "share" / "locale" ).generic_u8string();
-     } else {
-         loc_dir = PATH_INFO::langdir();
-     }
--#endif
- #endif // LOCALIZE
-     return loc_dir;
- }
diff --git a/pkgs/games/cataclysm-dda/locale-path.patch b/pkgs/games/cataclysm-dda/locale-path.patch
deleted file mode 100644
index b36fa8845ba7..000000000000
--- a/pkgs/games/cataclysm-dda/locale-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/translations.cpp b/src/translations.cpp
---- a/src/translations.cpp
-+++ b/src/translations.cpp
-@@ -52,13 +52,11 @@ std::string locale_dir()
- #define CATA_IS_ON_BSD
- #endif
-
--#if !defined(__ANDROID__) && ((defined(__linux__) || defined(CATA_IS_ON_BSD) || (defined(MACOSX) && !defined(TILES))))
-     if( !PATH_INFO::base_path().get_logical_root_path().empty() ) {
-         loc_dir = ( PATH_INFO::base_path() / "share" / "locale" ).generic_u8string();
-     } else {
-         loc_dir = PATH_INFO::langdir();
-     }
--#endif
- #endif // LOCALIZE
-     return loc_dir;
- }
diff --git a/pkgs/games/cataclysm-dda/pkgs/default.nix b/pkgs/games/cataclysm-dda/pkgs/default.nix
deleted file mode 100644
index 3d098d51ea51..000000000000
--- a/pkgs/games/cataclysm-dda/pkgs/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  callPackage,
-  build ? null,
-}:
-
-let
-  pkgs = {
-    mod = {
-    };
-
-    soundpack = {
-    };
-
-    tileset = {
-      UndeadPeople = callPackage ./tilesets/UndeadPeople { };
-    };
-  };
-
-  pkgs' = lib.mapAttrs (_: mods: lib.filterAttrs isAvailable mods) pkgs;
-
-  isAvailable =
-    _: mod:
-    if (build == null) then
-      true
-    else if build.isTiles then
-      mod.forTiles or false
-    else if build.isCurses then
-      mod.forCurses or false
-    else
-      false;
-in
-
-lib.makeExtensible (_: pkgs')
diff --git a/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix b/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
deleted file mode 100644
index 4b3039fbefb6..000000000000
--- a/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildTileSet,
-  fetchFromGitHub,
-}:
-
-buildTileSet {
-  modName = "UndeadPeople";
-  version = "2020-07-08";
-
-  src = fetchFromGitHub {
-    owner = "jmz-b";
-    repo = "UndeadPeopleTileset";
-    rev = "f7f13b850fafe2261deee051f45d9c611a661534";
-    sha256 = "0r06srjr7rq51jk9yfyxz80nfgb98mkn86cbcjfxpibgbqvcp0zm";
-  };
-
-  modRoot = "MSX++UnDeadPeopleEdition";
-
-  meta = {
-    description = "Cataclysm DDA tileset based on MSX++ tileset";
-    homepage = "https://github.com/jmz-b/UndeadPeopleTileset";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ mnacamura ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
deleted file mode 100644
index 959ad7c37194..000000000000
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  callPackage,
-  fetchFromGitHub,
-  pkgs,
-  attachPkgs,
-  tiles ? true,
-  debug ? false,
-  useXdgDir ? false,
-}:
-
-let
-  common = callPackage ./common.nix {
-    inherit tiles debug useXdgDir;
-  };
-
-  self = common.overrideAttrs (common: rec {
-    # 0.I-1 is the latest stable release (https://github.com/CleverRaven/Cataclysm-DDA/releases/tag/0.I-1)
-    version = "0.I-1";
-
-    src = fetchFromGitHub {
-      owner = "CleverRaven";
-      repo = "Cataclysm-DDA";
-      tag = version;
-      hash = "sha256-FO9Gn6fbmz1jGAKIbpATnnu6C1zRFJbTlkJ5IytVpIA=";
-    };
-
-    patches = [
-      # Unconditionally look for translation files in $out/share/locale
-      ./locale-path.patch
-    ];
-
-    meta = common.meta // {
-      changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${version}/data/changelog.txt";
-    };
-  });
-in
-
-attachPkgs pkgs self
diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
deleted file mode 100644
index 8d377e7fe080..000000000000
--- a/pkgs/games/cataclysm-dda/wrapper.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  symlinkJoin,
-  makeWrapper,
-}:
-
-unwrapped:
-
-pkgsSpec:
-
-let
-  mods = if lib.isFunction pkgsSpec then pkgsSpec unwrapped.pkgs else pkgsSpec;
-in
-
-if builtins.length mods == 0 then
-  unwrapped
-else
-  symlinkJoin {
-    name = unwrapped.name + "-with-mods";
-
-    paths = [ unwrapped ] ++ mods;
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    postBuild = ''
-      if [ -x $out/bin/cataclysm ]; then
-          wrapProgram $out/bin/cataclysm \
-              --add-flags "--datadir $out/share/cataclysm-dda/"
-      fi
-      if [ -x $out/bin/cataclysm-tiles ]; then
-          wrapProgram $out/bin/cataclysm-tiles \
-              --add-flags "--datadir $out/share/cataclysm-dda/"
-      fi
-
-      # Launch the wrapped program
-      replaceProgram() {
-          cp "$1" "''${1}.bk"
-          unlink "$1"
-          mv "''${1}.bk" "$1"
-          sed -i "$1" -e "s,${builtins.storeDir}/.\+\(/bin/cataclysm-tiles\),$out\1,"
-      }
-      for script in "$out/share/applications/org.cataclysmdda.CataclysmDDA.desktop" \
-                    "$out/Applications/Cataclysm.app/Contents/MacOS/Cataclysm.sh"
-      do
-          if [ -e "$script" ]; then
-              replaceProgram "$script"
-          fi
-      done
-    '';
-  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a01f39b8827..287f07a78ef6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9301,9 +9301,7 @@ with pkgs;
     inherit (python3Packages) beancount beancount-plugin-utils;
   };
 
-  cataclysmDDA = callPackage ../games/cataclysm-dda { };
-
-  cataclysm-dda = cataclysmDDA.stable.tiles;
+  cataclysmDDA = callPackage ../by-name/ca/cataclysm-dda { };
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
