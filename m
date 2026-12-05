From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yapesdl: add desktop entry and darwin app bundle
Date: Sat, 05 Dec 2026 08:15:55 +0000
Message-ID: <597841.patch.0d4e0c0845a2@nixpkgs.nixlore.dev>
In-Reply-To: <597841@nixpkgs.nixlore.dev>
References: <597841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597841/commits/0d4e0c0845a2ed83b105b2de9b087f552e729f1b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ya/yapesdl/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/by-name/ya/yapesdl/package.nix b/pkgs/by-name/ya/yapesdl/package.nix
index bdbc454d3e33..5668a3a84edf 100644
--- a/pkgs/by-name/ya/yapesdl/package.nix
+++ b/pkgs/by-name/ya/yapesdl/package.nix
@@ -1,7 +1,10 @@
 {
   lib,
   SDL2,
+  copyDesktopItems,
+  desktopToDarwinBundle,
   fetchFromGitHub,
+  makeDesktopItem,
   pkg-config,
   stdenv,
 }:
@@ -25,7 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     SDL2
+    copyDesktopItems
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
   ];
 
   buildInputs = [
@@ -45,9 +52,35 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     install -Dm755 yapesdl -t ''${!outputBin}/bin/
     install -Dm755 README.SDL -t ''${!outputDoc}/share/doc/yapesdl/
+
+    icons=plus4.xcassets/MacAppIcon.appiconset
+    for size in 16 32 128 512; do
+      install -Dm644 $icons/icon_''${size}x''${size}.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/yapesdl.png
+    done
+    install -Dm644 $icons/icon_256.png $out/share/icons/hicolor/256x256/apps/yapesdl.png
+    for size in 16 32 128 256 512; do
+      install -Dm644 $icons/icon_''${size}x''${size}@2x.png \
+        $out/share/icons/hicolor/''${size}x''${size}@2/apps/yapesdl.png
+    done
+
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "yapesdl";
+      exec = "yapesdl";
+      icon = "yapesdl";
+      desktopName = "YapeSDL";
+      comment = "Commodore 64 and 264 family emulator";
+      categories = [
+        "Game"
+        "Emulator"
+      ];
+    })
+  ];
+
   meta = {
     homepage = "http://yape.plus4.net/";
     description = "Multiplatform Commodore 64 and 264 family emulator";
