From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarnBuildHook: add `yarnBuildGlobalFlags`
Date: Fri, 15 May 2026 19:01:42 +0000
Message-ID: <520593.patch.da1a5fd9772f@nixpkgs.nixlore.dev>
In-Reply-To: <520593@nixpkgs.nixlore.dev>
References: <520593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520593/commits/da1a5fd9772f4ea8c2b79eb999de6887017cec55
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it can be used with e.g. Yarn Berry
---
 doc/languages-frameworks/javascript.section.md         |  3 ++-
 .../node/fetch-yarn-deps/yarn-build-hook.sh            |  4 ++--
 pkgs/by-name/co/corepack/package.nix                   | 10 +++-------
 3 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 1345dd927515..9d6b8a0db48e 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -543,7 +543,8 @@ By default, `yarnConfigHook` relies upon the attribute `${yarnOfflineCache}` (or
 
 This script by default runs `yarn --offline build`, and it relies upon the project's dependencies installed at `node_modules`. Below is a list of additional `mkDerivation` arguments read by this hook:
 
-- `yarnBuildScript`: Sets a different `yarn --offline` subcommand (defaults to `build`).
+- `yarnBuildGlobalFlags`: Single string list of additional flags to pass `yarn`, or a Nix list of such additional flags (defaults to `--offline`).
+- `yarnBuildScript`: Sets a different `yarn ${yarnBuildGlobalFlags}` subcommand (defaults to `build`).
 - `yarnBuildFlags`: Single string list of additional flags to pass the above command, or a Nix list of such additional flags.
 
 ##### `yarnInstallHook` arguments {#javascript-yarninstallhook}
diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
index 947aa1736b6f..ad3cdb1f166a 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
+++ b/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
@@ -10,10 +10,10 @@ yarnBuildHook() {
         echo yarnConfigHook WARNING: a node interpreter was not added to the \
             build, and is probably required to run \'yarn $yarnBuildHook\'. \
             A common symptom of this is getting \'command not found\' errors \
-            for Nodejs related tools.
+            for Node.js related tools.
     fi
 
-    yarn --offline "$yarnBuildScript" $yarnBuildFlags
+    yarn ${yarnBuildGlobalFlags:---offline} "$yarnBuildScript" $yarnBuildFlags
 
     echo "finished yarnBuildHook"
     runHook postBuild
diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
index b7b3845f2976..9259733478bb 100644
--- a/pkgs/by-name/co/corepack/package.nix
+++ b/pkgs/by-name/co/corepack/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   cacert,
   yarn-berry,
+  yarnBuildHook,
   nodejs-slim, # no need for npm
   fetchFromGitHub,
   nix-update-script,
@@ -39,6 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     nodejs
     yarn-berry
     yarn-berry.yarnBerryConfigHook
+    yarnBuildHook
   ];
   buildInputs = [
     nodejs
@@ -66,13 +68,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --replace-fail 'require.resolve(`corepack/package.json`)' "'$out/package.json'"
   '';
 
-  buildPhase = ''
-    runHook preBuild
-
-    yarn build
-
-    runHook postBuild
-  '';
+  yarnBuildGlobalFlags = " "; # override the default `--offline` which is not supported by Yarn Berry
 
   installPhase = ''
     runHook preInstall
