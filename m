From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: refresh patch
Date: Sat, 14 Mar 2026 22:29:55 +0000
Message-ID: <499933.patch.664fd77e545c@nixpkgs.nixlore.dev>
In-Reply-To: <499933@nixpkgs.nixlore.dev>
References: <499933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499933/commits/664fd77e545c55d140146ece359e716abba095ac
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../karakeep/patches/cache-from-env-not-nix-store.patch   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch b/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
index 7be41dea8e7c..cdae13c94a2e 100644
--- a/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
+++ b/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
@@ -2,13 +2,13 @@ diff --git a/apps/web/.next/standalone/node_modules/next/dist/server/image-optim
 index cba8876..c3d7c43 100644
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
