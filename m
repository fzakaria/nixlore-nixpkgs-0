From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-css-languageserver: 1.139.0 -> 1.149.0
Date: Mon, 23 Nov 2026 11:15:23 +0000
Message-ID: <592080.patch.392aefc38def@nixpkgs.nixlore.dev>
In-Reply-To: <592080@nixpkgs.nixlore.dev>
References: <592080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592080/commits/392aefc38def960e649685de641582d96e9f9c87
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vs/vscode-css-languageserver/package.nix  | 78 ++++++++++++++++---
 1 file changed, 68 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-css-languageserver/package.nix b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
index e5c38a0c39da..b2091868ecbf 100644
--- a/pkgs/by-name/vs/vscode-css-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-css-languageserver/package.nix
@@ -1,53 +1,111 @@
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
   pname = "vscode-css-languageserver";
-  version = "1.139.0";
+  version = "1.149.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-GTZ+JlNezWVgesT8PIAnC/HPQ/zAoF3fk37Ao6LF1F8=";
+    hash = "sha256-tike1fwusHJ6NMpcrMZwekfKCDeZqiIUW5HMoZYffGM=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/extensions/css-language-features/server";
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
 
-  npmDepsHash = "sha256-84JmUHlm6N+PThma7yKv8tymuwd57lYhK+RUxMeVDX4=";
+  pnpmWorkspaces = [ "vscode-css-languageserver" ];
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
+    hash = "sha256-WhAHc7jxkiNtPiEvJZ0wTjvcUfyFcGFBaYbNjNJBBP4=";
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
 
+  env.pnpm_config_virtual_store_dir = "extensions/css-language-features/server/node_modules/.pnpm";
+
   buildPhase = ''
     runHook preBuild
 
+    pushd extensions/css-language-features/server
     tsc -p . \
       --typeRoots ./node_modules/@types \
       --module nodenext \
       --moduleResolution nodenext
+    popd
 
     runHook postBuild
   '';
 
-  dontNpmBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    rm -rf node_modules extensions/css-language-features/server/node_modules
+    pnpm install \
+      --filter=vscode-css-languageserver \
+      --prod \
+      --offline \
+      --ignore-scripts \
+      --frozen-lockfile
+
+    mkdir -p $out/lib/node_modules/vscode-css-languageserver
+    cp -r extensions/css-language-features/server/{package.json,out,node_modules} \
+      $out/lib/node_modules/vscode-css-languageserver
 
-  postInstall = ''
     makeBinaryWrapper ${lib.getExe nodejs} $out/bin/vscode-css-languageserver \
       --add-flags $out/lib/node_modules/vscode-css-languageserver/out/node/cssServerMain.js
     ln -s $out/bin/vscode-css-languageserver $out/bin/vscode-css-language-server
+
+    runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CSS language server";
     homepage = "https://github.com/microsoft/vscode/tree/${finalAttrs.src.tag}/extensions/css-language-features/server";
