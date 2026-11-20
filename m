From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openomf: modernize
Date: Fri, 20 Nov 2026 21:50:43 +0000
Message-ID: <591022.patch.96ba8f493599@nixpkgs.nixlore.dev>
In-Reply-To: <591022@nixpkgs.nixlore.dev>
References: <591022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591022/commits/96ba8f493599b93077e16224f233a5f53f548f1f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openomf/package.nix | 30 +++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/openomf/package.nix b/pkgs/by-name/op/openomf/package.nix
index d34dcf1b603a..427ba76e0fe3 100644
--- a/pkgs/by-name/op/openomf/package.nix
+++ b/pkgs/by-name/op/openomf/package.nix
@@ -1,24 +1,23 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   fetchurl,
+  fetchFromGitHub,
+  SDL2,
+  SDL2_mixer,
   cmake,
-  argtable,
   enet,
   libconfuse,
-  libnatpmp,
   libepoxy,
+  libnatpmp,
   libpng,
   libxmp,
   miniupnpc,
+  nix-update-script,
   opusfile,
-  SDL2,
-  SDL2_mixer,
   unzip,
-  zlib,
-  nix-update-script,
   versionCheckHook,
+  zlib,
 }:
 
 let
@@ -70,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    argtable
     enet
     libconfuse
     libepoxy
@@ -85,14 +83,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    mkdir -p $out/share/icons/hicolor/256x256/apps
-
     unzip -j ${assets} -d $out/share/games/openomf/resources
 
     unzip ${musicRemixes} -d $out/share/games/openomf/mods
 
-    unzip -p ${icons} omf-logo/omf-256x256.png > $out/share/icons/hicolor/256x256/apps/org.openomf.OpenOMF.png
-    install -Dm644 $src/resources/flatpak/org.openomf.OpenOMF.desktop $out/share/applications/org.openomf.OpenOMF.desktop
+    unzip -j ${icons} -d icons
+    for size in 48 64 128 256; do
+      install -Dm644 icons/omf-''${size}x''${size}.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/org.openomf.OpenOMF.png
+    done
+
+    install -Dm644 $src/resources/flatpak/org.openomf.OpenOMF.desktop -t $out/share/applications
+    install -Dm644 $src/resources/flatpak/org.openomf.OpenOMF.metainfo.xml -t $out/share/metainfo
   '';
 
   doInstallCheck = true;
@@ -120,10 +122,10 @@ stdenv.mkDerivation (finalAttrs: {
         3. SDL's preference path, ~/.local/share/OpenOMF/mods
     '';
     homepage = "https://www.openomf.org";
-    changelog = "https://github.com/omf2097/openomf/releases/tag/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/omf2097/openomf/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ keenanweaver ];
-    mainProgram = "openomf";
     platforms = lib.platforms.all;
+    mainProgram = "openomf";
   };
 })
