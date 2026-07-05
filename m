From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: move derivation attributes out of passthru
Date: Sun, 05 Jul 2026 18:18:55 +0000
Message-ID: <538743.patch.5c4622e44965@nixpkgs.nixlore.dev>
In-Reply-To: <538743@nixpkgs.nixlore.dev>
References: <538743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538743/commits/5c4622e44965c4dfbb0b0e2c6648ddbc83c7a578
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Referncing attrisbutes in passthru defeats the purpose of passthru. Move
those attributes to the derivation to simplify.

Note that this does change the derivation hash, as previously these
attributes were not part of the derivation itself.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/im/immich/package.nix | 102 ++++++++++++++---------------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index b39e88a2eab5..60098416dcfb 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -197,8 +197,8 @@ stdenv.mkDerivation (finalAttrs: {
     \) -exec rm -r {} +
 
     mkdir -p "$packageOut/build/plugins"
-    ln -s '${finalAttrs.passthru.plugin-core}' "$packageOut/build/plugins/immich-plugin-core"
-    ln -s '${finalAttrs.passthru.web}' "$packageOut/build/www"
+    ln -s '${finalAttrs.plugin-core}' "$packageOut/build/plugins/immich-plugin-core"
+    ln -s '${finalAttrs.web}' "$packageOut/build/www"
     ln -s '${geodata}' "$packageOut/build/geodata"
 
     echo '${builtins.toJSON buildLock}' > "$packageOut/build/build-lock.json"
@@ -222,72 +222,72 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru = {
-    tests = {
-      inherit (nixosTests) immich immich-vectorchord-reindex;
-    };
+  plugin-core = stdenv.mkDerivation {
+    pname = "immich-plugin-core";
+    inherit (finalAttrs) version src pnpmDeps;
 
-    machine-learning = immich-machine-learning.override {
-      immich = finalAttrs.finalPackage;
-    };
+    nativeBuildInputs = [
+      binaryen
+      extism-js
+      nodejs
+      pnpmConfigHook
+      pnpm
+    ];
 
-    plugin-core = stdenv.mkDerivation {
-      pname = "immich-plugin-core";
-      inherit (finalAttrs) version src pnpmDeps;
+    buildPhase = ''
+      runHook preBuild
 
-      nativeBuildInputs = [
-        binaryen
-        extism-js
-        nodejs
-        pnpmConfigHook
-        pnpm
-      ];
+      pnpm --filter @immich/plugin-core... build
 
-      buildPhase = ''
-        runHook preBuild
+      runHook postBuild
+    '';
 
-        pnpm --filter @immich/plugin-core... build
+    installPhase = ''
+      runHook preInstall
 
-        runHook postBuild
-      '';
+      cd packages/plugin-core
+      mkdir $out
+      cp -r dist manifest.json $out
 
-      installPhase = ''
-        runHook preInstall
+      runHook postInstall
+    '';
+  };
 
-        cd packages/plugin-core
-        mkdir $out
-        cp -r dist manifest.json $out
+  web = stdenv.mkDerivation {
+    pname = "immich-web";
+    inherit (finalAttrs) version src pnpmDeps;
 
-        runHook postInstall
-      '';
-    };
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm
+    ];
 
-    web = stdenv.mkDerivation {
-      pname = "immich-web";
-      inherit (finalAttrs) version src pnpmDeps;
+    buildPhase = ''
+      runHook preBuild
 
-      nativeBuildInputs = [
-        nodejs
-        pnpmConfigHook
-        pnpm
-      ];
+      pnpm --filter immich-web... build
 
-      buildPhase = ''
-        runHook preBuild
+      runHook postBuild
+    '';
 
-        pnpm --filter immich-web... build
+    installPhase = ''
+      runHook preInstall
 
-        runHook postBuild
-      '';
+      cd web
+      cp -r build $out
 
-      installPhase = ''
-        runHook preInstall
+      runHook postInstall
+    '';
+  };
 
-        cd web
-        cp -r build $out
+  passthru = {
+    tests = {
+      inherit (nixosTests) immich immich-vectorchord-reindex;
+    };
 
-        runHook postInstall
-      '';
+    machine-learning = immich-machine-learning.override {
+      immich = finalAttrs.finalPackage;
     };
 
     inherit
