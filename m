From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_026/100]_gnome-nibbles:_4.2.2_=E2=86=92_4.4.rc2?=
Date: Sat, 06 Sep 2025 17:34:50 +0000
Message-ID: <440720.patch.5a13683af3ad@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/5a13683af3ad6be67582941314d90548ab038c5d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-nibbles/-/compare/4.2.2...4.4.rc2

Changelog-Reviewed-By: Bobby Rong <rjl931189261@126.com>
Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/by-name/gn/gnome-nibbles/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-nibbles/package.nix b/pkgs/by-name/gn/gnome-nibbles/package.nix
index b82651f75462..4b03ef123bf7 100644
--- a/pkgs/by-name/gn/gnome-nibbles/package.nix
+++ b/pkgs/by-name/gn/gnome-nibbles/package.nix
@@ -14,7 +14,6 @@
   libxml2,
   libadwaita,
   libgee,
-  libgnome-games-support_2_0,
   meson,
   ninja,
   desktop-file-utils,
@@ -22,11 +21,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-nibbles";
-  version = "4.2.2";
+  version = "4.4.rc2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-nibbles/${lib.versions.majorMinor finalAttrs.version}/gnome-nibbles-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Pkofm68cV7joNd7fCGnjJy5lNKHdacTib64QxCAKrwA=";
+    hash = "sha256-WPPpaRsSZAiR/ORYtl1GpEXaLrhcctwTeXLDKviPg7Q=";
   };
 
   nativeBuildInputs = [
@@ -47,16 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     libadwaita
     libgee
-    libgnome-games-support_2_0
   ];
 
-  # The "we can link with libadwaita?" valac.links() check fails otherwise.
-  # Command line: `valac testfile.vala --pkg=libadwaita-1 --Xcc=-w --Xcc=-DVALA_STRICT_C` -> 1
-  # testfile.vala.c:50:46: error: passing argument 2 of 'adw_about_dialog_set_developers'
-  # from incompatible pointer type [-Wincompatible-pointer-types]
-  # 50 |         adw_about_dialog_set_developers (ad, s);
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
   passthru = {
     updateScript = gnome.updateScript { packageName = "gnome-nibbles"; };
   };
