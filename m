From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] parula: build on darwin
Date: Mon, 30 Nov 2026 09:49:49 +0000
Message-ID: <595486.patch.ab179ba80d66@nixpkgs.nixlore.dev>
In-Reply-To: <595486@nixpkgs.nixlore.dev>
References: <595486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595486/commits/ab179ba80d666f70d0c3a2ffb21f488e3dd55b14
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/pa/parula/package.nix | 56 +++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pa/parula/package.nix b/pkgs/by-name/pa/parula/package.nix
index d18a96709974..926cb3948985 100644
--- a/pkgs/by-name/pa/parula/package.nix
+++ b/pkgs/by-name/pa/parula/package.nix
@@ -13,6 +13,9 @@
   copyDesktopItems,
   makeDesktopItem,
   perl,
+  darwin,
+  xcbuild,
+  cctools,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = ./yarn.lock;
-    hash = "sha256-S3C73Q4oMwYajif3rRdF6gbB8EkG882UsoTfdgwz1zM=";
+    hash =
+      if stdenv.hostPlatform.isDarwin then
+        "sha256-/7nQVltgbePsAjCXe8gdmjfATctFEDZLjLt4Se3Ny74="
+      else
+        "sha256-S3C73Q4oMwYajif3rRdF6gbB8EkG882UsoTfdgwz1zM=";
   };
 
   nativeBuildInputs = [
@@ -41,8 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
     writableTmpDirAsHomeHook
     python3
     makeWrapper
-    copyDesktopItems
     perl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools
+    xcbuild
+    darwin.autoSignDarwinBinariesHook
   ];
 
   postPatch = ''
@@ -84,12 +98,23 @@ stdenv.mkDerivation (finalAttrs: {
     export NODE_OPTIONS="--max-old-space-size=8192"
     npx electron-vite build
 
+    cp -r ${electron.dist} "$TMPDIR/electron-dist"
+    chmod -R u+w "$TMPDIR/electron-dist"
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      npm run icon:icns
+      find node_modules -path '*/prebuilds/linux-*' -exec rm -rf {} +
+    ''}
+
+    export CSC_IDENTITY_AUTO_DISCOVERY=false
     npx electron-builder \
-      --linux dir \
+      --dir \
+      -p never \
       -c.asar=true \
       -c.npmRebuild=false \
-      -c.electronDist="${electron.dist}" \
-      -c.electronVersion="${electron.version}"
+      -c.electronDist="$TMPDIR/electron-dist" \
+      -c.electronVersion="${electron.version}" \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "-c.mac.target=dir -c.mac.icon=build/icon.icns -c.mac.notarize=false"}
 
     popd
 
@@ -98,7 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     mkdir -p $out/share/parula
     cp -a desktop/dist/linux*-unpacked/resources/ $out/share/parula/
 
@@ -108,16 +134,22 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "$out/share/parula/resources/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
-    # Backward compatibility symlink for mustang
-    ln -s parula "$out/bin/mustang"
-
     install -Dm644 desktop/build/icon.png "$out/share/icons/hicolor/512x512/apps/parula.png"
     install -Dm644 app/frontend/asset/icon/general/logo-parula.svg "$out/share/icons/hicolor/scalable/apps/parula.svg"
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -r desktop/dist/mac*/Parula.app "$out/Applications/"
+
+    makeWrapper "$out/Applications/Parula.app/Contents/MacOS/Parula" "$out/bin/parula"
+  ''
+  + ''
+    # Backward compatibility symlink for mustang
+    ln -s parula "$out/bin/mustang"
     runHook postInstall
   '';
 
-  desktopItems = [
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
     (makeDesktopItem {
       name = "parula";
       desktopName = "Parula";
@@ -145,7 +177,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "parula";
     inherit (electron.meta) platforms;
     teams = with lib.teams; [ ngi ];
-    # Parula upstream supports Darwin, but packaging needs to be implemented in a followup PR
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
