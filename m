From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-language-server: 5.3.0 -> 6.0.2
Date: Wed, 07 Oct 2026 20:51:35 +0000
Message-ID: <571498.patch.7191cc1b2c36@nixpkgs.nixlore.dev>
In-Reply-To: <571498@nixpkgs.nixlore.dev>
References: <571498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571498/commits/7191cc1b2c362f2c6f776d9e20689d749957fa34
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/typescript-language-server/typescript-language-server/releases/tag/v6.0.2

Upstream moved from yarn to pnpm in 6.0.0, so build with fetchPnpmDeps
and the pnpm hooks. The build is a self-contained bundle and, since
6.0.2, cli.mjs no longer reads ../package.json for its version, so only
lib/cli.mjs is installed.

Co-authored-by: Marcel <me@m4rc3l.de>
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../ty/typescript-language-server/package.nix | 63 +++++++------------
 1 file changed, 24 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
index 8a6429ffa84e..b5572ad7980c 100644
--- a/pkgs/by-name/ty/typescript-language-server/package.nix
+++ b/pkgs/by-name/ty/typescript-language-server/package.nix
@@ -2,27 +2,28 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
-  fixup-yarn-lock,
+  fetchPnpmDeps,
   makeWrapper,
   nodejs,
-  prefetch-yarn-deps,
+  pnpm_12,
+  pnpmBuildHook,
+  pnpmConfigHook,
   replaceVars,
-  yarn,
   testers,
   typescript_5,
+  versionCheckHook,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "typescript-language-server";
-  version = "5.3.0";
+  version = "6.0.2";
 
   src = fetchFromGitHub {
     owner = "typescript-language-server";
     repo = "typescript-language-server";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-9xK1maMfWowWlzAtmwoR3CVqQCkUf6i9uBWVsobBQPA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3wZYxzN0yGmofpufw4IjPkQGQe70U58ZZ9zrqamqe7s=";
   };
 
   patches = [
@@ -31,53 +32,37 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-68aXoafE/wc1iS7HHwF7g/i8ZREoTj4bV/RL3XYc0Rs=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_12;
+    fetcherVersion = 4;
+    hash = "sha256-MUSxDMlbG21KSesGdEvqa2kEpuVfLlXRUX1qV/FGsSo=";
   };
 
   nativeBuildInputs = [
-    fixup-yarn-lock
     makeWrapper
     nodejs
-    prefetch-yarn-deps
-    yarn
+    pnpm_12
+    pnpmBuildHook
+    pnpmConfigHook
   ];
 
-  configurePhase = ''
-    runHook preConfigure
-
-    export HOME=$(mktemp -d)
-    yarn config --offline set yarn-offline-mirror $offlineCache
-    fixup-yarn-lock yarn.lock
-    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
-    patchShebangs node_modules
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn --offline build
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
-    yarn --offline --production install
+    # The build is a self-contained bundle: there are no runtime dependencies.
+    mkdir -p "$out/lib"
+    cp lib/cli.mjs "$out/lib"
 
-    mkdir -p "$out/lib/node_modules/typescript-language-server"
-    cp -r lib node_modules package.json "$out/lib/node_modules/typescript-language-server"
-
-    makeWrapper "${nodejs}/bin/node" "$out/bin/typescript-language-server" \
-      --add-flags "$out/lib/node_modules/typescript-language-server/lib/cli.mjs"
+    makeWrapper "${lib.getExe nodejs}" "$out/bin/typescript-language-server" \
+      --add-flags "$out/lib/cli.mjs"
 
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
