From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-html-languageserver: 1.138.0 -> 1.149.0
Date: Mon, 23 Nov 2026 11:25:09 +0000
Message-ID: <592083.patch.7723334e9289@nixpkgs.nixlore.dev>
In-Reply-To: <592083@nixpkgs.nixlore.dev>
References: <592083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592083/commits/7723334e9289a602df9e8c3224726311de26ec75
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../vs/vscode-html-languageserver/package.nix | 85 +++++++++++++++----
 1 file changed, 70 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
index 380fe87d0649..cf8690268639 100644
--- a/pkgs/by-name/vs/vscode-html-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
@@ -1,60 +1,115 @@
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
   typescript_5,
+  nix-update-script,
 }:
 
-buildNpmPackage (finalAttrs: {
+let
+  pnpm = pnpm_12;
+  typescript = typescript_5;
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "vscode-html-languageserver";
-  version = "1.138.0";
+  version = "1.149.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-PQqCs0tXjwEMjvHCuIRO6lc4ih2vISMrtXZrgl4Jypg=";
+    hash = "sha256-tike1fwusHJ6NMpcrMZwekfKCDeZqiIUW5HMoZYffGM=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/extensions/html-language-features/server";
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
+
+  pnpmWorkspaces = [ "vscode-html-languageserver" ];
 
-  npmDepsHash = "sha256-sE4tqJPE9aOhpPbV6Q0ZBFVJw8TlQ+osiSxV2pfC6Fw=";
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
+    hash = "sha256-l8E3WHs44BDKU27Jw1INUNer86gEgFSlc8PYrXJWA2U=";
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
-    typescript_5
+    typescript
   ];
 
-  preBuild = ''
-    ln -s ${typescript_5}/lib/node_modules/typescript node_modules/typescript
-  '';
+  env.pnpm_config_virtual_store_dir = "extensions/html-language-features/server/node_modules/.pnpm";
 
   buildPhase = ''
     runHook preBuild
 
+    pushd extensions/html-language-features/server
+    ln -s ${typescript}/lib/node_modules/typescript node_modules/typescript
     tsc -p . \
       --typeRoots ./node_modules/@types \
       --moduleResolution bundler
+    popd
 
     runHook postBuild
   '';
 
-  dontNpmBuild = true;
+  installPhase = ''
+    runHook preInstall
 
-  postInstall = ''
-    ln -s ${typescript_5}/lib/node_modules/typescript \
+    rm -rf node_modules extensions/html-language-features/server/node_modules
+    pnpm install \
+      --filter=vscode-html-languageserver \
+      --prod \
+      --offline \
+      --ignore-scripts \
+      --frozen-lockfile
+
+    mkdir -p $out/lib/node_modules/vscode-html-languageserver
+    cp -r extensions/html-language-features/server/{package.json,out,node_modules} \
+      $out/lib/node_modules/vscode-html-languageserver
+
+    # The server loads TypeScript at runtime for JavaScript in <script>.
+    ln -s ${typescript}/lib/node_modules/typescript \
       $out/lib/node_modules/vscode-html-languageserver/node_modules/typescript
 
     makeBinaryWrapper ${lib.getExe nodejs} $out/bin/vscode-html-languageserver \
       --add-flags $out/lib/node_modules/vscode-html-languageserver/out/node/htmlServerMain.js
-
     ln -s $out/bin/vscode-html-languageserver $out/bin/vscode-html-language-server
+
+    runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "HTML language server";
     homepage = "https://github.com/microsoft/vscode/tree/${finalAttrs.src.tag}/extensions/html-language-features/server";
