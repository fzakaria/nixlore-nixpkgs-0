From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tango-icon-theme: enable strictDeps and structuredAttrs
Date: Sun, 31 May 2026 11:00:06 +0000
Message-ID: <526292.patch.2a9b20e0d3b1@nixpkgs.nixlore.dev>
In-Reply-To: <526292@nixpkgs.nixlore.dev>
References: <526292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526292/commits/2a9b20e0d3b15b074a1df80dfad1d2c98622c192
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-icon-theme/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/tango-icon-theme/package.nix b/pkgs/by-name/ta/tango-icon-theme/package.nix
index 907e09194c36..4e430bcbd5a7 100644
--- a/pkgs/by-name/ta/tango-icon-theme/package.nix
+++ b/pkgs/by-name/ta/tango-icon-theme/package.nix
@@ -23,22 +23,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./rsvg-convert.patch ];
 
-  nativeBuildInputs = [
+  depsBuildBuild = [
     pkg-config
+  ];
+
+  nativeBuildInputs = [
     intltool
     gtk3
-  ];
-  buildInputs = [
-    iconnamingutils
-    imagemagick
     librsvg
+    imagemagick
+    iconnamingutils
+    gnome-icon-theme
+    hicolor-icon-theme
   ];
+
   propagatedBuildInputs = [
     gnome-icon-theme
     hicolor-icon-theme
   ];
   # still missing parent icon themes: cristalsvg
 
+  strictDeps = true;
+
   dontDropIconThemeCache = true;
 
   configureFlags = [ "--enable-png-creation" ];
@@ -47,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-update-icon-cache $out/share/icons/Tango
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Basic set of icons";
     homepage = "https://tango.freedesktop.org/Tango_Icon_Library";
