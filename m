From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ovito: move icon to spec-compliant location, resize
Date: Sat, 21 Mar 2026 03:05:04 +0000
Message-ID: <501830.patch.dedb7ef47c24@nixpkgs.nixlore.dev>
In-Reply-To: <501830@nixpkgs.nixlore.dev>
References: <501830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501830/commits/dedb7ef47c2451727fe2d20628a772bc93df663d
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovito/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ov/ovito/package.nix b/pkgs/by-name/ov/ovito/package.nix
index 15c3dd93554d..29482befe143 100644
--- a/pkgs/by-name/ov/ovito/package.nix
+++ b/pkgs/by-name/ov/ovito/package.nix
@@ -15,6 +15,7 @@
   openssl,
   python3,
   qt6Packages,
+  imagemagick,
   copyDesktopItems,
   nix-update-script,
 }:
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     qt6Packages.wrapQtAppsHook
+    imagemagick
     copyDesktopItems
   ];
 
@@ -83,7 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
       };
     in
     ''
-      install -Dm644 ${icon} $out/share/pixmaps/ovito.png
+      mkdir -p $out/share/icons/hicolor/512x512/apps
+      magick ${icon} -resize 512x512 $out/share/icons/hicolor/512x512/apps/ovito.png
     '';
 
   passthru.updateScript = nix-update-script { };
