From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] element-desktop: fix missing app icon
Date: Sat, 27 Sep 2025 00:39:25 +0000
Message-ID: <446488.patch.676a86314e32@nixpkgs.nixlore.dev>
In-Reply-To: <446488@nixpkgs.nixlore.dev>
References: <446488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446488/commits/676a86314e322ff81e01d89e0133540e2f833b5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Element Desktop switched to generation of icons
with electron-builder, and no longer generates the
icons with different resolutions. This commit simply
copies the app icon into the outpath.

(cherry picked from commit 683abeec2529b2ac7658778ff51fd2d4a3ef1cda)
---
 pkgs/by-name/el/element-desktop/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index b20c6cf01126..bf4a699254f6 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -7,7 +7,7 @@
   yarn,
   nodejs,
   jq,
-  electron_37,
+  electron_38,
   element-web,
   sqlcipher,
   callPackage,
@@ -22,7 +22,7 @@ let
   pinData = import ./element-desktop-pin.nix;
   inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
   executableName = "element-desktop";
-  electron = electron_37;
+  electron = electron_38;
   keytar = callPackage ./keytar {
     inherit electron;
   };
@@ -111,11 +111,9 @@ stdenv.mkDerivation (
       cp $out/share/element/electron/lib/i18n/strings/en_EN.json $out/share/element/electron/lib/i18n/strings/en-us.json
       ln -s $out/share/element/electron/lib/i18n/strings/en{-us,}.json
 
-      # icons
-      for icon in $out/share/element/electron/build/icons/*.png; do
-        mkdir -p "$out/share/icons/hicolor/$(basename $icon .png)/apps"
-        ln -s "$icon" "$out/share/icons/hicolor/$(basename $icon .png)/apps/element.png"
-      done
+      # icon
+      mkdir -p "$out/share/icons/hicolor/icon/apps"
+      ln -s "$out/share/element/electron/build/icon.png" "$out/share/icons/hicolor/icon/apps/element.png"
 
       # desktop item
       mkdir -p "$out/share"
