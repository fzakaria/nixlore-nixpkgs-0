From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] homepage-dashboard: 1.3.2 -> 1.4.3
Date: Mon, 04 Aug 2025 12:28:32 +0000
Message-ID: <430906.patch.8628f797b96d@nixpkgs.nixlore.dev>
In-Reply-To: <430906@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906/commits/8628f797b96d623cfadda6d6c93c13eb5e85c12d
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ho/homepage-dashboard/package.nix |  6 +-
 .../prerender_cache_path.patch                | 82 +++++++------------
 2 files changed, 33 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 601da8cb8c88..210c919e9cc8 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "homepage-dashboard";
-  version = "1.3.2";
+  version = "1.4.3";
 
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-45Z2XS+ij6J6WSCb9/oDQa2eC9wKu+D7ncYwcB6K5gQ=";
+    hash = "sha256-ib2sErgz1FPnHxmUE8LD/tD1smNcOc0/Ljncl+E9YdM=";
   };
 
   # This patch ensures that the cache implementation respects the env
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       ;
     fetcherVersion = 1;
-    hash = "sha256-aPkXHKG3vDsfYqYx9q9+2wZhuFqmPcXdoBqOfAvW9oA=";
+    hash = "sha256-IYmAl4eHR0jVpQJfxQRlOBTIbrrjS+dnJpUsl8ee6y4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch b/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
index 2476c65ade35..15bf300ba93b 100644
--- a/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
+++ b/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
@@ -1,8 +1,8 @@
-diff --git a/package.json b/package.json
-index bb093c43..deeb4b8b 100644
---- a/package.json
-+++ b/package.json
-@@ -66,6 +66,9 @@
+diff --git c/package.json i/package.json
+index 536d73bf..565de99e 100644
+--- c/package.json
++++ i/package.json
+@@ -73,6 +73,9 @@
    "pnpm": {
      "onlyBuiltDependencies": [
        "sharp"
@@ -13,14 +13,14 @@ index bb093c43..deeb4b8b 100644
 +    }
    }
  }
-diff --git a/patches/next.patch b/patches/next.patch
+diff --git c/patches/next.patch i/patches/next.patch
 new file mode 100644
-index 00000000..dd1d8b7c
+index 00000000..52266e70
 --- /dev/null
-+++ b/patches/next.patch
++++ i/patches/next.patch
 @@ -0,0 +1,13 @@
 +diff --git a/dist/server/lib/incremental-cache/file-system-cache.js b/dist/server/lib/incremental-cache/file-system-cache.js
-+index c5bbdefd8aa2e97df91df00d1686d63fe54c8c0d..4dcdd8760e5ed135f7509c289abb33b5005ed470 100644
++index 0b6b2b30f29fbe60eec331c83f81b712c61f18b7..36572d52414927b2b092182c19940ec23cfec313 100644
 +--- a/dist/server/lib/incremental-cache/file-system-cache.js
 ++++ b/dist/server/lib/incremental-cache/file-system-cache.js
 +@@ -24,7 +24,7 @@ class FileSystemCache {
@@ -30,19 +30,19 @@ index 00000000..dd1d8b7c
 +-        this.serverDistDir = ctx.serverDistDir;
 ++        this.serverDistDir = require("path").join((process.env.NIXPKGS_HOMEPAGE_CACHE_DIR || "/var/cache/homepage-dashboard"), "homepage");
 +         this.revalidatedTags = ctx.revalidatedTags;
-+         this.debug = !!process.env.NEXT_PRIVATE_DEBUG_CACHE;
 +         if (ctx.maxMemoryCacheSize) {
-diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index e3387dea..05918fa6 100644
---- a/pnpm-lock.yaml
-+++ b/pnpm-lock.yaml
++             if (!FileSystemCache.memoryCache) {
+diff --git c/pnpm-lock.yaml i/pnpm-lock.yaml
+index c7887131..55604102 100644
+--- c/pnpm-lock.yaml
++++ i/pnpm-lock.yaml
 @@ -4,6 +4,11 @@ settings:
    autoInstallPeers: true
    excludeLinksFromLockfile: false
  
 +patchedDependencies:
 +  next:
-+    hash: 9673472f3289a59e3cf64a56303c75752c2556c0d74d2a648eca3576b2695cab
++    hash: ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666
 +    path: patches/next.patch
 +
  importers:
@@ -51,61 +51,39 @@ index e3387dea..05918fa6 100644
 @@ -52,10 +57,10 @@ importers:
          version: 1.2.2
        next:
-         specifier: ^15.3.1
--        version: 15.3.1(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+        version: 15.3.1(patch_hash=9673472f3289a59e3cf64a56303c75752c2556c0d74d2a648eca3576b2695cab)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+         specifier: ^15.4.5
+-        version: 15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++        version: 15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        next-i18next:
          specifier: ^12.1.0
--        version: 12.1.0(next@15.3.1(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+        version: 12.1.0(next@15.3.1(patch_hash=9673472f3289a59e3cf64a56303c75752c2556c0d74d2a648eca3576b2695cab)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+-        version: 12.1.0(next@15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++        version: 12.1.0(next@15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        ping:
          specifier: ^0.4.4
          version: 0.4.4
-@@ -98,10 +103,6 @@ importers:
-       xml-js:
-         specifier: ^1.6.11
-         version: 1.6.11
--    optionalDependencies:
--      osx-temperature-sensor:
--        specifier: ^1.0.8
--        version: 1.0.8
-     devDependencies:
-       '@tailwindcss/forms':
-         specifier: ^0.5.10
-@@ -151,6 +152,10 @@ importers:
-       typescript:
-         specifier: ^5.7.3
-         version: 5.7.3
-+    optionalDependencies:
-+      osx-temperature-sensor:
-+        specifier: ^1.0.8
-+        version: 1.0.8
- 
- packages:
- 
-@@ -4901,7 +4906,7 @@ snapshots:
+@@ -5060,7 +5065,7 @@ snapshots:
  
    natural-compare@1.4.0: {}
  
--  next-i18next@12.1.0(next@15.3.1(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
-+  next-i18next@12.1.0(next@15.3.1(patch_hash=9673472f3289a59e3cf64a56303c75752c2556c0d74d2a648eca3576b2695cab)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
+-  next-i18next@12.1.0(next@15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
++  next-i18next@12.1.0(next@15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1))(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
      dependencies:
        '@babel/runtime': 7.26.9
        '@types/hoist-non-react-statics': 3.3.6
-@@ -4909,14 +4914,14 @@ snapshots:
+@@ -5068,14 +5073,14 @@ snapshots:
        hoist-non-react-statics: 3.3.2
        i18next: 21.10.0
        i18next-fs-backend: 1.2.0
--      next: 15.3.1(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
-+      next: 15.3.1(patch_hash=9673472f3289a59e3cf64a56303c75752c2556c0d74d2a648eca3576b2695cab)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
+-      next: 15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
++      next: 15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
        react: 18.3.1
        react-i18next: 11.18.6(i18next@21.10.0)(react-dom@18.3.1(react@18.3.1))(react@18.3.1)
      transitivePeerDependencies:
        - react-dom
        - react-native
  
--  next@15.3.1(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
-+  next@15.3.1(patch_hash=9673472f3289a59e3cf64a56303c75752c2556c0d74d2a648eca3576b2695cab)(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
+-  next@15.4.5(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
++  next@15.4.5(patch_hash=ec4324097eadbe8364e1a29668eeea85c2b267b7028a2be86a59a926fbd46666)(react-dom@18.3.1(react@18.3.1))(react@18.3.1):
      dependencies:
-       '@next/env': 15.3.1
-       '@swc/counter': 0.1.3
+       '@next/env': 15.4.5
+       '@swc/helpers': 0.5.15
