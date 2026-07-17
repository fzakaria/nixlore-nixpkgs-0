From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packetry: add desktop entry and icon
Date: Fri, 17 Jul 2026 18:31:04 +0000
Message-ID: <543016.patch.8e5b21a402f8@nixpkgs.nixlore.dev>
In-Reply-To: <543016@nixpkgs.nixlore.dev>
References: <543016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543016/commits/8e5b21a402f802df5b72bacf3da4f6f6ddb35ddd
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packetry/package.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
index a66f9d169798..a58af37bc1d7 100644
--- a/pkgs/by-name/pa/packetry/package.nix
+++ b/pkgs/by-name/pa/packetry/package.nix
@@ -1,12 +1,16 @@
 {
   fetchFromGitHub,
   lib,
+  stdenv,
   rustPlatform,
   gtk4,
   pkg-config,
   pango,
   wrapGAppsHook4,
   versionCheckHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  desktopToDarwinBundle,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,7 +29,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook4
-  ];
+    copyDesktopItems
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
   buildInputs = [
     gtk4
@@ -41,9 +47,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "packetry";
+      desktopName = "Packetry";
+      comment = finalAttrs.meta.description;
+      exec = "packetry";
+      icon = "packetry";
+      categories = [ "Utility" ];
+    })
+  ];
+
   # packetry-cli is only necessary on windows https://github.com/greatscottgadgets/packetry/pull/154
   postInstall = ''
     rm $out/bin/packetry-cli
+
+    install -Dm644 appimage/dist/icon.png \
+      $out/share/icons/hicolor/512x512/apps/packetry.png
   '';
 
   meta = {
