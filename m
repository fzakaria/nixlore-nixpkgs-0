From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] your_spotify: 1.16.0 -> 1.19.0
Date: Fri, 10 Apr 2026 20:05:08 +0000
Message-ID: <508734.patch.2ca0abd7eccc@nixpkgs.nixlore.dev>
In-Reply-To: <508734@nixpkgs.nixlore.dev>
References: <508734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508734/commits/2ca0abd7eccc13d25e8aa26a96e0148128c63c0e
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/your_spotify/client.nix  | 28 +++++++++------
 pkgs/by-name/yo/your_spotify/package.nix | 43 +++++++++++-------------
 2 files changed, 37 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/yo/your_spotify/client.nix b/pkgs/by-name/yo/your_spotify/client.nix
index afdad50b7409..900a50393558 100644
--- a/pkgs/by-name/yo/your_spotify/client.nix
+++ b/pkgs/by-name/yo/your_spotify/client.nix
@@ -3,33 +3,39 @@
   src,
   version,
   meta,
-  offlineCache,
+  pnpmDeps,
   apiEndpoint ? "http://localhost:3000",
-  yarnConfigHook,
-  yarnBuildHook,
+  pnpmConfigHook,
+  pnpm_9,
   nodejs,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "your_spotify_client";
-  inherit version src offlineCache;
+  inherit version src pnpmDeps;
 
   nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
+    pnpmConfigHook
+    pnpm_9
     nodejs
   ];
 
   API_ENDPOINT = "${apiEndpoint}";
-  preBuild = ''
+
+  buildPhase = ''
+    runHook preBuild
+
     pushd ./apps/client/
-  '';
-  postBuild = ''
+    pnpm run build
+
+    export NODE_ENV=production
     substituteInPlace scripts/run/variables.sh --replace-quiet '/app/apps/client/' "./"
     chmod +x ./scripts/run/variables.sh
     patchShebangs --build ./scripts/run/variables.sh
     ./scripts/run/variables.sh
     popd
+
+    runHook postBuild
   '';
 
   installPhase = ''
@@ -40,4 +46,4 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   inherit meta;
-})
+}
diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
index 7a15506a7728..6ff861fb86e2 100644
--- a/pkgs/by-name/yo/your_spotify/package.nix
+++ b/pkgs/by-name/yo/your_spotify/package.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_9,
   nodejs,
   makeWrapper,
   callPackage,
@@ -14,50 +14,47 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "your_spotify_server";
-  version = "1.16.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "Yooooomi";
     repo = "your_spotify";
     tag = finalAttrs.version;
-    hash = "sha256-eVKBrYE6U80G1SS/7nIl4fZb2BELb9lQizKcdcEIJIM=";
+    hash = "sha256-zyvTahfOq7KXgVqD178hrlqO7YjsjLyuw+pm6PMhJt0=";
   };
 
-  offlineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-JP5enfy8yyMjZpp0U72S0uR5zJkhpvxog38icOBtQRQ=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_9;
+    fetcherVersion = 3;
+    hash = "sha256-KI5ZFU8u1R4QKTXn6mGVi+ziAocgOyyutKqmUOIn+dI=";
   };
 
   nativeBuildInputs = [
     makeWrapper
-    yarnConfigHook
-    yarnBuildHook
+    pnpmConfigHook
+    pnpm_9
     nodejs
   ];
 
-  preBuild = ''
+  buildPhase = ''
+    runHook preBuild
     pushd ./apps/server/
-  '';
-  postBuild = ''
+    pnpm run build
     popd
-    rm -r node_modules
-    export NODE_ENV="production"
-    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
-    patchShebangs node_modules/
+    runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share/your_spotify
-    cp -r node_modules $out/share/your_spotify/node_modules
-    rm $out/share/your_spotify/node_modules/@your_spotify/{client,dev,server}
-    cp -r ./apps/server/{lib,package.json} $out
+    cp -r apps/server/build $out/share/your_spotify/
     mkdir -p $out/bin
     makeWrapper ${lib.escapeShellArg (lib.getExe nodejs)} "$out/bin/your_spotify_migrate" \
-      --add-flags "$out/lib/migrations.js" --set NODE_PATH "$out/share/your_spotify/node_modules"
+      --add-flags "$out/share/your_spotify/build/index.js" --add-flags "--migrate"
     makeWrapper ${lib.escapeShellArg (lib.getExe nodejs)} "$out/bin/your_spotify_server" \
-      --add-flags "$out/lib/index.js" --set NODE_PATH "$out/share/your_spotify/node_modules"
+      --add-flags "$out/share/your_spotify/build/index.js"
 
     runHook postInstall
   '';
@@ -67,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (finalAttrs)
         src
         version
-        offlineCache
+        pnpmDeps
         meta
         ;
     };
