From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] home-assistant-custom-lovelace-modules.advanced-camera-card: make src fod reproducible
Date: Sat, 04 Jul 2026 22:51:10 +0000
Message-ID: <538525.patch.2d05a1c42284@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/2d05a1c42284413ef9a06e0b174b278aabf931c8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../advanced-camera-card/gitinfo.patch        | 37 +++++++++++++++++++
 .../advanced-camera-card/package.nix          | 11 +++++-
 2 files changed, 46 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/gitinfo.patch

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/gitinfo.patch b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/gitinfo.patch
new file mode 100644
index 000000000000..19b178b4629d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/gitinfo.patch
@@ -0,0 +1,37 @@
+diff --git a/rollup.config.js b/rollup.config.js
+index 9a8b5a17..cb0b7e62 100644
+--- a/rollup.config.js
++++ b/rollup.config.js
+@@ -1,4 +1,5 @@
+ import commonjs from '@rollup/plugin-commonjs';
++import fs from 'node:fs';
+ import image from '@rollup/plugin-image';
+ import json from '@rollup/plugin-json';
+ import { nodeResolve } from '@rollup/plugin-node-resolve';
+@@ -27,11 +28,16 @@ const serveopts = {
+   },
+ };
+ 
++const hasDotGit = fs.existsSync('git');
++const gitInfoPlugin = hasDotGit
++  ? [gitInfo.default({ enableBuildDate: true, updateVersion: false })]
++  : [];
++
+ /**
+  * @type {import('rollup').RollupOptions['plugins']}
+  */
+ const plugins = [
+-  gitInfo.default({ enableBuildDate: true, updateVersion: false }),
++  ...gitInfoPlugin,
+   styles({
+     modules: false,
+     // Behavior of inject mode, without actually injecting style
+@@ -55,7 +61,7 @@ const plugins = [
+     inlineSources: dev,
+     exclude: ['dist/**', 'tests/**/*.test.ts'],
+   }),
+-  json({ exclude: 'package.json' }),
++  json({ exclude: hasDotGit ? 'package.json' : undefined }),
+   replace({
+     preventAssignment: true,
+     values: {
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
index c8a14915f633..042ccb0f8436 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/advanced-camera-card/package.nix
@@ -16,16 +16,23 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dermotduffy";
     repo = "advanced-camera-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GHSyDdKGgPPMbcPIqlQbRA0V8gPd1YsId8gqPF0VgTs=";
-    leaveDotGit = true; # gitInfo plugin
+    hash = "sha256-NdWP2nYzDEzmO4DpwVUpn3/KsungKNOzOQf8FxZ4fGw=";
   };
 
   patches = [
     # Remove after upstream updates to Yarn 4.14
     # https://github.com/dermotduffy/advanced-camera-card/blob/main/package.json#L201
     ./yarn-4.14-support.patch
+
+    # Drop hard dependency on .git repo during build
+    ./gitinfo.patch
   ];
 
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "0.0.0-dev" "${finalAttrs.version}"
+  '';
+
   missingHashes = ./missing-hashes.json;
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
