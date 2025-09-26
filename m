From: "Parthiv Krishna" <nixpkgs@parthiv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] homepage-dashboard: 1.4.6 -> 1.5.0
Date: Fri, 26 Sep 2025 02:24:26 +0000
Message-ID: <446212.patch.0acbe09f7da7@nixpkgs.nixlore.dev>
In-Reply-To: <446212@nixpkgs.nixlore.dev>
References: <446212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446212/commits/0acbe09f7da730be58a73af2c25681556a32329d
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ho/homepage-dashboard/package.nix |  6 +-
 .../prerender_cache_path.patch                | 60 +++++++++----------
 2 files changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index b5f753af768d..a8aee6571366 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "homepage-dashboard";
-  version = "1.4.6";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ug7cT/HMiOQF6CX6EEFlvgttXFZdRctSTqPAAkun2KU=";
+    hash = "sha256-pbfelNsLHViqw4ef50pSoKbZ70VH6idG+cmH0URNxko=";
   };
 
   # This patch ensures that the cache implementation respects the env
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       ;
     fetcherVersion = 1;
-    hash = "sha256-IYmAl4eHR0jVpQJfxQRlOBTIbrrjS+dnJpUsl8ee6y4=";
+    hash = "sha256-pwh0GzziXgDJOYyUK+u6jXgD1uVUzf/Mpx2thaiXLKM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch b/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
index 15bf300ba93b..3c0da3425908 100644
--- a/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
+++ b/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
@@ -1,10 +1,10 @@
-diff --git c/package.json i/package.json
-index 536d73bf..565de99e 100644
---- c/package.json
-+++ i/package.json
-@@ -73,6 +73,9 @@
-   "pnpm": {
+diff --git a/package.json b/package.json
+index 28b86649..16f71f77 100644
+--- a/package.json
++++ b/package.json
+@@ -74,6 +74,9 @@
      "onlyBuiltDependencies": [
+       "osx-temperature-sensor",
        "sharp"
 -    ]
 +    ],
@@ -13,14 +13,14 @@ index 536d73bf..565de99e 100644
 +    }
    }
  }
-diff --git c/patches/next.patch i/patches/next.patch
+diff --git a/patches/next.patch b/patches/next.patch
 new file mode 100644
-index 00000000..52266e70
+index 00000000..39b17f16
 --- /dev/null
-+++ i/patches/next.patch
++++ b/patches/next.patch
 @@ -0,0 +1,13 @@
 +diff --git a/dist/server/lib/incremental-cache/file-system-cache.js b/dist/server/lib/incremental-cache/file-system-cache.js
-+index 0b6b2b30f29fbe60eec331c83f81b712c61f18b7..36572d52414927b2b092182c19940ec23cfec313 100644
++index cc2cc2506668435d817eaa9f0aa32b568b6aa331..26f0321efcadb4f4255dbd660825759721e799eb 100644
 +--- a/dist/server/lib/incremental-cache/file-system-cache.js
 ++++ b/dist/server/lib/incremental-cache/file-system-cache.js
 +@@ -24,7 +24,7 @@ class FileSystemCache {
@@ -32,17 +32,17 @@ index 00000000..52266e70
 +         this.revalidatedTags = ctx.revalidatedTags;
 +         if (ctx.maxMemoryCacheSize) {
 +             if (!FileSystemCache.memoryCache) {
-diff --git c/pnpm-lock.yaml i/pnpm-lock.yaml
-index c7887131..55604102 100644
---- c/pnpm-lock.yaml
-+++ i/pnpm-lock.yaml
+diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
+index 113bacff..5dde94f0 100644
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
 @@ -4,6 +4,11 @@ settings:
    autoInstallPeers: true
    excludeLinksFromLockfile: false
  
 +patchedDependencies:
 +  next:
-+    hash: ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666
++    hash: 9fc5fd5a09692f0ba1ffb8a979978da9595ed6c3f9bcb0a01205f20fdc39b68c
 +    path: patches/next.patch
 +
  importers:
@@ -51,39 +51,39 @@ index c7887131..55604102 100644
 @@ -52,10 +57,10 @@ importers:
          version: 1.2.2
        next:
-         specifier: ^15.4.5
--        version: 15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+        version: 15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+         specifier: ^15.5.2
+-        version: 15.5.2(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++        version: 15.5.2(patch_hash=9fc5fd5a09692f0ba1ffb8a979978da9595ed6c3f9bcb0a01205f20fdc39b68c)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        next-i18next:
          specifier: ^12.1.0
--        version: 12.1.0(next@15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+        version: 12.1.0(next@15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+-        version: 12.1.0(next@15.5.2(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++        version: 12.1.0(next@15.5.2(patch_hash=9fc5fd5a09692f0ba1ffb8a979978da9595ed6c3f9bcb0a01205f20fdc39b68c)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        ping:
          specifier: ^0.4.4
          version: 0.4.4
-@@ -5060,7 +5065,7 @@ snapshots:
+@@ -5162,7 +5167,7 @@ snapshots:
  
-   natural-compare@1.4.0: {}
+   net@1.0.2: {}
  
--  next-i18next@12.1.0(next@15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
-+  next-i18next@12.1.0(next@15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
+-  next-i18next@12.1.0(next@15.5.2(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
++  next-i18next@12.1.0(next@15.5.2(patch_hash=9fc5fd5a09692f0ba1ffb8a979978da9595ed6c3f9bcb0a01205f20fdc39b68c)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
      dependencies:
        '@babel/runtime': 7.26.9
        '@types/hoist-non-react-statics': 3.3.6
-@@ -5068,14 +5073,14 @@ snapshots:
+@@ -5170,14 +5175,14 @@ snapshots:
        hoist-non-react-statics: 3.3.2
        i18next: 21.10.0
        i18next-fs-backend: 1.2.0
--      next: 15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+      next: 15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+-      next: 15.5.2(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++      next: 15.5.2(patch_hash=9fc5fd5a09692f0ba1ffb8a979978da9595ed6c3f9bcb0a01205f20fdc39b68c)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        react: 18.3.1
        react-i18next: 11.18.6(i18next@21.10.0)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
      transitivePeerDependencies:
        - react-dom
        - react-native
  
--  next@15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
-+  next@15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
+-  next@15.5.2(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
++  next@15.5.2(patch_hash=9fc5fd5a09692f0ba1ffb8a979978da9595ed6c3f9bcb0a01205f20fdc39b68c)(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
      dependencies:
-       '@next/env': 15.4.5
+       '@next/env': 15.5.2
        '@swc/helpers': 0.5.15
