From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Sun, 26 Oct 2025 16:32:46 +0000
Message-ID: <455928.patch.d4cb2eb133fe@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928/commits/d4cb2eb133fe08af6445ef2d6a12210b313bb4ff
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/uptime-kuma.nix       |  6 +++++
 .../fix-database-permissions.patch            | 22 +++++++++----------
 pkgs/by-name/up/uptime-kuma/package.nix       | 11 +++-------
 3 files changed, 20 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
index cab1e989c14e..5c2100607c73 100644
--- a/nixos/modules/services/monitoring/uptime-kuma.nix
+++ b/nixos/modules/services/monitoring/uptime-kuma.nix
@@ -25,6 +25,11 @@ in
         example = {
           PORT = "4000";
           NODE_EXTRA_CA_CERTS = lib.literalExpression "config.security.pki.caBundle";
+          UPTIME_KUMA_DB_TYPE = "mariadb";
+          UPTIME_KUMA_DB_HOSTNAME = "localhost";
+          UPTIME_KUMA_DB_NAME = "uptime-kuma";
+          UPTIME_KUMA_DB_USERNAME = "uptime-kuma";
+          UPTIME_KUMA_DB_PASSWORD = "uptime-kuma";
         };
         description = ''
           Additional configuration for Uptime Kuma, see
@@ -42,6 +47,7 @@ in
       NODE_ENV = lib.mkDefault "production";
       HOST = lib.mkDefault "127.0.0.1";
       PORT = lib.mkDefault "3001";
+      UPTIME_KUMA_DB_TYPE = lib.mkDefault "sqlite";
     };
 
     systemd.services.uptime-kuma = {
diff --git a/pkgs/by-name/up/uptime-kuma/fix-database-permissions.patch b/pkgs/by-name/up/uptime-kuma/fix-database-permissions.patch
index 21fc4c59f91c..ad2000591917 100644
--- a/pkgs/by-name/up/uptime-kuma/fix-database-permissions.patch
+++ b/pkgs/by-name/up/uptime-kuma/fix-database-permissions.patch
@@ -1,12 +1,12 @@
-diff --git a/server/server.js b/server/server.js
-index 0c9a45e6..cec31c7c 100644
---- a/server/server.js
-+++ b/server/server.js
-@@ -1583,6 +1583,7 @@ async function initDatabase(testMode = false) {
-     if (! fs.existsSync(Database.path)) {
-         log.info("server", "Copying Database");
-         fs.copyFileSync(Database.templatePath, Database.path);
-+        fs.chmodSync(Database.path, 0o640);
-     }
+diff --git a/server/database.js b/server/database.js
+index d22ceb29..7490be8a 100644
+--- a/server/database.js
++++ b/server/database.js
+@@ -236,6 +236,7 @@ class Database {
+             if (! fs.existsSync(Database.sqlitePath)) {
+                 log.info("server", "Copying Database");
+                 fs.copyFileSync(Database.templatePath, Database.sqlitePath);
++                fs.chmodSync(Database.sqlitePath, 0o640);
+             }
 
-     log.info("server", "Connecting to the Database");
+             const Dialect = require("knex/lib/dialects/sqlite3/index.js");
diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index 087f5c4c35b1..31a04a706a73 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -3,23 +3,22 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  python3,
   nodejs,
   nixosTests,
 }:
 
 buildNpmPackage rec {
   pname = "uptime-kuma";
-  version = "1.23.16";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "louislam";
     repo = "uptime-kuma";
     rev = version;
-    hash = "sha256-+bhKnyZnGd+tNlsxvP96I9LXOca8FmOPhIFHp7ijmyA=";
+    hash = "sha256-zW5sl1g96PvDK3S6XhJ6F369/NSnvU9uSQORCQugfvs=";
   };
 
-  npmDepsHash = "sha256-5i1NxwHqOahkioyM4wSu2X5KeMu7CdC4BqoUooAshn4=";
+  npmDepsHash = "sha256-EmSZJUbtD4FW7Rzdpue6/bV8oZt7RUL11tFBXGJQthg=";
 
   patches = [
     # Fixes the permissions of the database being not set correctly
@@ -27,10 +26,6 @@ buildNpmPackage rec {
     ./fix-database-permissions.patch
   ];
 
-  nativeBuildInputs = [ python3 ];
-
-  CYPRESS_INSTALL_BINARY = 0; # Stops Cypress from trying to download binaries
-
   postInstall = ''
     cp -r dist $out/lib/node_modules/uptime-kuma/
 
