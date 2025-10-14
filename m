From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome-themes-extra: drop gtk2
Date: Tue, 14 Oct 2025 22:53:09 +0000
Message-ID: <452092.patch.e25e6181a6b9@nixpkgs.nixlore.dev>
In-Reply-To: <452092@nixpkgs.nixlore.dev>
References: <452092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452092/commits/e25e6181a6b975a685758a70c84b4a25ab221066
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-themes-extra/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-themes-extra/package.nix b/pkgs/by-name/gn/gnome-themes-extra/package.nix
index 83e8fd201c0e..a29123777bef 100644
--- a/pkgs/by-name/gn/gnome-themes-extra/package.nix
+++ b/pkgs/by-name/gn/gnome-themes-extra/package.nix
@@ -10,7 +10,6 @@
   pkg-config,
   pango,
   atk,
-  gtk2,
   gdk-pixbuf,
   hicolor-icon-theme,
 }:
@@ -35,19 +34,24 @@ stdenv.mkDerivation rec {
     intltool
     gtk3
   ];
+
   buildInputs = [
     gtk3
     librsvg
     pango
     atk
-    gtk2
     gdk-pixbuf
   ];
+
   propagatedBuildInputs = [
     adwaita-icon-theme
     hicolor-icon-theme
   ];
 
+  configureFlags = [
+    (lib.enableFeature false "gtk2-engine")
+  ];
+
   dontDropIconThemeCache = true;
 
   postInstall = ''
