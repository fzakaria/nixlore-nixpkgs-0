From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] docs: Update cataclysm docs with the new stuff
Date: Fri, 14 Nov 2025 20:45:38 +0000
Message-ID: <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/ff845382d1fa321d05884ea48dec6199c6d91ef2
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/cataclysm-dda.section.md | 229 ++++++++++++++++++--------
 doc/redirects.json                    |  13 +-
 2 files changed, 171 insertions(+), 71 deletions(-)

diff --git a/doc/packages/cataclysm-dda.section.md b/doc/packages/cataclysm-dda.section.md
index 7d97ae92b8ad..98d650ef2340 100644
--- a/doc/packages/cataclysm-dda.section.md
+++ b/doc/packages/cataclysm-dda.section.md
@@ -1,71 +1,133 @@
-# Cataclysm: Dark Days Ahead {#cataclysm-dark-days-ahead}
+# Cataclysm: Dark Days Ahead and Forks {#cataclysm-dark-days-ahead}
 
 ## How to install Cataclysm DDA {#how-to-install-cataclysm-dda}
 
-To install the latest stable release of Cataclysm DDA to your profile, execute
-`nix-env -f "<nixpkgs>" -iA cataclysm-dda`. For the curses build (build
-without tiles), install `cataclysmDDA.stable.curses`. Note: `cataclysm-dda` is
-an alias to `cataclysmDDA.stable.tiles`.
-
-If you like access to a development build of your favorite git revision,
-override `cataclysm-dda-git` (or `cataclysmDDA.git.curses` if you like the curses
-build):
+To install the latest stable release of Cataclysm DDA to your profile, add `cataclysmPackages.dark-days-ahead` to your Nix profile.
+For the tile build, add `cataclysm.dark-days-ahead.withTiles`.
 
+To install an arbitrary build of unstable Dark Days Ahead, use the following override:
 ```nix
-cataclysm-dda-git.override {
-  version = "YYYY-MM-DD";
-  rev = "YOUR_FAVORITE_REVISION";
-  sha256 = "CHECKSUM_OF_THE_REVISION";
-}
+cataclysmPackages.dark-days-ahead-unstable.overrideAttrs (
+  final: prev: {
+    version = "YYYY-MM-DD-BUILD";
+    src = prev.src // {
+      tag = final.version;
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
+    };
+  }
+)
 ```
 
 The sha256 checksum can be obtained by
 
+```sh
+nix flake prefetch github:CleverRaven/Cataclysm-DDA/${YOUR_FAVORITE_REVISION}
+```
+or
 ```sh
 nix-prefetch-url --unpack "https://github.com/CleverRaven/Cataclysm-DDA/archive/${YOUR_FAVORITE_REVISION}.tar.gz"
 ```
 
-The default configuration directory is `~/.cataclysm-dda`. If you prefer
-`$XDG_CONFIG_HOME/cataclysm-dda`, override the derivation:
+The default configuration directory is `$XDG_CONFIG_HOME/.cataclysm-dda`. If you prefer
+`~/.cataclysm-dda`, override the derivation:
 
 ```nix
-cataclysm-dda.override { useXdgDir = true; }
+cataclsymPackages.dark-days-ahead.overrideAttrs { useXdgDir = false; }
 ```
 
-## Important note for overriding packages {#important-note-for-overriding-packages}
+##  cataclysm.mkCataclysm {#cataclysm-mkCataclysm}
 
-After applying `overrideAttrs`, you need to fix `passthru.pkgs` and
-`passthru.withMods` attributes either manually or by using `attachPkgs`:
+`cataclysm.mkCataclysm` *`attrs`*
 
-```nix
-let
-  # You enabled parallel building.
-  myCDDA = cataclysm-dda-git.overrideAttrs (_: {
-    enableParallelBuilding = true;
-  });
-
-  # Unfortunately, this refers to the package before overriding and
-  # parallel building is still disabled.
-  badExample = myCDDA.withMods (_: [ ]);
-
-  inherit (cataclysmDDA) attachPkgs pkgs wrapCDDA;
-
-  # You can fix it by hand
-  goodExample1 = myCDDA.overrideAttrs (old: {
-    passthru = old.passthru // {
-      pkgs = pkgs.override { build = goodExample1; };
-      withMods = wrapCDDA goodExample1;
-    };
-  });
+Cataclysm and its forks can be built with the generic builder provided.
 
-  # or by using a helper function `attachPkgs`.
-  goodExample2 = attachPkgs pkgs myCDDA;
+### Inputs {#cataclysm-mkCataclysm-inputs}
 
-  # badExample                     # parallel building disabled
-  # goodExample1.withMods (_: [])  # parallel building enabled
-in
-goodExample2.withMods (_: [ ]) # parallel building enabled
+This is a derivation builder that can have a fixed-point parameter. It accepts all
+arguments as `stdenv.mkDerivation`, and sets some by default.
+
+This derivation builder unconditionally sets `__structuredAttrs` and `strictDeps` to `true`.
+
+*`pname`* (String; _optional_)
+
+: The package name.
+: _Default:_ "cataclysm-dda"
+
+*`nativeBuildInputs`* (List; _optional_)
+: The binaries required on the build machine to build the game.
+: _Default:_ [ gettext pkg-config ]
+
+*`buildInputs`* (List; _optional_)
+: The binaries or libraries required on the host machine to run the game.
+: _Default:_ [ gettest zlib ncurses ]
+
+*`makeFlags`* (List; _optional_)
+: The flags pass to all invocations of the Makefile, if used.
+: _Default:_ [ "TESTS=0" "ASTYLE=0" "DYNAMIC_LINKING=1" "VERSION=$version" "PREFIX=$(out)" "LANGUAGES=all" "USE_XDG_DIR=1" "RELEASE=1" ]
+
+*`cmakeFlags`* (List; _optional_)
+: The flags to pass to CMake if used for the build.
+: _Default:_ [ (lib.cmakeBool "USE_PREFIX_DATA_DIR" true) (lib.cmakeBool "CURSES" true) (lib.cmakeBool "SOUND" false) (lib.cmakeBool "TILES" false) (lib.cmakeBool "USE_XDG_DIR" true) (lib.cmakeBool "USE_HOME_DIR" false) ]
+
+*`useXdgDir`* (bool; _optional_)
+: Whether to use XDG_CONFIG_HOME for save data or not
+: _Default:_ `true`
+
+:::{.example #cataclysm-mkCataclysm-example}
+
+### `cataclsymPackages.mkCataclysm` usage
+```nix
+cataclysm.mkCataclysm (finalAttrs: {
+  # Provide the name & version
+  pname = "cataclsym-super-cool";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "CoolPerson";
+    repo = "cataclysm-super-cool";
+    tag = finalAttrs.version;
+    hash = "sha256-AAAAAAAAAAAAAAAAAA";
+  };
+
+  # If it uses Cmake for the build, set to true
+  useCmake = true;
+
+  # Set by default to DDA build-time dependencies
+  # Any extra executables needed on PATH for the build
+  nativeBuildInputs = [
+    ripgrep
+  ];
+
+  # Set by default to DDA dependencies
+  # Any extra libraries or executables needed at runtime
+  buildInputs = [
+    udev
+  ];
+
+  # Any extra cmakeFlags needed
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_THINGY" true)
+  ];
+
+  # Any extra makeFlags needed. If using CMake this is ignored.
+  makeFlags = [
+    "THINGY=1"
+  ];
+
+  # Set by default to DDA, should be set for any forks.
+  meta = {
+    description = "super cool fork of Cataclysm DDA";
+    longDescription = ''
+      super cool fork of Cataclysm DDA
+      Adds really cool things
+    '';
+    homepage = "supercoolcataclysm.org";
+    changelog = "github.com/CoolPerson/cataclysm-super-cool/tag/${finalAttrs.version}";
+    maintainers = [ lib.maintainers.person ];
+  };
+})
 ```
+:::
 
 ## Customizing with mods {#customizing-with-mods}
 
@@ -73,28 +135,28 @@ To install Cataclysm DDA with mods of your choice, you can use `withMods`
 attribute:
 
 ```nix
-cataclysm-dda.withMods (mods: with mods; [ tileset.UndeadPeople ])
+cataclysm.dark-days-ahead.withTiles.withMods (p: [ p.tileSets.undeadPeople ])
 ```
 
 All mods, soundpacks, and tilesets available in nixpkgs are found in
-`cataclysmDDA.pkgs`.
+`cataclysmPackages.pkgs`.
 
 Here is an example to modify existing mods and/or add more mods not available
 in nixpkgs:
 
 ```nix
 let
-  customMods =
-    self: super:
-    lib.recursiveUpdate super {
+  customMods = cataclysmPackages.pkgs.overrideScope (
+    final: prev:
+    (lib.recursiveUpdate prev {
       # Modify existing mod
-      tileset.UndeadPeople = super.tileset.UndeadPeople.overrideAttrs (old: {
+      tileSets.undeadPeople = prev.tileSets.undeadPeople.overrideAttrs {
         # If you like to apply a patch to the tileset for example
         patches = [ ./path/to/your.patch ];
-      });
+      };
 
-      # Add another mod
-      mod.Awesome = cataclysmDDA.buildMod {
+      # Add a new mod
+      mods.awesome = final.buildMod {
         modName = "Awesome";
         version = "0.x";
         src = fetchFromGitHub {
@@ -107,23 +169,54 @@ let
         modRoot = "contents/under/this/path/will/be/installed";
       };
 
-      # Add another soundpack
-      soundpack.Fantastic = cataclysmDDA.buildSoundPack {
+      # Add a soundpack
+      soundPacks.fantastic = final.buildSoundPack {
         # ditto
       };
 
-      # Add another tileset
-      tileset.SuperDuper = cataclysmDDA.buildTileSet {
+      # Add a tileset
+      tileSets.superDuper = final.buildTileSet {
         # ditto
       };
-    };
+    })
+  );
 in
-cataclysm-dda.withMods (
-  mods: with mods.extend customMods; [
-    tileset.UndeadPeople
-    mod.Awesome
-    soundpack.Fantastic
-    tileset.SuperDuper
-  ]
-)
+cataclysmPackages.dark-days-ahead.withTiles.withMods ([
+  customMods.tileSets.undeadPeople
+  customMods.mods.awesome
+  customMods.soundPacks.fantastic
+  customMods.tileSets.superDuper
+])
+```
+
+You can also override the entire `cataclysmPackages` package set:
+
+```nix
+let
+  # Override the entire cataclysm package set
+  myCataclsym = cataclysmPackages.overrideScope (
+    final: prev: {
+      # Set the `pkgs` attribute to the new pkgSet
+      pkgs = prev.pkgs.overrideScope (
+        final: prev: {
+          # Merge with the old one so the other tileSets are
+          # Preserved. This is what the `lib.recursiveUpdate`
+          # above does automatically
+          tileSets = prev.tileSets // {
+            superDuper = final.buildTileSet {
+              # Some cool tileset
+            };
+          };
+        }
+      );
+    }
+  );
+in
+# Then instance dark-days-ahead with the overriden package set
+myCataclsym.dark-days-ahead.withTiles.withMods (p: [
+  p.tileSets.undeadPeople
+  p.mods.awesome
+  p.soundPacks.fantastic
+  p.tileSets.superDuper
+])
 ```
diff --git a/doc/redirects.json b/doc/redirects.json
index 47e81a920cda..47cbf757e842 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1,4 +1,13 @@
 {
+  "cataclysm-mkCataclysm": [
+    "index.html#cataclysm-mkCataclysm"
+  ],
+  "cataclysm-mkCataclysm-example": [
+    "index.html#cataclysm-mkCataclysm-example"
+  ],
+  "cataclysm-mkCataclysm-inputs": [
+    "index.html#cataclysm-mkCataclysm-inputs"
+  ],
   "chap-build-helpers-finalAttrs": [
     "index.html#chap-build-helpers-finalAttrs"
   ],
@@ -4481,9 +4490,7 @@
     "index.html#cataclysm-dark-days-ahead"
   ],
   "how-to-install-cataclysm-dda": [
-    "index.html#how-to-install-cataclysm-dda"
-  ],
-  "important-note-for-overriding-packages": [
+    "index.html#how-to-install-cataclysm-dda",
     "index.html#important-note-for-overriding-packages"
   ],
   "customizing-with-mods": [
