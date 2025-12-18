From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-hookshot: fix build
Date: Thu, 18 Dec 2025 12:28:13 +0000
Message-ID: <472002.patch.249d5b394c79@nixpkgs.nixlore.dev>
In-Reply-To: <472002@nixpkgs.nixlore.dev>
References: <472002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472002/commits/249d5b394c79bf822159918a9650f60ed7644641
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f86921ee3dba63c0a270017bebb73f1ef3b4737)
---
 pkgs/by-name/ma/matrix-hookshot/package.nix | 28 ++++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
index 5f2b7d7bbec2..e95d718a8806 100644
--- a/pkgs/by-name/ma/matrix-hookshot/package.nix
+++ b/pkgs/by-name/ma/matrix-hookshot/package.nix
@@ -6,7 +6,6 @@
   makeWrapper,
   matrix-sdk-crypto-nodejs,
   yarnConfigHook,
-  yarnInstallHook,
   cargo,
   rustPlatform,
   rustc,
@@ -43,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     yarnConfigHook
-    yarnInstallHook
     pkg-config
     cargo
     rustc
@@ -71,9 +69,31 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  installPhase = ''
+    runHook preInstall
+
+    rm -rf ./node_modules
+    yarn install --production --offline --force --ignore-engines --no-bin-links --frozen-lockfile
+
+    # Re-install matrix-sdk-crypto-nodejs
+    rm -rf node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+    cp -r ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs \
+      node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+    chmod -R a+rwx node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+
+    mkdir -p $out/lib/node_modules/matrix-hookshot/
+    mkdir $out/bin
+
+    mv ./lib/* $out/lib/node_modules/matrix-hookshot
+    mv ./public ./assets ./node_modules ./package.json $out/lib/node_modules/matrix-hookshot
+
+    runHook postInstall
+  '';
+
   postInstall = ''
-    makeWrapper '${lib.getExe nodejs}' "$out/bin/matrix-hookshot" --add-flags \
-        "$out/lib/node_modules/matrix-hookshot/lib/App/BridgeApp.js"
+    makeWrapper '${lib.getExe nodejs}' "$out/bin/matrix-hookshot" \
+      --set NODE_ENV "production" \
+      --add-flags "$out/lib/node_modules/matrix-hookshot/App/BridgeApp.js"
   '';
 
   passthru.updateScript = nix-update-script { };
