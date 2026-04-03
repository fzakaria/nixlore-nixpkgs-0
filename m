From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_treewide:_fix_typo_of_NPM_=E2=86=92_npm?=
Date: Fri, 03 Apr 2026 11:59:41 +0000
Message-ID: <506286.patch.a0d0b06495c4@nixpkgs.nixlore.dev>
In-Reply-To: <506286@nixpkgs.nixlore.dev>
References: <506286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506286/commits/a0d0b06495c4a4423e21936d1dd4d069c92a4274
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/npm-config-hook.section.md                         | 2 +-
 doc/release-notes/rl-2511.section.md                         | 2 +-
 nixos/doc/manual/configuration/mattermost.chapter.md         | 2 +-
 nixos/modules/services/video/epgstation/default.nix          | 2 +-
 nixos/modules/services/video/mirakurun.nix                   | 2 +-
 nixos/modules/services/web-apps/node-red.nix                 | 2 +-
 pkgs/build-support/node/prefetch-npm-deps/src/util.rs        | 2 +-
 pkgs/by-name/bl/bluesky-pds/package.nix                      | 2 +-
 pkgs/by-name/co/corepack/package.nix                         | 2 +-
 pkgs/by-name/ka/kando/package.nix                            | 2 +-
 pkgs/by-name/lr/lrcget/package.nix                           | 2 +-
 pkgs/by-name/ma/mattermost/build-plugin.nix                  | 4 ++--
 pkgs/by-name/pr/prisma-engines_6/package.nix                 | 2 +-
 pkgs/by-name/pr/prisma-engines_7/package.nix                 | 2 +-
 pkgs/development/haskell-modules/configuration-nix.nix       | 2 +-
 pkgs/development/python-modules/sphinx-rtd-theme/default.nix | 2 +-
 pkgs/misc/documentation-highlighter/README.md                | 2 +-
 pkgs/top-level/config.nix                                    | 4 ++--
 18 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/doc/hooks/npm-config-hook.section.md b/doc/hooks/npm-config-hook.section.md
index 0b1298457605..1b931c4c1c61 100644
--- a/doc/hooks/npm-config-hook.section.md
+++ b/doc/hooks/npm-config-hook.section.md
@@ -13,7 +13,7 @@ Primarily made for a multi-language environment.
 
 #### `npmDeps` {#npm-config-hook-deps}
 
-Derivation that contains the NPM package dependencies.
+Derivation that contains the npm package dependencies.
 Usually built with `fetchNpmDeps`.
 This attribute is required or the hook will abort the build.
 
diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index baa6daea1584..f4868922ee02 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -348,7 +348,7 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
 
 - `fetchgit` now accepts a `rootDir` argument to limit the resulting source to one subdirectory of the whole Git repository. Corresponding `--root-dir` option added to `nix-prefetch-git`.
 
-- `fetchNpmDeps` now accepts a `npmRegistryOverridesString` argument to pass NPM registry overrides to the fetcher.
+- `fetchNpmDeps` now accepts a `npmRegistryOverridesString` argument to pass npm registry overrides to the fetcher.
 
 - `ffmpeg_8`, `ffmpeg_8-headless`, and `ffmpeg_8-full` have been added. The default version of FFmpeg is now `ffmpeg_8`. You can install previous versions from package attributes such as `ffmpeg_7`.
 
diff --git a/nixos/doc/manual/configuration/mattermost.chapter.md b/nixos/doc/manual/configuration/mattermost.chapter.md
index a7c3c1554efc..4d3d9b2057c7 100644
--- a/nixos/doc/manual/configuration/mattermost.chapter.md
+++ b/nixos/doc/manual/configuration/mattermost.chapter.md
@@ -99,7 +99,7 @@ these assumptions the best it can.
 
 Here is how to build the above Todo plugin. Note that we rely on
 package-lock.json being assembled correctly, so must use a version where it is!
-If there is no lockfile or the lockfile is incorrect, Nix cannot fetch NPM build
+If there is no lockfile or the lockfile is incorrect, Nix cannot fetch npm build
 and runtime dependencies for a sandbox build.
 
 ```nix
diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
index 4786cbab62d5..854922bae6d7 100644
--- a/nixos/modules/services/video/epgstation/default.nix
+++ b/nixos/modules/services/video/epgstation/default.nix
@@ -306,7 +306,7 @@ in
       group = config.users.groups.epgstation.name;
       isSystemUser = true;
 
-      # NPM insists on creating ~/.npm
+      # npm insists on creating ~/.npm
       home = "/var/cache/epgstation";
     };
 
diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
index 72cf76ee76f8..aca5a5726a61 100644
--- a/nixos/modules/services/video/mirakurun.nix
+++ b/nixos/modules/services/video/mirakurun.nix
@@ -160,7 +160,7 @@ in
       group = "video";
       isSystemUser = true;
 
-      # NPM insists on creating ~/.npm
+      # npm insists on creating ~/.npm
       home = "/var/cache/mirakurun";
     };
 
diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
index bea41d241396..74bbcc869e67 100644
--- a/nixos/modules/services/web-apps/node-red.nix
+++ b/nixos/modules/services/web-apps/node-red.nix
@@ -29,7 +29,7 @@ in
       type = types.bool;
       default = false;
       description = ''
-        Give Node-RED access to NPM and GCC at runtime, so 'Nodes' can be
+        Give Node-RED access to npm and GCC at runtime, so 'Nodes' can be
         downloaded and managed imperatively via the 'Palette Manager'.
       '';
     };
diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/util.rs b/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
index aca0affad824..6d57c91c184d 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
@@ -57,7 +57,7 @@ pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
         && let Ok(tokens) = serde_json::from_str::<Map<String, Value>>(&npm_tokens)
         && let Some(token) = tokens.get(host).and_then(serde_json::Value::as_str)
     {
-        info!("Found NPM token for {host}. Adding authorization header to request.");
+        info!("Found npm token for {host}. Adding authorization header to request.");
         request = request.header("Authorization", format!("Bearer {token}"));
     }
 
diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index b146dc58b705..c8d429443b02 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     cctools.libtool
   ];
 
-  # Required for `sharp` NPM dependency
+  # Required for `sharp` npm dependency
   buildInputs = [ vips ];
 
   pnpmDeps = fetchPnpmDeps {
diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
index 6188b7fb84e8..ee8fa0e4f4ce 100644
--- a/pkgs/by-name/co/corepack/package.nix
+++ b/pkgs/by-name/co/corepack/package.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   cacert,
   yarn-berry,
-  nodejs-slim, # no need for NPM
+  nodejs-slim, # no need for npm
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index 333d90f3fa09..548a7519ecca 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  nodejs = nodejs_22; # NPM v11 included in nodejs_24 doesn't work with the current lockfile
+  nodejs = nodejs_22; # npm v11 included in nodejs_24 doesn't work with the current lockfile
 in
 buildNpmPackage.override { inherit nodejs; } rec {
   pname = "kando";
diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
index 05809e139915..081bdc27398c 100644
--- a/pkgs/by-name/lr/lrcget/package.nix
+++ b/pkgs/by-name/lr/lrcget/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
     # needed to not attempt codesigning on darwin
     ./remove-signing-identity.patch
 
-    # Update NPM package versions to fix https://github.com/tranxuanthang/lrcget/issues/309
+    # Update npm package versions to fix https://github.com/tranxuanthang/lrcget/issues/309
     ./fix-tauri-version-mismatch.patch
   ];
 
diff --git a/pkgs/by-name/ma/mattermost/build-plugin.nix b/pkgs/by-name/ma/mattermost/build-plugin.nix
index 730ded413609..10ef34d65bc6 100644
--- a/pkgs/by-name/ma/mattermost/build-plugin.nix
+++ b/pkgs/by-name/ma/mattermost/build-plugin.nix
@@ -30,7 +30,7 @@
   # True to build the webapp.
   buildWebapp ? true,
 
-  # The NPM dependency hash.
+  # The npm dependency hash.
   npmDepsHash ? lib.fakeHash,
 
   # Any extra attributes to pass to buildGoModule.
@@ -91,7 +91,7 @@ buildGoModule (
         go mod tidy
       '';
 
-      # Adding the NPM config hook here breaks things, and isn't even needed.
+      # Adding the npm config hook here breaks things, and isn't even needed.
       nativeBuildInputs = lib.lists.remove npmHooks.npmConfigHook final.nativeBuildInputs;
     };
 
diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
index 273deb308634..3d5dd20d686c 100644
--- a/pkgs/by-name/pr/prisma-engines_6/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_6/package.nix
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 # Read the example's README: https://github.com/pimeys/nix-prisma-example/blob/main/README.md
 # Prisma requires 2 packages, `prisma-engines` and `prisma`, to be at *exact* same versions.
 # Certify at `package.json` that dependencies "@prisma/client" and "prisma" are equal, meaning no caret (`^`) in version.
-# Configure NPM to use exact version: `npm config set save-exact=true`
+# Configure npm to use exact version: `npm config set save-exact=true`
 # Delete `package-lock.json`, delete `node_modules` directory and run `npm install`.
 # Run prisma client from `node_modules/.bin/prisma`.
 # Run `./node_modules/.bin/prisma --version` and check if both prisma packages versions are equal, current platform is `linux-nixos`, and other keys equal to the prisma environment variables you defined for prisma.
diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
index 743cdf5ae40c..7b92d585e832 100644
--- a/pkgs/by-name/pr/prisma-engines_7/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_7/package.nix
@@ -67,7 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 # Read the example's README: https://github.com/pimeys/nix-prisma-example/blob/main/README.md
 # Prisma requires 2 packages, `prisma-engines` and `prisma`, to be at *exact* same versions.
 # Certify at `package.json` that dependencies "@prisma/client" and "prisma" are equal, meaning no caret (`^`) in version.
-# Configure NPM to use exact version: `npm config set save-exact=true`
+# Configure npm to use exact version: `npm config set save-exact=true`
 # Delete `package-lock.json`, delete `node_modules` directory and run `npm install`.
 # Run prisma client from `node_modules/.bin/prisma`.
 # Run `./node_modules/.bin/prisma --version` and check if both prisma packages versions are equal, current platform is `linux-nixos`, and other keys equal to the prisma environment variables you defined for prisma.
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 8c596d8e66bb..43ba7304aac3 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -655,7 +655,7 @@ builtins.intersectAttrs super {
   # Wants to check against a real DB, Needs freetds
   odbc = dontCheck (addExtraLibraries [ pkgs.freetds ] super.odbc);
 
-  # Tests attempt to use NPM to install from the network into
+  # Tests attempt to use npm to install from the network into
   # /homeless-shelter. Disabled.
   purescript = dontCheck super.purescript;
 
diff --git a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
index ee2301acb08c..7d5315d85acf 100644
--- a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   preBuild = ''
-    # Don't use NPM to fetch assets. Assets are included in sdist.
+    # Don't use npm to fetch assets. Assets are included in sdist.
     export CI=1
   '';
 
diff --git a/pkgs/misc/documentation-highlighter/README.md b/pkgs/misc/documentation-highlighter/README.md
index 62009879ed49..15fe8ac9ea27 100644
--- a/pkgs/misc/documentation-highlighter/README.md
+++ b/pkgs/misc/documentation-highlighter/README.md
@@ -6,7 +6,7 @@ This file was generated with pkgs/misc/documentation-highlighter/update.sh
 
 **This package contains only the CDN build assets of highlight.js.**
 
-This may be what you want if you'd like to install the pre-built distributable highlight.js client-side assets via NPM. If you want to use highlight.js mainly on the server-side, you likely want the [highlight.js][1] package instead.
+This may be what you want if you'd like to install the pre-built distributable highlight.js client-side assets via npm. If you want to use highlight.js mainly on the server-side, you likely want the [highlight.js][1] package instead.
 
 To access these files via CDN:<br>
 https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index fc96145da851..526dd4182702 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -149,7 +149,7 @@ let
     npmRegistryOverrides = mkOption {
       type = types.attrsOf types.str;
       description = ''
-        The default NPM registry overrides for all `fetchNpmDeps` calls, as an attribute set.
+        The default npm registry overrides for all `fetchNpmDeps` calls, as an attribute set.
 
         For each attribute, all files fetched from the host corresponding to the name will instead be fetched from the host (and sub-path) specified in the value.
 
@@ -172,7 +172,7 @@ let
         lib.isAttrs j && lib.all builtins.isString (builtins.attrValues j)
       );
       description = ''
-        A string containing a string with a JSON representation of NPM registry overrides for `fetchNpmDeps`.
+        A string containing a string with a JSON representation of npm registry overrides for `fetchNpmDeps`.
 
         This overrides the [`npmRegistryOverrides`](#opt-npmRegistryOverrides) option, see its documentation for more details.
       '';
