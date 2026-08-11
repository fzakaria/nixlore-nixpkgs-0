From: "Justin !" <just1602@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toppler: drop
Date: Tue, 11 Aug 2026 04:19:30 +0000
Message-ID: <551344.patch.8348017c6890@nixpkgs.nixlore.dev>
In-Reply-To: <551344@nixpkgs.nixlore.dev>
References: <551344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551344/commits/8348017c6890bf138adfa701c35bd10cdfc80e38
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit drop the `toppler` package since it relies on `gimp2`, which
had been removed, and will again be removed once the issue with `gimp3`
and darwin[^1] is fixed.

This is part of #410814

[^1]: https://github.com/NixOS/nixpkgs/issues/411189
---
 pkgs/by-name/to/toppler/gcc14.patch | 85 ---------------------------
 pkgs/by-name/to/toppler/package.nix | 91 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 1 insertion(+), 176 deletions(-)
 delete mode 100644 pkgs/by-name/to/toppler/gcc14.patch
 delete mode 100644 pkgs/by-name/to/toppler/package.nix

diff --git a/pkgs/by-name/to/toppler/gcc14.patch b/pkgs/by-name/to/toppler/gcc14.patch
deleted file mode 100644
index 9582fe694bb0..000000000000
--- a/pkgs/by-name/to/toppler/gcc14.patch
+++ /dev/null
@@ -1,85 +0,0 @@
-diff --git a/Makefile b/Makefile
-index a6a140f..fb9a8b9 100644
---- a/Makefile
-+++ b/Makefile
-@@ -518,7 +518,7 @@ src/po/%.po: _build/toppler.pot
- # TODO dist and windist..
- 
- .PHONY: install
--install: toppler.dat toppler $(TRANSLATIONFILES_INST)
-+install: toppler $(TRANSLATIONFILES_INST)
- 	$(INSTALL) -m755 -d $(DESTDIR)$(PKGDATADIR)
- 	$(INSTALL) -m755 -d $(DESTDIR)$(BINDIR)
- 	$(INSTALL) -m755 -d $(DESTDIR)$(MANDIR)/man6
-diff --git a/src/decl.cc b/src/decl.cc
-index f80f83e..8a7bbd9 100644
---- a/src/decl.cc
-+++ b/src/decl.cc
-@@ -22,6 +22,7 @@
- #include <SDL.h>
- 
- #include <cstdlib>
-+#include <algorithm>
- #include <cstring>
- #include <sys/stat.h>
- #include <unistd.h>
-diff --git a/src/keyb.cc b/src/keyb.cc
-index c3c13df..7d37847 100644
---- a/src/keyb.cc
-+++ b/src/keyb.cc
-@@ -156,7 +156,7 @@ static void handleEvents(void) {
-       mouse_button = e.button.button;
-       break;
-     case SDL_QUIT:
--      fprintf(stderr, _("Wheee!!\n").c_str());
-+      fprintf(stderr, "%s", _("Wheee!!\n").c_str());
-       exit(0);
-       break;
- 
-diff --git a/src/level.cc b/src/level.cc
-index e1e2bb8..ac2faf3 100644
---- a/src/level.cc
-+++ b/src/level.cc
-@@ -27,6 +27,7 @@
- #endif
- 
- #include "decl.h"
-+#include <algorithm>
- 
- #ifdef _WIN32
- #include <direct.h>
-diff --git a/src/main.cc b/src/main.cc
-index 522d041..ffc8e40 100644
---- a/src/main.cc
-+++ b/src/main.cc
-@@ -46,7 +46,7 @@ static bool parse_arguments(int argc, char *argv[]) {
-       if (parm >= '0' && parm <= '9') {
-         printf(_("Debug level is now %c.\n").c_str(), parm);
-         config.debug_level(parm - '0');
--      } else printf(_("Illegal debug level value, using default.\n").c_str());
-+      } else printf("%s", _("Illegal debug level value, using default.\n").c_str());
-     } else {
-       printhelp();
-       return false;
-@@ -110,7 +110,7 @@ int main(int argc, char *argv[]) {
-     atexit(QuitFunction);
-     srand(time(0));
-     startgame();
--    printf(_("Thanks for playing!\n").c_str());
-+    printf("%s", _("Thanks for playing!\n").c_str());
-     SDL_ShowCursor(mouse);
-     SDL_Quit();
-   }
-diff --git a/src/screen.cc b/src/screen.cc
-index eb18543..ce23571 100644
---- a/src/screen.cc
-+++ b/src/screen.cc
-@@ -30,6 +30,8 @@
- #include "keyb.h"
- #include "configuration.h"
- 
-+#include <algorithm>
-+
- static SDL_Surface *display = nullptr;
- static SDL_Window *sdlWindow = nullptr;
- static SDL_Renderer *sdlRenderer = nullptr;
diff --git a/pkgs/by-name/to/toppler/package.nix b/pkgs/by-name/to/toppler/package.nix
deleted file mode 100644
index c8db49d899f8..000000000000
--- a/pkgs/by-name/to/toppler/package.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  nix-update-script,
-  writableTmpDirAsHomeHook,
-
-  buildPackages,
-  pkg-config,
-  gettext,
-  povray,
-  imagemagick,
-  gimp2,
-
-  sdl2-compat,
-  SDL2_mixer,
-  SDL2_image,
-  libpng,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "toppler";
-  version = "1.3";
-
-  src = fetchFromGitLab {
-    owner = "roever";
-    repo = "toppler";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ecEaELu52Nmov/BD9VzcUw6wyWeHJcsKQkEzTnaW330=";
-  };
-
-  strictDeps = true;
-  enableParallelBuilding = true;
-
-  depsBuildBuild = [
-    buildPackages.stdenv.cc
-    pkg-config
-    sdl2-compat
-    SDL2_image
-    libpng
-    zlib
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    povray
-    imagemagick
-    gimp2
-    # GIMP needs a writable home
-    writableTmpDirAsHomeHook
-  ];
-
-  buildInputs = [
-    sdl2-compat
-    SDL2_mixer
-    zlib
-  ];
-
-  patches = [
-    # Based on https://gitlab.com/roever/toppler/-/merge_requests/3
-    ./gcc14.patch
-  ];
-
-  makeFlags = [
-    "CXX_NATIVE=$(CXX_FOR_BUILD)"
-    "PKG_CONFIG_NATIVE=$(PKG_CONFIG_FOR_BUILD)"
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  preBuild = ''
-    # The `$` is escaped in `makeFlags` so using it for these parameters results in infinite recursion
-    makeFlagsArray+=(CXX=$CXX PKG_CONFIG=$PKG_CONFIG);
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Jump and run game, reimplementation of Tower Toppler/Nebulus";
-    homepage = "https://gitlab.com/roever/toppler";
-    license = with lib.licenses; [
-      gpl2Plus
-      # Makefile
-      gpl3Plus
-    ];
-    maintainers = with lib.maintainers; [ fgaz ];
-    platforms = lib.platforms.all;
-    mainProgram = "toppler";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 779d828ae3bb..d1d05e563244 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2420,6 +2420,7 @@ mapAliases {
   tokyonight-gtk-theme = throw "'tokyonight-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   tomcat_connectors = throw "'tomcat_connectors' has been renamed to/replaced by 'apacheHttpdPackages.mod_jk'"; # Converted to throw 2025-10-27
   tooling-language-server = deputy; # Added 2025-06-22
+  toppler = throw "'toppler' has been removed because it was unmaintained upstream and depended on 'gimp2', which is deprecated and relies on GTK 2."; # Added 2026-08-10
   tor-browser-bundle-bin = throw "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2025-10-27
   tora = throw "'tora' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   torrent7z = throw "torrent7z is unmaintained and used a p7zip version from 2009. Consider using p7zip with the arguments to remove entropy instead"; # added 2026-05-09
