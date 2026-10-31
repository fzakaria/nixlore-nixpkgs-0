From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commitlint: 21.0.0 -> 21.2.4
Date: Sat, 31 Oct 2026 20:35:06 +0000
Message-ID: <581521.patch.9e280654b89e@nixpkgs.nixlore.dev>
In-Reply-To: <581521@nixpkgs.nixlore.dev>
References: <581521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581521/commits/9e280654b89ee4e14b249530509596ede0db5c04
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/conventional-changelog/commitlint/releases/tag/v21.2.4

Upstream switched from yarn to pnpm in 21.0.1, so the package now uses
fetchPnpmDeps/pnpmConfigHook (pnpm_12, as upstream requires pnpm >= 11)
instead of fetchYarnDeps, and only builds the packages that are shipped.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/co/commitlint/package.nix | 78 +++++++++++++-------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/co/commitlint/package.nix b/pkgs/by-name/co/commitlint/package.nix
index 736ba21a7fed..59719ec9355e 100644
--- a/pkgs/by-name/co/commitlint/package.nix
+++ b/pkgs/by-name/co/commitlint/package.nix
@@ -2,8 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_12,
   nodejs,
   makeBinaryWrapper,
   versionCheckHook,
@@ -12,59 +13,55 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "commitlint";
-  version = "21.0.0";
+  version = "21.2.4";
 
   src = fetchFromGitHub {
     owner = "conventional-changelog";
     repo = "commitlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i1Nom/piZHBPV7d8DwBsu/42CCopAu2OAOzlJTwNFP8=";
+    hash = "sha256-NU8X/VGBnMuJjhevdqX7HCv0lmBkUzXQpESqSJ28eyg=";
   };
 
-  yarnOfflineCache = fetchYarnDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-e51t2ODoBU19ADUZ4IJBsRs92XipmWCywJWMJ4EzRf8=";
+  pnpmWorkspaces = [
+    "."
+    "@commitlint/cli..."
+    "@commitlint/config-conventional..."
+    "@commitlint/config-pnpm-scopes..."
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-L8lcAQYcLPQ8GvOnsZQIHj9udBWd6iABeud9MqUGiFA=";
   };
 
   nativeBuildInputs = [
-    yarnConfigHook
+    pnpmConfigHook
+    pnpm_12
     nodejs
     makeBinaryWrapper
   ];
 
+  # Make pnpm happy to re-install deps for prod
+  env.CI = true;
+
   buildPhase = ''
     runHook preBuild
 
-    # Remove test files to avoid dependency on commitlint test packages
-    rm -rf @commitlint/**/*.test.{js,ts}
-
-    # See https://github.com/conventional-changelog/commitlint/blob/20.1.0/Dockerfile.ci
-    # Excludes `config-nx-scopes` which is a plain JavaScript package
-    pkgs=(
-      "config-validator"
-      "rules"
-      "parse"
-      "is-ignored"
-      "lint"
-      "resolve-extends"
-      "execute-rule"
-      "load"
-      "read"
-      "types"
-      "cli"
-      "config-conventional"
-      "config-pnpm-scopes"
-      "ensure"
-      "format"
-      "message"
-      "to-lines"
-      "top-level"
-    )
-    for p in "''${pkgs[@]}" ; do
+    # Tests of this package are not excluded by its tsconfig and need test-only workspace packages
+    rm @commitlint/config-pnpm-scopes/index.test.ts
+
+    for p in cli config-conventional config-pnpm-scopes; do
       echo "Building package: @commitlint/$p"
-      cd @commitlint/$p/
-      yarn run --offline tsc --build --force
-      cd ../..
+      pushd @commitlint/$p
+      ../../node_modules/.bin/tsc --build --force
+      popd
     done
 
     runHook postBuild
@@ -73,8 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    rm -rf node_modules
-    yarn install --offline --production --ignore-scripts
+    rm -rf node_modules @commitlint/*/node_modules @packages/*/node_modules
+    export pnpm_config_node_linker=hoisted
+    export pnpm_config_prefer_symlinked_executables=false
+    pnpm --filter="@commitlint/cli..." --filter="@commitlint/config-conventional..." --filter="@commitlint/config-pnpm-scopes..." --offline --prod --ignore-scripts install
+
     mkdir -p $out/bin
     mkdir -p $out/lib/node_modules/@commitlint/root
     mv * $out/lib/node_modules/@commitlint/root/
