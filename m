From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbeaker-cli: trim install size significantly
Date: Sun, 30 Aug 2026 21:15:49 +0000
Message-ID: <558167.patch.f11d844894b1@nixpkgs.nixlore.dev>
In-Reply-To: <558167@nixpkgs.nixlore.dev>
References: <558167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558167/commits/f11d844894b1e9196ed8f3d9d68adcc5db11bf0e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Goes from 259MB to just about 6mb, lmao

NodeJS is a joke
---
 pkgs/by-name/gi/gitbeaker-cli/package.nix | 52 ++++++++++++++++-------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gi/gitbeaker-cli/package.nix b/pkgs/by-name/gi/gitbeaker-cli/package.nix
index e95875965083..2fc7ec894a8d 100644
--- a/pkgs/by-name/gi/gitbeaker-cli/package.nix
+++ b/pkgs/by-name/gi/gitbeaker-cli/package.nix
@@ -6,8 +6,9 @@
   gnutar,
   makeBinaryWrapper,
   yarn-berry_4,
+  nodejsInstallManuals,
+  nodejsInstallExecutables,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitbeaker-cli";
   version = "43.8.0";
@@ -25,12 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
     ./yarn-4.14-support.patch
   ];
 
+  # Set for the `nodejsInstall` hooks
+  npmWorkspace = "@gitbeaker/cli";
+
   nativeBuildInputs = [
     nodejs
     yarn-berry_4.yarnBerryConfigHook
     yarn-berry_4
     makeBinaryWrapper
     gnutar
+    nodejsInstallManuals
+    nodejsInstallExecutables
   ];
 
   missingHashes = ./missing-hashes.json;
@@ -52,25 +58,39 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/bin
-    mkdir -p $out/lib
-    cp -r packages $out/lib/packages
-    cp -r node_modules/ $out/lib/node_modules
-    # Remove dev dependencies
-    rm -rf $out/lib/node_modules/{.bin,tsup,typescript,@auto-it,@codecov,@swc,#types,@typescript-eslint,jest*,nx,prettier*,eslint*}
+    mkdir -p $out/lib/node_modules/@gitbeaker/cli
+    export yarnTmpDir=$(mktemp -d)
+    export yarnPack=$yarnTmpDir/yarn-pack.tgz
+    export packageRoot=$out/lib/node_modules/@gitbeaker
+    export nodeModPath=$out/lib/node_modules/@gitbeaker/cli/node_modules
+
+    # Basically yarnInstallHook
+    pushd packages
+    cp -r ./* "$packageRoot"/
+    pushd cli
+    nodejsInstallExecutables ./package.json
+    nodejsInstallManuals ./package.json
+    popd
+    popd
+    yarn workspaces focus --production @gitbeaker/cli
+    find node_modules -maxdepth 1 -type d -empty -delete
+    rm -rf node_modules/.bin
+    cp -r ./node_modules $nodeModPath
+    pushd $packageRoot
+    ln -s $nodeModPath core/node_modules
+    ln -s $nodeModPath requester-utils/node_modules
+    ln -s $nodeModPath rest/node_modules
+    popd
+    unlink $nodeModPath/@gitbeaker/cli
+    unlink $nodeModPath/@gitbeaker/core
+    unlink $nodeModPath/@gitbeaker/requester-utils
+    unlink $nodeModPath/@gitbeaker/rest
+    rm -rrf $nodeModPath/@gitbeaker
+    ln -s $packageRoot $nodeModPath
 
     runHook postInstall
   '';
 
-  postFixup = ''
-    chmod +x $out/lib/node_modules/@gitbeaker/cli/dist/index.mjs
-    patchShebangs $out/lib/node_modules/@gitbeaker/cli/dist/index.mjs
-
-    makeWrapper $out/lib/node_modules/@gitbeaker/cli/dist/index.mjs $out/bin/gb \
-      --prefix PATH : ${lib.makeBinPath [ nodejs ]}
-
-    ln -s $out/bin/gb $out/bin/gitbeaker
-  '';
-
   passthru.updateScript = ./update.sh;
 
   meta = {
