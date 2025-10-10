From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zap-chip: 2025.02.26 -> 2025.07.24
Date: Fri, 10 Oct 2025 17:09:38 +0000
Message-ID: <450740.patch.ae832b573b12@nixpkgs.nixlore.dev>
In-Reply-To: <450740@nixpkgs.nixlore.dev>
References: <450740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450740/commits/ae832b573b12a2e0281fa8b8664eefa6a88e0d49
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/project-chip/zap/compare/v2025.02.26...v2025.07.24

Changelog: https://github.com/project-chip/zap/releases/tag/v2025.07.24
---
 ...dont-download-copyfiles-to-copy-files.patch | 18 +++++++++---------
 pkgs/by-name/za/zap-chip/package.nix           |  7 ++++---
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/za/zap-chip/dont-download-copyfiles-to-copy-files.patch b/pkgs/by-name/za/zap-chip/dont-download-copyfiles-to-copy-files.patch
index 6b6e0307f48f..ff47f06f4671 100644
--- a/pkgs/by-name/za/zap-chip/dont-download-copyfiles-to-copy-files.patch
+++ b/pkgs/by-name/za/zap-chip/dont-download-copyfiles-to-copy-files.patch
@@ -1,28 +1,28 @@
 diff --git a/src-script/pack-apack-win-linux.js b/src-script/pack-apack-win-linux.js
-index 0120f9f9..41fcf99c 100644
+index 7eaaedc1..35b41431 100644
 --- a/src-script/pack-apack-win-linux.js
 +++ b/src-script/pack-apack-win-linux.js
-@@ -6,12 +6,12 @@ exports.default = async function (context) {
+@@ -6,13 +6,13 @@ exports.default = async function (context) {
      context.electronPlatformName === 'win32' ||
      context.electronPlatformName === 'linux'
    ) {
--    return scriptUtil.executeCmd({}, 'npx', [
+-    await scriptUtil.executeCmd({}, 'npx', [
 -      'copyfiles',
 -      '-V',
 -      '-f',
--      path.resolve(context.outDir, '../apack.json'),
--      context.appOutDir
-+    return scriptUtil.executeCmd({}, 'install', [
++    await scriptUtil.executeCmd({}, 'install', [
 +      '-m466',
 +      '-v',
 +      '-Dt',
 +      context.appOutDir,
-+      path.resolve(context.outDir, '../apack.json')
+       path.resolve(context.outDir, '../apack.json'),
+       path.resolve(context.outDir, '../src/assets/zap.png'),
+-      context.appOutDir
      ])
+     console.log('Files copied successfully.')
    }
- }
 diff --git a/src-script/script-util.js b/src-script/script-util.js
-index 1897c2b8..9faa5f20 100644
+index 1897c2b8..ed6bba12 100644
 --- a/src-script/script-util.js
 +++ b/src-script/script-util.js
 @@ -181,11 +181,9 @@ async function rebuildBackendIfNeeded() {
diff --git a/pkgs/by-name/za/zap-chip/package.nix b/pkgs/by-name/za/zap-chip/package.nix
index c3f480105e65..12408bcd020a 100644
--- a/pkgs/by-name/za/zap-chip/package.nix
+++ b/pkgs/by-name/za/zap-chip/package.nix
@@ -11,16 +11,16 @@
 
 buildNpmPackage rec {
   pname = "zap-chip";
-  version = "2025.02.26";
+  version = "2025.07.24";
 
   src = fetchFromGitHub {
     owner = "project-chip";
     repo = "zap";
     rev = "v${version}";
-    hash = "sha256-oYw1CxeCr4dUpw7hhXjtB+QwTfBI7rG9jgfxWKZYsSc=";
+    hash = "sha256-MGu4qr+iXqI+GTpThI8yCcjt0KAcEwgJJa7wSnbryco=";
   };
 
-  npmDepsHash = "sha256-dcnJfxgF1S2gyR+wPnBD4AFzix5Sdq2ZqDlXvWAFb8s=";
+  npmDepsHash = "sha256-2AWqqMm91Ql9JA5oqon7H1YUuzJG+Z9c3LpsbQ9HE90=";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
   env.CYPRESS_INSTALL_BINARY = "0";
@@ -84,6 +84,7 @@ buildNpmPackage rec {
   meta = {
     description = "Generic generation engine and user interface for applications and libraries based on Zigbee Cluster Library (ZCL)";
     changelog = "https://github.com/project-chip/zap/releases/tag/v${version}";
+    homepage = "https://github.com/project-chip/zap";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ symphorien ];
     mainProgram = "zap" + lib.optionalString (!withGui) "-cli";
