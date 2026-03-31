From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] librechat: use `LIBRECHAT_LOG_DIR` env var with fallback instead of patch
Date: Tue, 31 Mar 2026 14:10:19 +0000
Message-ID: <505363.patch.96a28df6b482@nixpkgs.nixlore.dev>
In-Reply-To: <505363@nixpkgs.nixlore.dev>
References: <505363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505363/commits/96a28df6b4822bfe03e8fcb79b4761f7034bdbdd
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based on 03ae70618aaeb9bb0ac34a8db65374f9db6c4a3e but without
the module-specific changes.

Not-cherry-picked-because: The original commit includes module changes,
but the module does not exist on 25.11.
---
 pkgs/by-name/li/librechat/0002-logs.patch     | 26 -------------------
 .../li/librechat/0002-upload-paths.patch      | 21 +++++++++++++++
 .../li/librechat/0003-upload-paths.patch      | 21 ---------------
 pkgs/by-name/li/librechat/package.nix         | 18 +++++++------
 4 files changed, 31 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/li/librechat/0002-logs.patch
 create mode 100644 pkgs/by-name/li/librechat/0002-upload-paths.patch
 delete mode 100644 pkgs/by-name/li/librechat/0003-upload-paths.patch

diff --git a/pkgs/by-name/li/librechat/0002-logs.patch b/pkgs/by-name/li/librechat/0002-logs.patch
deleted file mode 100644
index dab413703655..000000000000
--- a/pkgs/by-name/li/librechat/0002-logs.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/api/config/meiliLogger.js b/api/config/meiliLogger.js
-index 398672da5..fcd6864f8 100644
---- a/api/config/meiliLogger.js
-+++ b/api/config/meiliLogger.js
-@@ -26,7 +26,7 @@ const getLogDir = () => {
-   }
- 
-   // Local development: use api/logs relative to this file
--  return path.join(__dirname, '..', 'logs');
-+  return path.join('.', 'logs');
- };
- 
- const logDir = getLogDir();
-diff --git a/api/config/winston.js b/api/config/winston.js
-index 93b84f7c4..4276bd6c2 100644
---- a/api/config/winston.js
-+++ b/api/config/winston.js
-@@ -27,7 +27,7 @@ const getLogDir = () => {
-   }
- 
-   // Local development: use api/logs relative to this file
--  return path.join(__dirname, '..', 'logs');
-+  return path.join('.', 'logs');
- };
- 
- const logDir = getLogDir();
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
diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index d56f0836f99c..14c7b50086a7 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -27,14 +27,9 @@ buildNpmPackage (finalAttrs: {
     # Also, we set the `bin` property to the server script to benefit from the
     # auto-generated wrapper.
     ./0001-npm-pack.patch
-    # LibreChat tries writing logs to the package directory, which is immutable
-    # in our case. We patch the log directory to target the current working directory
-    # instead, which in case of NixOS will be the service's data directory.
-    ./0002-logs.patch
-    # Similarly to the logs, user uploads are by default written to the package
-    # directory as well. Again, we patch this to be relative to the current working
-    # directory instead.
-    ./0003-upload-paths.patch
+    # User uploads are by default written to the package directory as well.
+    # We patch this to be relative to the current working directory instead.
+    ./0002-upload-paths.patch
   ];
 
   npmDepsFetcherVersion = 2;
@@ -52,6 +47,13 @@ buildNpmPackage (finalAttrs: {
   npmBuildScript = "frontend";
   npmPruneFlags = [ "--production" ];
 
+  makeWrapperArgs = [
+    # Upstream defaults to the immutable package directory.
+    # As a functioning default, we set this to the current working directory (through a relative logs path),
+    # but make it easy for the module to override.
+    "--set-default LIBRECHAT_LOG_DIR ./logs"
+  ];
+
   # npmConfigHook only patches the root node_modules
   postConfigure = ''
     patchShebangs client/node_modules
