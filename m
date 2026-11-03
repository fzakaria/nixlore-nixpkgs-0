From: "V3RM1N" <mail@v3rm1n.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stoat-desktop: fix darwin build
Date: Tue, 03 Nov 2026 16:36:28 +0000
Message-ID: <582744.patch.b021373c56c8@nixpkgs.nixlore.dev>
In-Reply-To: <582744@nixpkgs.nixlore.dev>
References: <582744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582744/commits/b021373c56c85210fc26b53965d058adb938a50d
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6bc205ac9e1222d964ae6af7bb8df64d08a2d26)
---
 pkgs/by-name/st/stoat-desktop/package.nix | 40 +++++++++++++++++------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index 50591d25f553..8127ced50379 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   makeDesktopItem,
-  desktopToDarwinBundle,
+  darwin,
   pnpmConfigHook,
   makeWrapper,
   removeReferencesTo,
@@ -12,6 +12,8 @@
   pnpm_11,
   nodejs,
   electron_43,
+  resvg,
+  libicns,
   zip,
   nix-update-script,
 }:
@@ -34,6 +36,21 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Disable auto-updates
     sed -i '/updateElectronApp([^)]*)/d' src/main.ts
+
+    # `@electron/fuses` tries to run `codesign` and fails, ad-hoc signing is
+    # done by autoSignDarwinBinariesHook instead
+    substituteInPlace forge.config.ts \
+      --replace-fail "version: FuseVersion.V1," "version: FuseVersion.V1, resetAdHocDarwinSignature: false,"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Compiling the Icon Composer bundle needs actool from Xcode 26, which is
+    # unavailable in the sandbox. @electron/packager falls back to the icns
+    # variant of the same basename, so render one from the svg instead.
+    for size in 16 32 128 256 512; do
+      resvg --width "$size" --height "$size" assets/desktop/icon.svg "icon-$size.png"
+    done
+    png2icns assets/desktop/icon.icns icon-*.png
+    rm -r assets/desktop/icon.icon icon-*.png
   '';
 
   strictDeps = true;
@@ -44,13 +61,17 @@ stdenv.mkDerivation (finalAttrs: {
     pnpmConfigHook
     removeReferencesTo
     makeWrapper
-    copyDesktopItems
     nodejs
     pnpm_11
     zip
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    copyDesktopItems
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    desktopToDarwinBundle
+    darwin.autoSignDarwinBinariesHook
+    resvg
+    libicns
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -103,11 +124,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = lib.concatStringsSep "\n" [
     "runHook preInstall"
-    # Make freedesktop stuff, then the convert hook should make them for Darwin
-    ''
-      install -Dm444 "assets/desktop/icon.svg" "$out/share/icons/hicolor/scalable/apps/stoat-desktop.svg"
-    ''
     (lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm444 "assets/desktop/icon.svg" "$out/share/icons/hicolor/scalable/apps/stoat-desktop.svg"
+
       # remove references to nodejs
       find out/*/resources/app/node_modules -type f -executable -exec remove-references-to -t ${nodejs} '{}' \;
 
@@ -121,8 +140,9 @@ stdenv.mkDerivation (finalAttrs: {
         --inherit-argv0
     '')
     (lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p "$out/Applications"
-      cp -r out/*/Stoat.app
+      # electron-forge already produces a complete application bundle
+      mkdir -p "$out/Applications" "$out/bin"
+      cp -r out/*/Stoat.app "$out/Applications/"
 
       makeWrapper "$out/Applications/Stoat.app/Contents/MacOS/stoat-desktop" "$out/bin/stoat-desktop" \
         --set ELECTRON_FORCE_IS_PACKAGED 1 \
@@ -158,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
       v3rm1n0
       RossSmyth
     ];
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "stoat-desktop";
   };
 })
