From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gancio: use nodejs 24
Date: Mon, 09 Nov 2026 08:25:55 +0000
Message-ID: <585316.patch.33396f60c46a@nixpkgs.nixlore.dev>
In-Reply-To: <585316@nixpkgs.nixlore.dev>
References: <585316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585316/commits/33396f60c46af107a18ad7ed20aebf9d4ffdffa7
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cf. https://github.com/NixOS/nixpkgs/issues/581880
---
 pkgs/by-name/ga/gancio/allow-nodejs-24.patch          | 11 +++++++++++
 pkgs/by-name/ga/gancio/package.nix                    |  6 ++++--
 .../ga/gancio/plugin-telegram-bridge/default.nix      |  4 ++--
 3 files changed, 17 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ga/gancio/allow-nodejs-24.patch

diff --git a/pkgs/by-name/ga/gancio/allow-nodejs-24.patch b/pkgs/by-name/ga/gancio/allow-nodejs-24.patch
new file mode 100644
index 000000000000..1af31dc41152
--- /dev/null
+++ b/pkgs/by-name/ga/gancio/allow-nodejs-24.patch
@@ -0,0 +1,11 @@
+--- a/package.json
++++ b/package.json
+@@ -34,7 +34,7 @@
+     "yarn.lock"
+   ],
+   "engines": {
+-    "node": ">=14 <=23"
++    "node": ">=14 <=24"
+   },
+   "dependencies": {
+     "@atproto/api": "^0.17.2",
diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
index 29c2fa4aaa5d..bcffbc0f362b 100644
--- a/pkgs/by-name/ga/gancio/package.nix
+++ b/pkgs/by-name/ga/gancio/package.nix
@@ -8,7 +8,7 @@
   yarnConfigHook,
   yarnBuildHook,
   yarnInstallHook,
-  nodejs-slim_22,
+  nodejs-slim_24,
   pkg-config,
 
   vips,
@@ -21,7 +21,7 @@
 let
   # The latest nodejs is always used in yarn, leading to build issues when it's
   # different from the pinned one.
-  nodejs = nodejs-slim_22;
+  nodejs = nodejs-slim_24;
   yarnConfigHook' = yarnConfigHook.override {
     yarn = yarn.override { inherit nodejs; };
   };
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2WXibjUHKK1jM5FEwgY9QpgIINQ6bG6KC3FV2Q9JlwQ=";
   };
 
+  patches = [ ./allow-nodejs-24.patch ];
+
   offlineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
     hash = "sha256-N53GctXhKH04rO+N8Tshln6bU+QuOyZPEuJf8hC0wHk=";
diff --git a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix b/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
index 9e5f33a67b5f..59d0633769b8 100644
--- a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
+++ b/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
@@ -6,14 +6,14 @@
   yarn,
   yarnConfigHook,
   yarnInstallHook,
-  nodejs_22,
+  nodejs-slim_24,
   nix-update-script,
 }:
 
 let
   # The latest nodejs is always used in yarn, leading to build issues when it's
   # different from the pinned one.
-  nodejs = nodejs_22;
+  nodejs = nodejs-slim_24;
   yarnConfigHook' = yarnConfigHook.override {
     yarn = yarn.override { inherit nodejs; };
   };
