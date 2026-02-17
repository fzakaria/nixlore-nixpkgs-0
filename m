From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socalabs-sid: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 22:23:22 +0000
Message-ID: <491531.patch.8f40ad290758@nixpkgs.nixlore.dev>
In-Reply-To: <491531@nixpkgs.nixlore.dev>
References: <491531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491531/commits/8f40ad290758bde300832955835bc4c1569f858e
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socalabs-sid/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index 792b529a75b4..b25ab3d9cf24 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -7,6 +7,7 @@
   alsa-lib,
   copyDesktopItems,
   makeDesktopItem,
+  imagemagick,
   libxtst,
   libxrandr,
   libxinerama,
@@ -73,6 +74,7 @@ stdenv.mkDerivation {
     cmake
     pkg-config
     copyDesktopItems
+    imagemagick
     ninja
   ];
 
@@ -147,7 +149,8 @@ stdenv.mkDerivation {
 
     install -Dm755 SID_artefacts/Release/Standalone/SID $out/bin
 
-    install -Dm444 $src/plugin/Resources/icon.png $out/share/pixmaps/SID.png
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    magick $src/plugin/Resources/icon.png -resize 256x256 $out/share/icons/hicolor/256x256/apps/SID.png
 
     runHook postInstall
   '';
