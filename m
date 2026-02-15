From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-directory-studio: move icon to spec-compliant location
Date: Sun, 15 Feb 2026 23:52:01 +0000
Message-ID: <490866.patch.4467a2111e59@nixpkgs.nixlore.dev>
In-Reply-To: <490866@nixpkgs.nixlore.dev>
References: <490866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490866/commits/4467a2111e59611e836eca028cd2865a624d1a75
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-directory-studio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apache-directory-studio/package.nix b/pkgs/by-name/ap/apache-directory-studio/package.nix
index 4f49cb7ddda0..ab19595bfce3 100644
--- a/pkgs/by-name/ap/apache-directory-studio/package.nix
+++ b/pkgs/by-name/ap/apache-directory-studio/package.nix
@@ -9,6 +9,7 @@
   glib,
   libsecret,
   webkitgtk_4_1,
+  imagemagick,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     autoPatchelfHook
+    imagemagick
   ];
 
   installPhase = ''
@@ -70,7 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
           ]
         } \
         --run "mkdir -p /tmp/SWT-GDBusServer"
-    install -D icon.xpm "$out/share/pixmaps/apache-directory-studio.xpm"
+    mkdir -p $out/share/icons/hicolor/48x48/apps
+    magick icon.xpm $out/share/icons/hicolor/48x48/apps/apache-directory-studio.png
     install -D -t "$out/share/applications" ${finalAttrs.desktopItem}/share/applications/*
   '';
 
