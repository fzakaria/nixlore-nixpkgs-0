From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: 2.39.6 -> 2.46.6
Date: Thu, 05 Nov 2026 16:22:37 +0000
Message-ID: <583675.patch.3b0fb478016b@nixpkgs.nixlore.dev>
In-Reply-To: <583675@nixpkgs.nixlore.dev>
References: <583675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583675/commits/3b0fb478016b39a83cc24aaeabdfaeff2731eddb
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n8/n8n/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 90aefea770fa..0051f326f114 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -4,7 +4,7 @@
   nixosTests,
   fetchFromGitHub,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -27,25 +27,25 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "2.39.6";
+  version = "2.46.6";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-fmo0xL6IF6J+D5ZamkoBXyZ4Q8s3l5MeBWaXc39OsTU=";
+    hash = "sha256-tDJ4JtVTkijDgjfY6pKHcmbRsWC51DXTWqssntvGX9g=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-yL95w+Jd5I5R6r/qNihvAJ4MX2LMyS9ICZzJnLxHR4s=";
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-16lGA6qVNYZHS4PzHFElve/Z9PF7rjryHIItKuGbIHI=";
   };
 
   nativeBuildInputs = [
     pnpmConfigHook
-    pnpm_11
+    pnpm_12
     python3 # required to build sqlite3 bindings
     node-gyp # required to build sqlite3 bindings
     makeWrapper
@@ -67,6 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # https://github.com/pnpm/pnpm/issues/17750
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      find . -path '*/node_modules/.bin/*' -type f -exec sed -i 's/command -p /command /g' {} +
+    ''}
+
     # Force sass-embedded npm package to use our dart-sass instead of bundled binaries
     substituteInPlace packages/frontend/editor-ui/node_modules/sass-embedded/dist/lib/src/compiler-path.js \
       --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
@@ -88,7 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
     rm node_modules/.modules.yaml
     rm packages/nodes-base/dist/types/nodes.json
 
-    CI=true pnpm --ignore-scripts prune --prod -w
+    # Minimum release check is obsolete here, as it was already run in fetchPnpmDeps
+    # The check itself requires registry access
+    CI=true pnpm --offline --config.minimum-release-age=0 --ignore-scripts prune --prod -w
     find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
     rm -rf node_modules/.pnpm/{typescript*,prettier*}
     shopt -s globstar
