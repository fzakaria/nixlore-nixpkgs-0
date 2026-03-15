From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librechat: 0.8.0 -> 0.8.3
Date: Sun, 15 Mar 2026 17:38:12 +0000
Message-ID: <500160.patch.b1f8553abfa1@nixpkgs.nixlore.dev>
In-Reply-To: <500160@nixpkgs.nixlore.dev>
References: <500160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500160/commits/b1f8553abfa1344692f5dc7090dc8d2962a6d70e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-31944 and CVE-2026-31949

Changelogs:

- https://github.com/danny-avila/LibreChat/releases/tag/v0.8.3
- https://github.com/danny-avila/LibreChat/releases/tag/v0.8.2
- https://github.com/danny-avila/LibreChat/releases/tag/v0.8.1
---
 pkgs/by-name/li/librechat/0001-npm-pack.patch | 17 ++---
 pkgs/by-name/li/librechat/0002-logs.patch     | 26 -------
 .../li/librechat/0002-upload-paths.patch      | 21 ++++++
 .../li/librechat/0003-upload-paths.patch      | 21 ------
 .../li/librechat/0004-fix-deps-v080.patch     | 68 -------------------
 pkgs/by-name/li/librechat/package.nix         | 28 ++------
 6 files changed, 37 insertions(+), 144 deletions(-)
 delete mode 100644 pkgs/by-name/li/librechat/0002-logs.patch
 create mode 100644 pkgs/by-name/li/librechat/0002-upload-paths.patch
 delete mode 100644 pkgs/by-name/li/librechat/0003-upload-paths.patch
 delete mode 100644 pkgs/by-name/li/librechat/0004-fix-deps-v080.patch

diff --git a/pkgs/by-name/li/librechat/0001-npm-pack.patch b/pkgs/by-name/li/librechat/0001-npm-pack.patch
index 880c67d03c2e..06b8671b3810 100644
--- a/pkgs/by-name/li/librechat/0001-npm-pack.patch
+++ b/pkgs/by-name/li/librechat/0001-npm-pack.patch
@@ -1,12 +1,11 @@
 diff --git a/package.json b/package.json
-index 2131951..91e4846 100644
+index ecbede482..e8aad9907 100644
 --- a/package.json
 +++ b/package.json
-@@ -114,5 +114,15 @@
-       "admin/",
-       "packages/"
-     ]
-+  },
+@@ -8,6 +8,16 @@
+     "client",
+     "packages/*"
+   ],
 +  "files": [
 +    "api",
 +    "client/dist",
@@ -16,5 +15,7 @@ index 2131951..91e4846 100644
 +  ],
 +  "bin": {
 +    "librechat-server": "api/server/index.js"
-   }
- }
++  },
+   "scripts": {
+     "update": "node config/update.js",
+     "add-balance": "node config/add-balance.js",
diff --git a/pkgs/by-name/li/librechat/0002-logs.patch b/pkgs/by-name/li/librechat/0002-logs.patch
deleted file mode 100644
index 64cc268277c3..000000000000
--- a/pkgs/by-name/li/librechat/0002-logs.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/api/config/meiliLogger.js b/api/config/meiliLogger.js
-index 195b387..d445e54 100644
---- a/api/config/meiliLogger.js
-+++ b/api/config/meiliLogger.js
-@@ -2,7 +2,7 @@ const path = require('path');
- const winston = require('winston');
- require('winston-daily-rotate-file');
- 
--const logDir = path.join(__dirname, '..', 'logs');
-+const logDir = path.join('.', 'logs');
- 
- const { NODE_ENV } = process.env;
- 
-diff --git a/api/config/winston.js b/api/config/winston.js
-index 8f51b99..2ebd041 100644
---- a/api/config/winston.js
-+++ b/api/config/winston.js
-@@ -3,7 +3,7 @@ const winston = require('winston');
- require('winston-daily-rotate-file');
- const { redactFormat, redactMessage, debugTraverse, jsonTruncateFormat } = require('./parsers');
- 
--const logDir = path.join(__dirname, '..', 'logs');
-+const logDir = path.join('.', 'logs');
- 
- const { NODE_ENV, DEBUG_LOGGING = true, DEBUG_CONSOLE = false, CONSOLE_JSON = false } = process.env;
- 
\ No newline at end of file
diff --git a/pkgs/by-name/li/librechat/0002-upload-paths.patch b/pkgs/by-name/li/librechat/0002-upload-paths.patch
new file mode 100644
index 000000000000..cbba178f2bf9
--- /dev/null
+++ b/pkgs/by-name/li/librechat/0002-upload-paths.patch
@@ -0,0 +1,21 @@
+diff --git a/api/config/paths.js b/api/config/paths.js
+index 165e9e6..fc85083 100644
+--- a/api/config/paths.js
++++ b/api/config/paths.js
+@@ -2,13 +2,13 @@ const path = require('path');
+ 
+ module.exports = {
+   root: path.resolve(__dirname, '..', '..'),
+-  uploads: path.resolve(__dirname, '..', '..', 'uploads'),
++  uploads: path.resolve('.', 'uploads'),
+   clientPath: path.resolve(__dirname, '..', '..', 'client'),
+   dist: path.resolve(__dirname, '..', '..', 'client', 'dist'),
+-  publicPath: path.resolve(__dirname, '..', '..', 'client', 'public'),
++  publicPath: path.resolve('.'),
+   fonts: path.resolve(__dirname, '..', '..', 'client', 'public', 'fonts'),
+   assets: path.resolve(__dirname, '..', '..', 'client', 'public', 'assets'),
+-  imageOutput: path.resolve(__dirname, '..', '..', 'client', 'public', 'images'),
++  imageOutput: path.resolve('.', 'images'),
+   structuredTools: path.resolve(__dirname, '..', 'app', 'clients', 'tools', 'structured'),
+   pluginManifest: path.resolve(__dirname, '..', 'app', 'clients', 'tools', 'manifest.json'),
+ };
diff --git a/pkgs/by-name/li/librechat/0003-upload-paths.patch b/pkgs/by-name/li/librechat/0003-upload-paths.patch
deleted file mode 100644
index cbba178f2bf9..000000000000
--- a/pkgs/by-name/li/librechat/0003-upload-paths.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/api/config/paths.js b/api/config/paths.js
-index 165e9e6..fc85083 100644
---- a/api/config/paths.js
-+++ b/api/config/paths.js
-@@ -2,13 +2,13 @@ const path = require('path');
- 
- module.exports = {
-   root: path.resolve(__dirname, '..', '..'),
--  uploads: path.resolve(__dirname, '..', '..', 'uploads'),
-+  uploads: path.resolve('.', 'uploads'),
-   clientPath: path.resolve(__dirname, '..', '..', 'client'),
-   dist: path.resolve(__dirname, '..', '..', 'client', 'dist'),
--  publicPath: path.resolve(__dirname, '..', '..', 'client', 'public'),
-+  publicPath: path.resolve('.'),
-   fonts: path.resolve(__dirname, '..', '..', 'client', 'public', 'fonts'),
-   assets: path.resolve(__dirname, '..', '..', 'client', 'public', 'assets'),
--  imageOutput: path.resolve(__dirname, '..', '..', 'client', 'public', 'images'),
-+  imageOutput: path.resolve('.', 'images'),
-   structuredTools: path.resolve(__dirname, '..', 'app', 'clients', 'tools', 'structured'),
-   pluginManifest: path.resolve(__dirname, '..', 'app', 'clients', 'tools', 'manifest.json'),
- };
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
index f29974398304..4b2df74aea04 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -13,13 +13,13 @@
 
 buildNpmPackage rec {
   pname = "librechat";
-  version = "0.8.0";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "danny-avila";
     repo = "LibreChat";
     tag = "v${version}";
-    hash = "sha256-DTmb9J2nsMy6f+V6BgRtFgpTwOi9OQnvikSx4QZQ0HI=";
+    hash = "sha256-91VQg+dN6nYNWywUsoQZ1SXPT2Vyc0X6j9irKcm5/fM=";
   };
 
   patches = [
@@ -30,28 +30,14 @@ buildNpmPackage rec {
     # Also, we set the `bin` property to the server script to benefit from the
     # auto-generated wrapper.
     ./0001-npm-pack.patch
-    # LibreChat tries writing logs to the package directory, which is immutable
-    # in our case. We patch the log directory to target the current working directory
+    # LibreChat tries writing user uploads logs to the package directory, which is immutable
+    # in our case. We patch the upload directory to target the current working directory
     # instead, which in case of NixOS will be the service's data directory.
-    ./0002-logs.patch
-    # Similarly to the logs, user uploads are by default written to the package
-    # directory as well. Again, we patch this to be relative to the current working
-    # directory instead.
-    ./0003-upload-paths.patch
-    # The npm dependencies are causing issues with the build. The package @testing-library/react
-    # appears to not be included in NPM deps, even though it is present in the project
-    # This patch fixes this by placing the dependency in different files and regenerating the
-    # lock file.
-    ./0004-fix-deps-v080.patch
+    ./0002-upload-paths.patch
   ];
 
-  npmDepsHash = "sha256-97cEw6VD7FoVayrxClHuS1iUcQmDw7/aUoUV6ektvOY=";
-  npmDeps = fetchNpmDeps {
-    inherit src;
-    name = "${pname}-${version}-npm-deps-patched";
-    hash = npmDepsHash;
-    patches = [ ./0004-fix-deps-v080.patch ];
-  };
+  npmDepsHash = "sha256-gUUbEZ9tR6ozLmcxwxmaAlE7eampEhhQTmuPsDCypO8=";
+  npmDepsFetcherVersion = 2;
 
   # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
   nodejs = nodejs_22;
