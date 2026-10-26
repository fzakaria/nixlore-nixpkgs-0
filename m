From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alcom: enable darwin build
Date: Mon, 26 Oct 2026 01:58:22 +0000
Message-ID: <579048.patch.86bf76578e2e@nixpkgs.nixlore.dev>
In-Reply-To: <579048@nixpkgs.nixlore.dev>
References: <579048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579048/commits/86bf76578e2e2febbd8798837d7c86e861ec1760
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcom/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index 0bba99f70f15..ee3a4277d9ef 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -32,10 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
@@ -44,7 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
     libsoup_3
-    makeBinaryWrapper
     webkitgtk_4_1
   ];
 
@@ -52,12 +54,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
@@ -75,7 +81,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Scrumplex
       ImSapphire
     ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "ALCOM";
   };
 })
