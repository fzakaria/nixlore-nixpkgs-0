From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-json-languageserver: 1.138.0 -> 1.149.0
Date: Mon, 23 Nov 2026 11:13:22 +0000
Message-ID: <592078.patch.e5600044e08d@nixpkgs.nixlore.dev>
In-Reply-To: <592078@nixpkgs.nixlore.dev>
References: <592078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592078/commits/e5600044e08d030bea3f072167160c96fb68d090
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vs/vscode-json-languageserver/package.nix | 82 ++++++++++++++++---
 1 file changed, 69 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-json-languageserver/package.nix b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
index a1835b9a79e1..b14f859ac268 100644
--- a/pkgs/by-name/vs/vscode-json-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-json-languageserver/package.nix
@@ -1,56 +1,112 @@
 {
   lib,
-  buildNpmPackage,
+  stdenv,
   fetchFromGitHub,
-  makeBinaryWrapper,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_12,
   nodejs,
+  jq,
+  yq,
+  makeBinaryWrapper,
   typescript_7,
+  nix-update-script,
 }:
 
-buildNpmPackage (finalAttrs: {
+let
+  pnpm = pnpm_12;
+  typescript = typescript_7;
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "vscode-json-languageserver";
-  version = "1.138.0";
+  version = "1.149.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-PQqCs0tXjwEMjvHCuIRO6lc4ih2vISMrtXZrgl4Jypg=";
+    hash = "sha256-tike1fwusHJ6NMpcrMZwekfKCDeZqiIUW5HMoZYffGM=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/extensions/json-language-features/server";
+  # pnpm installs the workspace root's dependencies even with `--filter`
+  postPatch = ''
+    jq 'del(.dependencies, .devDependencies, .optionalDependencies)' package.json > package.json.tmp
+    mv package.json.tmp package.json
+    yq -i -y --explicit-start 'del(
+      .importers["."].dependencies,
+      .importers["."].devDependencies,
+      .importers["."].optionalDependencies
+    )' pnpm-lock.yaml
+  '';
 
-  npmDepsHash = "sha256-4VqxQYvCaKemc/Tr99bu47PHfmjCJ/KfljMn4bAydog=";
+  pnpmWorkspaces = [ "vscode-json-languageserver" ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      postPatch
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-T55aoANIV7XRPjsfFRGPcQVRD+NfhVzF5M7NuYuOd2Y=";
+  };
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+    jq
+    yq
     makeBinaryWrapper
-    typescript_7
+    typescript
   ];
 
+  env.pnpm_config_virtual_store_dir = "extensions/json-language-features/server/node_modules/.pnpm";
+
   buildPhase = ''
     runHook preBuild
 
+    pushd extensions/json-language-features/server
     tsc -p . \
       --typeRoots ./node_modules/@types \
       --module nodenext \
       --moduleResolution nodenext
+    popd
 
     runHook postBuild
   '';
 
-  dontNpmBuild = true;
-
   # Upstream's bin script still uses require() in a "type": "module" package.
-  postInstall = ''
-    rm $out/bin/vscode-json-languageserver
+  installPhase = ''
+    runHook preInstall
+
+    rm -rf node_modules extensions/json-language-features/server/node_modules
+    pnpm install \
+      --filter=vscode-json-languageserver \
+      --prod \
+      --offline \
+      --ignore-scripts \
+      --frozen-lockfile
+
+    mkdir -p $out/lib/node_modules/vscode-json-languageserver
+    cp -r extensions/json-language-features/server/{package.json,out,node_modules} \
+      $out/lib/node_modules/vscode-json-languageserver
+
     makeBinaryWrapper ${lib.getExe nodejs} $out/bin/vscode-json-languageserver \
       --add-flags $out/lib/node_modules/vscode-json-languageserver/out/node/jsonServerMain.js
-
     ln -s $out/bin/vscode-json-languageserver $out/bin/vscode-json-language-server
+
+    runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "JSON language server";
     homepage = "https://github.com/microsoft/vscode/tree/${finalAttrs.src.tag}/extensions/json-language-features/server";
