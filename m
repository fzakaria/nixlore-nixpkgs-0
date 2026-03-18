From: "Eric Roberts" <eric@ericroberts.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: use substituteInPlace for cache behavior
Date: Wed, 18 Mar 2026 01:41:58 +0000
Message-ID: <500893.patch.6a044b9a3a98@nixpkgs.nixlore.dev>
In-Reply-To: <500893@nixpkgs.nixlore.dev>
References: <500893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500893/commits/6a044b9a3a981dd9da649574d7cd8c3ce31c7b38
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karakeep/package.nix               | 11 +++++------
 .../patches/cache-from-env-not-nix-store.patch     | 14 --------------
 2 files changed, 5 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index c4c19194f9ef..3455e7397dd4 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -96,15 +96,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  preInstall = ''
-    # provide a environment variable to override the cache directory
-    # https://github.com/vercel/next.js/discussions/58864
-    patch -p1 -i ${./patches/cache-from-env-not-nix-store.patch}
-  '';
-
   installPhase = ''
     runHook preInstall
 
+    # Provide an environment variable to override the cache directory.
+    # https://github.com/vercel/next.js/discussions/58864
+    substituteInPlace apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js \
+      --replace '_path.join)(distDir,' '_path.join)(process.env["NEXT_CACHE_DIR"] || distDir,'
+
     mkdir -p $out/share/doc/karakeep
     cp README.md LICENSE $out/share/doc/karakeep
 
diff --git a/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch b/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
deleted file mode 100644
index cdae13c94a2e..000000000000
--- a/pkgs/by-name/ka/karakeep/patches/cache-from-env-not-nix-store.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js b/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js
-index cba8876..c3d7c43 100644
---- a/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js
-+++ b/apps/web/.next/standalone/node_modules/next/dist/server/image-optimizer.js
-@@ -495,7 +495,8 @@ class ImageOptimizerCache {
-         ]);
-     }
-     constructor({ distDir, nextConfig }){
--        this.cacheDir = (0, _path.join)(distDir, 'cache', 'images');
-+        const cacheDir = process.env['NEXT_CACHE_DIR'] || (0, _path.join)(distDir, 'cache');
-+        this.cacheDir = (0, _path.join)(cacheDir, 'images');
-         this.nextConfig = nextConfig;
-     }
-     async get(cacheKey) {
