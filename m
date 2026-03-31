From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] librechat: replace npm deps patch with fetcher version 2
Date: Tue, 31 Mar 2026 14:10:15 +0000
Message-ID: <505363.patch.f2c017e0eb60@nixpkgs.nixlore.dev>
In-Reply-To: <505363@nixpkgs.nixlore.dev>
References: <505363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505363/commits/f2c017e0eb600edb2f5ad6483fe41ddf4799b3bc
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a0dbe468f37618f918ff399f146581b9e4d2683)
---
 .../li/librechat/0004-fix-deps-v080.patch     | 68 -------------------
 pkgs/by-name/li/librechat/package.nix         | 15 +---
 2 files changed, 2 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/li/librechat/0004-fix-deps-v080.patch

diff --git a/pkgs/by-name/li/librechat/0004-fix-deps-v080.patch b/pkgs/by-name/li/librechat/0004-fix-deps-v080.patch
deleted file mode 100644
index 4f76cd8cb7f8..000000000000
--- a/pkgs/by-name/li/librechat/0004-fix-deps-v080.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-diff --git a/client/package.json b/client/package.json
-index f96aefa2d..ef3050f72 100644
---- a/client/package.json
-+++ b/client/package.json
-@@ -121,7 +121,7 @@
-     "@tanstack/react-query-devtools": "^4.29.0",
-     "@testing-library/dom": "^9.3.0",
-     "@testing-library/jest-dom": "^5.16.5",
--    "@testing-library/react": "^14.0.0",
-+    "@testing-library/react": "^14.3.1",
-     "@testing-library/user-event": "^14.4.3",
-     "@types/jest": "^29.5.14",
-     "@types/js-cookie": "^3.0.6",
-diff --git a/package-lock.json b/package-lock.json
-index 5b484fd55..7cbc13f49 100644
---- a/package-lock.json
-+++ b/package-lock.json
-@@ -20,6 +20,7 @@
-         "@eslint/js": "^9.20.0",
-         "@microsoft/eslint-formatter-sarif": "^3.1.0",
-         "@playwright/test": "^1.50.1",
-+        "@testing-library/react": "^14.3.1",
-         "@types/react-virtualized": "^9.22.0",
-         "caniuse-lite": "^1.0.30001741",
-         "cross-env": "^7.0.3",
-@@ -2718,7 +2719,7 @@
-         "@tanstack/react-query-devtools": "^4.29.0",
-         "@testing-library/dom": "^9.3.0",
-         "@testing-library/jest-dom": "^5.16.5",
--        "@testing-library/react": "^14.0.0",
-+        "@testing-library/react": "^14.3.1",
-         "@testing-library/user-event": "^14.4.3",
-         "@types/jest": "^29.5.14",
-         "@types/js-cookie": "^3.0.6",
-@@ -51744,7 +51745,7 @@
-         "@rollup/plugin-replace": "^5.0.5",
-         "@rollup/plugin-terser": "^0.4.4",
-         "@tanstack/react-query": "^4.28.0",
--        "@testing-library/react": "^14.0.0",
-+        "@testing-library/react": "^16.3.0",
-         "@types/react": "^18.2.11",
-         "@types/react-dom": "^18.2.4",
-         "caniuse-lite": "^1.0.30001741",
-diff --git a/package.json b/package.json
-index 693de111d..5e58ab1f0 100644
---- a/package.json
-+++ b/package.json
-@@ -99,6 +99,7 @@
-     "@eslint/js": "^9.20.0",
-     "@microsoft/eslint-formatter-sarif": "^3.1.0",
-     "@playwright/test": "^1.50.1",
-+    "@testing-library/react": "^14.3.1",
-     "@types/react-virtualized": "^9.22.0",
-     "caniuse-lite": "^1.0.30001741",
-     "cross-env": "^7.0.3",
-diff --git a/packages/client/package.json b/packages/client/package.json
-index 71aac0c29..ab6fabca1 100644
---- a/packages/client/package.json
-+++ b/packages/client/package.json
-@@ -75,7 +75,7 @@
-     "@rollup/plugin-replace": "^5.0.5",
-     "@rollup/plugin-terser": "^0.4.4",
-     "@tanstack/react-query": "^4.28.0",
--    "@testing-library/react": "^14.0.0",
-+    "@testing-library/react": "^16.3.0",
-     "@types/react": "^18.2.11",
-     "@types/react-dom": "^18.2.4",
-     "caniuse-lite": "^1.0.30001741",
diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index 1bdedae56441..b8856aa274a1 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildNpmPackage,
-  fetchNpmDeps,
   fetchFromGitHub,
   pkg-config,
   node-gyp,
@@ -36,20 +35,10 @@ buildNpmPackage rec {
     # directory as well. Again, we patch this to be relative to the current working
     # directory instead.
     ./0003-upload-paths.patch
-    # The npm dependencies are causing issues with the build. The package @testing-library/react
-    # appears to not be included in NPM deps, even though it is present in the project
-    # This patch fixes this by placing the dependency in different files and regenerating the
-    # lock file.
-    ./0004-fix-deps-v080.patch
   ];
 
-  npmDepsHash = "sha256-97cEw6VD7FoVayrxClHuS1iUcQmDw7/aUoUV6ektvOY=";
-  npmDeps = fetchNpmDeps {
-    inherit src;
-    name = "${pname}-${version}-npm-deps-patched";
-    hash = npmDepsHash;
-    patches = [ ./0004-fix-deps-v080.patch ];
-  };
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-JXXOJDkh+do8ZOf4KHyiH7igMeC8WkwflMNx1rZRY3g=";
 
   nativeBuildInputs = [
     pkg-config
