From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webpack-cli: 6.0.1 -> 7.3.1
Date: Wed, 25 Nov 2026 18:49:49 +0000
Message-ID: <593226.patch.f738f77350ed@nixpkgs.nixlore.dev>
In-Reply-To: <593226@nixpkgs.nixlore.dev>
References: <593226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593226/commits/f738f77350ed0816e972692ce31afec668f6c07a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps the version and switches to buildNpmPackage since it doesn't use
yarn anymore
---
 pkgs/by-name/we/webpack-cli/package.nix | 64 +++++++++++--------------
 1 file changed, 29 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/we/webpack-cli/package.nix b/pkgs/by-name/we/webpack-cli/package.nix
index b4b565a6f583..8fb13007b199 100644
--- a/pkgs/by-name/we/webpack-cli/package.nix
+++ b/pkgs/by-name/we/webpack-cli/package.nix
@@ -1,59 +1,53 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
-  yarnInstallHook,
-  nodejs,
-  gitUpdater,
+  buildNpmPackage,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+buildNpmPackage (finalAttrs: {
   pname = "webpack-cli";
-  version = "6.0.1";
+  version = "7.3.1";
 
   src = fetchFromGitHub {
     owner = "webpack";
     repo = "webpack-cli";
     tag = "webpack-cli@${finalAttrs.version}";
-    hash = "sha256-teQWaWWt3rKHEVbj3twt8WQXQO9HuzIBNuvFUfRmxqY=";
+    hash = "sha256-WAfjDPGgoLkwth7UzQpOw44RGf524BysV4i62OiVM28=";
   };
 
-  yarnKeepDevDeps = true;
+  npmWorkspace = "packages/webpack-cli";
 
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-iYyH1/ZyNKq4MqMcCl7y5WvDnuGnRY0sj8hHsQhe7z4=";
-  };
-
-  nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
-    yarnInstallHook
-    # Needed for executing package.json scripts
-    nodejs
-  ];
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-UbsO5I4cHFMJ7PX7V2X/r5N0rpPwm+QPCEVhxO/UZHg=";
+  npmFlags = [ "--legacy-peer-deps" ];
 
-  preInstall = ''
-    cp -r node_modules/* packages/webpack-cli/node_modules/
-    cp yarn.lock packages/webpack-cli/yarn.lock
-    cd packages/webpack-cli
+  # `npmBuildHook` runs the workspace's build script but we don't want that here since it doesn't have that
+  dontNpmBuild = true;
+  buildPhase = ''
+    runHook preBuild
+    npm run build
+    runHook postBuild
   '';
 
-  # Removes dangling symlinks that are created as part of the `yarn pack` process.
-  # They are not needed at runtime, so it's safe to remove them.
-  postInstall = ''
-    rm -rf $out/lib/node_modules/webpack-cli/node_modules/{.bin,webpack-cli,create-new-webpack-app,@webpack-cli}
+  postFixup = ''
+    ln -s $out/bin/webpack-cli $out/bin/webpack
   '';
 
-  postFixup = ''
-    mv $out/bin/webpack-cli $out/bin/webpack
+  # fix `noBrokenSymlinks` errors
+  postInstall = ''
+    cp -r ./packages $out/lib/node_modules/webpack-cli-monorepo/packages
+    pushd $out/lib/node_modules/webpack-cli-monorepo
+    rm -rf node_modules/.bin
+    ls -la
+    popd
   '';
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "webpack-cli@";
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "webpack-cli@(.*)"
+    ];
   };
 
   meta = {
