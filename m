From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbill: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 09:14:50 +0000
Message-ID: <494655.patch.5c843161c213@nixpkgs.nixlore.dev>
In-Reply-To: <494655@nixpkgs.nixlore.dev>
References: <494655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494655/commits/5c843161c21351e60d40c437c1074ba387d8a8b0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbill/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
index a8c1ba2c4aa2..3fcc5d1fa096 100644
--- a/pkgs/by-name/xb/xbill/package.nix
+++ b/pkgs/by-name/xb/xbill/package.nix
@@ -10,6 +10,7 @@
   libxpm,
   libxt,
   motif,
+  imagemagick,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook # Fix configure script that fails basic compilation check
     copyDesktopItems
+    imagemagick
   ];
 
   buildInputs = [
@@ -65,7 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = "-B";
 
   postInstall = ''
-    install -Dm644 pixmaps/icon.xpm $out/share/pixmaps/xbill.xpm
+    mkdir -p $out/share/icons/hicolor/48x48/apps
+    magick pixmaps/icon.xpm -resize 48x48 $out/share/icons/hicolor/48x48/apps/xbill.png
   '';
 
   doInstallCheck = true;
