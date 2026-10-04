From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karakeep: 0.32.0 -> 0.33.0
Date: Sun, 04 Oct 2026 00:26:04 +0000
Message-ID: <570007.patch.49507e84e18e@nixpkgs.nixlore.dev>
In-Reply-To: <570007@nixpkgs.nixlore.dev>
References: <570007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570007/commits/49507e84e18ed3489756e902d04921a92e1d1fa0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/karakeep-app/karakeep/compare/cli/v0.32.0...cli/v0.33.0

Changelog: https://github.com/karakeep-app/karakeep/releases/tag/v0.33.1
(cherry picked from commit b14e7c409ce54a0d0b78eb98b3ce1cdf9ef50a56)
---
 pkgs/by-name/ka/karakeep/package.nix               | 14 +++++++-------
 .../patches/cache-from-env-not-nix-store.patch     |  8 ++++----
 .../karakeep/patches/dont-lock-pnpm-version.patch  |  6 +++---
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 1beeec9e8f5f..d1188efcc6c6 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -11,20 +11,20 @@
   python3,
   srcOnly,
   removeReferencesTo,
-  pnpm_9,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   versionCheckHook,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "karakeep";
-  version = "0.32.0";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "karakeep-app";
     repo = "karakeep";
     tag = "cli/v${finalAttrs.version}";
-    hash = "sha256-P88DQi0T7tmBH7cjs8/Hz77bU0oG7u67XPoLsdePNhI=";
+    hash = "sha256-WL4M2rpbIDUTUUCuw2T5tG4VCMGZaLsWq+BCAQBa2Sc=";
   };
 
   patches = [
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs_22
     node-gyp
     pnpmConfigHook
-    pnpm_9
+    pnpm_11
   ];
 
   buildInputs = [
@@ -60,9 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    pnpm = pnpm_9;
-    fetcherVersion = 3;
-    hash = "sha256-aT4JPx3iYw4kw8GHXKWMnelSVT0q2S3PK8DgSCQCyKQ=";
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-JhD1soZj8l6ZVtTOSZc1lMfWfi3R0PU/SsVHEvr50PI=";
   };
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch b/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
index cdae13c94a2e..6366280c44e0 100644
--- a/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
+++ b/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
@@ -5,10 +5,10 @@ index cba8876..c3d7c43 100644
 @@ -495,7 +495,8 @@ class ImageOptimizerCache {
          ]);
      }
-     constructor({ distDir, nextConfig }){
--        this.cacheDir = (0, _path.join)(distDir, 'cache', 'images');
+     constructor({ distDir, nextConfig, cacheHandler }){
+-        this.cacheDir = (0, _path.join)(/* turbopackIgnore: true */ distDir, 'cache', 'images');
 +        const cacheDir = process.env['NEXT_CACHE_DIR'] || (0, _path.join)(distDir, 'cache');
 +        this.cacheDir = (0, _path.join)(cacheDir, 'images');
          this.nextConfig = nextConfig;
-     }
-     async get(cacheKey) {
+         this.cacheHandler = cacheHandler;
+         // Eagerly start LRU initialization for filesystem cache
diff --git a/pkgs/by-name/ka/karakeep/patches/dont-lock-pnpm-version.patch b/pkgs/by-name/ka/karakeep/patches/dont-lock-pnpm-version.patch
index b9e5609b33f0..10e0e7d3d3cf 100644
--- a/pkgs/by-name/ka/karakeep/patches/dont-lock-pnpm-version.patch
+++ b/pkgs/by-name/ka/karakeep/patches/dont-lock-pnpm-version.patch
@@ -5,6 +5,6 @@ requirement.
 ---
 --- a/package.json
 +++ b/package.json
-@@ -40 +40 @@
--  "packageManager": "pnpm@9.15.9",
-+  "packageManager": "pnpm",
+@@ -41 +41 @@
+-  "packageManager": "pnpm@11.2.1"
++  "packageManager": "pnpm"
