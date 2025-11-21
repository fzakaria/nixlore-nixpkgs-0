From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] frotz: drop macOS patch
Date: Fri, 21 Nov 2025 19:42:36 +0000
Message-ID: <463841.patch.fb8537000fe6@nixpkgs.nixlore.dev>
In-Reply-To: <463841@nixpkgs.nixlore.dev>
References: <463841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463841/commits/fb8537000fe6c9a44e70992b1594ed34e5dabe74
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/fr/frotz/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fr/frotz/package.nix b/pkgs/by-name/fr/frotz/package.nix
index 2d16d7daa42b..20f823d9c128 100644
--- a/pkgs/by-name/fr/frotz/package.nix
+++ b/pkgs/by-name/fr/frotz/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   libao,
   libmodplug,
   libsamplerate,
@@ -41,12 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/macports/macports-ports/5c70d849addb2df2ea9ad2cc4fd4a15e5d4cc3a5/games/frotz/files/Makefile.patch";
-      extraPrefix = "";
-      hash = "sha256-ydIA1Td1ufp4y4Qfm5ijg9AY8z7cQ8BiX9hQz8gkKZY=";
-    })
-
     # https://gitlab.com/DavidGriffith/frotz/-/merge_requests/226
     ./0001-Fix-SDL_SOUND_CFLAGS-usage.patch
   ];
@@ -78,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
       ]
   );
 
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "HOMEBREW_PREFIX=/var/empty"
+  ];
+  preConfigure = ''
+    makeFlagsArray+=(CURSES_CONFIG="$PKG_CONFIG ncurses")
+  '';
+
   buildFlags = [ frontend ];
   installTargets = if frontend == "ncurses" then "install-frotz" else "install-${frontend}";
 
