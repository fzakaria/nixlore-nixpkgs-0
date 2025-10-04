From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brogue: remove; alias to brogue-ce
Date: Sat, 04 Oct 2025 19:32:18 +0000
Message-ID: <448603.patch.126701eb7550@nixpkgs.nixlore.dev>
In-Reply-To: <448603@nixpkgs.nixlore.dev>
References: <448603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448603/commits/126701eb75502725152c3e65c5966ada95d829b0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brogue/fix-compilation.diff | 38 ---------
 pkgs/by-name/br/brogue/package.nix          | 85 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 3 files changed, 1 insertion(+), 123 deletions(-)
 delete mode 100644 pkgs/by-name/br/brogue/fix-compilation.diff
 delete mode 100644 pkgs/by-name/br/brogue/package.nix

diff --git a/pkgs/by-name/br/brogue/fix-compilation.diff b/pkgs/by-name/br/brogue/fix-compilation.diff
deleted file mode 100644
index e68f6fcafcc1..000000000000
--- a/pkgs/by-name/br/brogue/fix-compilation.diff
+++ /dev/null
@@ -1,38 +0,0 @@
-diff --git a/src/brogue/Architect.c b/src/brogue/Architect.c
-index abe5acf..b38291d 100755
---- a/src/brogue/Architect.c
-+++ b/src/brogue/Architect.c
-@@ -1676,7 +1676,7 @@ void addMachines() {
-     // Add the amulet holder if it's depth 26:
-     if (rogue.depthLevel == AMULET_LEVEL) {
-         for (failsafe = 50; failsafe; failsafe--) {
--            if (buildAMachine(MT_AMULET_AREA, -1, -1, NULL, NULL, NULL, NULL)) {
-+            if (buildAMachine(MT_AMULET_AREA, -1, -1, 0L, NULL, NULL, NULL)) {
-                 break;
-             }
-         }
-diff --git a/src/brogue/RogueMain.c b/src/brogue/RogueMain.c
-index 49b08b9..3666963 100755
---- a/src/brogue/RogueMain.c
-+++ b/src/brogue/RogueMain.c
-@@ -880,7 +880,7 @@ void startLevel(short oldLevelNumber, short stairDirection) {
-             getQualifyingPathLocNear(&loc[0], &loc[1],
-                                      player.xLoc, player.yLoc,
-                                      true,
--                                     T_DIVIDES_LEVEL, NULL,
-+                                     T_DIVIDES_LEVEL, 0L,
-                                      T_PATHING_BLOCKER, (HAS_MONSTER | HAS_ITEM | HAS_STAIRS | IS_IN_MACHINE),
-                                      false);
-         }
-diff --git a/src/platform/platformdependent.c b/src/platform/platformdependent.c
-index 635a738..e725513 100644
---- a/src/platform/platformdependent.c
-+++ b/src/platform/platformdependent.c
-@@ -21,6 +21,7 @@
-  *  along with Brogue.  If not, see <http://www.gnu.org/licenses/>.
-  */
- 
-+#include <ctype.h>
- #include <stdio.h>
- #include <string.h>
- #include <time.h>
diff --git a/pkgs/by-name/br/brogue/package.nix b/pkgs/by-name/br/brogue/package.nix
deleted file mode 100644
index f3891abbd5ef..000000000000
--- a/pkgs/by-name/br/brogue/package.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  SDL,
-  ncurses,
-  libtcod,
-  makeDesktopItem,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "brogue";
-  version = "1.7.5";
-
-  src = fetchurl {
-    url = "https://drive.google.com/uc?export=download&id=1ED_2nPubP-P0e_PHKYVzZF42M1Y9pUb4";
-    hash = "sha256-p0/xgTlWTFl9BHz7Fn90qxlj3YYItvsuA052NdYXBEQ=";
-    name = "brogue.tbz2";
-  };
-
-  patches = [
-    # Pull upstream fix for -fno-common toolchains:
-    #  https://github.com/tmewett/BrogueCE/pull/63
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/tmewett/BrogueCE/commit/2c7ed0c48d9efd06bf0a2589ba967c0a22a8fa87.patch";
-      sha256 = "19lr2fa25dh79klm4f4kqyyqq7w5xmw9z0fvylkcckqvcv7dwhp3";
-    })
-    # error: passing argument 4 of 'buildAMachine' makes integer from pointer without a cast []
-    ./fix-compilation.diff
-  ];
-
-  prePatch = ''
-    sed -i Makefile -e 's,LIBTCODDIR=.*,LIBTCODDIR=${libtcod},g' \
-                    -e 's,sdl-config,${lib.getDev SDL}/bin/sdl-config,g'
-    sed -i src/platform/tcod-platform.c -e "s,fonts/font,$out/share/brogue/fonts/font,g"
-    make clean
-    rm -rf src/libtcod*
-  '';
-
-  buildInputs = [
-    SDL
-    ncurses
-    libtcod
-  ];
-
-  desktopItem = makeDesktopItem {
-    name = "brogue";
-    desktopName = "Brogue";
-    genericName = "Roguelike";
-    comment = "Brave the Dungeons of Doom!";
-    icon = "brogue";
-    exec = "brogue";
-    categories = [
-      "Game"
-      "AdventureGame"
-    ];
-  };
-
-  installPhase = ''
-    install -m 555 -D bin/brogue $out/bin/brogue
-    install -m 444 -D ${finalAttrs.desktopItem}/share/applications/brogue.desktop $out/share/applications/brogue.desktop
-    install -m 444 -D bin/brogue-icon.png $out/share/icons/hicolor/256x256/apps/brogue.png
-    mkdir -p $out/share/brogue
-    cp -r bin/fonts $out/share/brogue/
-  '';
-
-  # fix crash; shouldn’t be a security risk because it’s an offline game
-  hardeningDisable = [
-    "stackprotector"
-    "fortify"
-  ];
-
-  meta = with lib; {
-    description = "Roguelike game";
-    mainProgram = "brogue";
-    homepage = "https://sites.google.com/site/broguegame/";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [
-      fgaz
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ad9acd072e8f..46c8afaea89e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -555,6 +555,7 @@ mapAliases {
   brasero-original = lib.warnOnInstantiate "Use 'brasero-unwrapped' instead of 'brasero-original'" brasero-unwrapped; # Added 2024-09-29
   breath-theme = throw "'breath-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   bridgand = throw "'brigand' has been removed due to being unmaintained"; # Added 2025-04-30
+  brogue = lib.warnOnInstantiate "Use 'brogue-ce' instead of 'brogue' for updated releases" brogue-ce; # Added 2025-10-04
   bs-platform = throw "'bs-platform' was removed as it was broken, development ended and 'melange' has superseded it"; # Added 2024-07-29
   buf-language-server = throw "'buf-language-server' was removed as its development has moved to the 'buf' package"; # Added 2024-11-15
 
