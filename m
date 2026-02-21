From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eclipse-mat: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 12:17:43 +0000
Message-ID: <492745.patch.eb3d1877fb8b@nixpkgs.nixlore.dev>
In-Reply-To: <492745@nixpkgs.nixlore.dev>
References: <492745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492745/commits/eb3d1877fb8bc2a49441fc52cd512aa44862300f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/eclipse-mat/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 1bd1223b828d..1b759d0a216b 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -87,9 +87,12 @@ stdenv.mkDerivation rec {
     # Create desktop item.
     mkdir -p $out/share/applications
     cp ${desktopItem}/share/applications/* $out/share/applications
-    mkdir -p $out/share/pixmaps
-    find $out/mat/plugins -name 'eclipse*.png' -type f -exec cp {} $out/share/pixmaps \;
-    mv $out/share/pixmaps/eclipse64.png $out/share/pixmaps/eclipse.png
+    iconDir=$(dirname $(ls $out/mat/plugins/*/eclipse64.png))
+    for x in 16 22 24 32 48 64 128 256 512 1024; do
+      install -Dm444 $iconDir/eclipse$x.png $out/share/icons/hicolor/''${x}x''${x}/apps/eclipse.png
+    done
+    install -Dm444 $iconDir/eclipse_lg.png $out/share/icons/hicolor/116x302/apps/eclipse_lg.png
+    install -Dm444 $iconDir/eclipse_lg@2x.png $out/share/icons/hicolor/232x604/apps/eclipse_lg.png
   '';
 
   nativeBuildInputs = [
