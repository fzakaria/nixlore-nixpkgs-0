From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: fix cache-from-env-not-nix-store.patch
Date: Sun, 15 Mar 2026 13:30:47 +0000
Message-ID: <500064.patch.1faaff2e9ed6@nixpkgs.nixlore.dev>
In-Reply-To: <500064@nixpkgs.nixlore.dev>
References: <500064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500064/commits/1faaff2e9ed6bc648960767662ca6af53d181a54
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in #416531

closes #499893
---
 .../patches/cache-from-env-not-nix-store.patch         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch b/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
index 7be41dea8e7c..3c09727ede78 100644
--- a/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
+++ b/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
@@ -1,14 +1,14 @@
 diff --git a/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js b/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js
-index cba8876..c3d7c43 100644
+index 3989ecc..c320328 100644
 --- a/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js
 +++ b/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js
-@@ -409,7 +409,8 @@ class ImageOptimizerCache {
+@@ -495,7 +495,8 @@ class ImageOptimizerCache {
          ]);
      }
      constructor({ distDir, nextConfig }){
--        this.cacheDir = (0, _path.join)(distDir, "cache", "images");
-+        const cacheDir = process.env["NEXT_CACHE_DIR"] || (0, _path.join)(distDir, "cache");
-+        this.cacheDir = (0, _path.join)(cacheDir, "images");
+-        this.cacheDir = (0, _path.join)(distDir, 'cache', 'images');
++        const cacheDir = process.env['NEXT_CACHE_DIR'] || (0, _path.join)(distDir, 'cache');
++        this.cacheDir = (0, _path.join)(cacheDir, 'images');
          this.nextConfig = nextConfig;
      }
      async get(cacheKey) {
