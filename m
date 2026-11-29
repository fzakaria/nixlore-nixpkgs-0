From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alcom: enable darwin build
Date: Sun, 29 Nov 2026 02:40:20 +0000
Message-ID: <594851.patch.21113fb03c2d@nixpkgs.nixlore.dev>
In-Reply-To: <594851@nixpkgs.nixlore.dev>
References: <594851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594851/commits/21113fb03c2df9c586df3d48bd7e920d07e77763
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86bf76578e2e2febbd8798837d7c86e861ec1760)
---
 pkgs/by-name/al/alcom/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index 92fe61c8afb1..c1feb7901685 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -34,10 +34,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cargo-about
     cargo-tauri.hook
+    makeBinaryWrapper
     nodejs
     npmHooks.npmConfigHook
-    wrapGAppsHook4
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -47,7 +50,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
     libsoup_3
-    makeBinaryWrapper
     webkitgtk_4_1
   ];
 
@@ -55,12 +57,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = [ "no-self-updater" ];
   buildAndTestSubdir = subdir;
 
-  postInstall = ''
-    install -Dm644 ${subdir}/icons/icon.png $out/share/icons/hicolor/512x512/apps/ALCOM.png
-    for size in 32x32 64x64 128x128 128x128@2x; do
-      install -Dm644 ${subdir}/icons/$size.png $out/share/icons/hicolor/''${size%x}/apps/ALCOM.png
-    done
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 ${subdir}/icons/icon.png $out/share/icons/hicolor/512x512/apps/ALCOM.png
+      for size in 32x32 64x64 128x128 128x128@2x; do
+        install -Dm644 ${subdir}/icons/$size.png $out/share/icons/hicolor/''${size%x}/apps/ALCOM.png
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      makeWrapper $out/Applications/ALCOM.app/Contents/MacOS/ALCOM $out/bin/ALCOM
+    '';
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
@@ -85,7 +91,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Scrumplex
       ImSapphire
     ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "ALCOM";
   };
 })
