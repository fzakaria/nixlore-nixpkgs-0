From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixosTests.mysql: clean ups
Date: Wed, 24 Jun 2026 21:00:21 +0000
Message-ID: <535075.patch.2fd02739f9c8@nixpkgs.nixlore.dev>
In-Reply-To: <535075@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075/commits/2fd02739f9c8faa8fd2c359340a26d9e21e10bca
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix test naming
- clean up `useSocketAuth` for non-mariadb flavours as this was
deprecated in #534254
---
 nixos/modules/services/databases/mysql.nix |  2 +-
 nixos/tests/mysql/common.nix               |  5 ++++-
 nixos/tests/mysql/mysql.nix                | 15 +++++++--------
 3 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index cfd7c8c76af3..d046076da878 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -213,7 +213,7 @@ in
       initialScript = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
-        description = "A file containing SQL statements to be executed on the first startup. Can be used for granting certain permissions on the database.";
+        description = "A file containing SQL statements to be executed on the first startup. Can be used for granting certain permissions on the database. Run as superuser.";
       };
 
       ensureDatabases = lib.mkOption {
diff --git a/nixos/tests/mysql/common.nix b/nixos/tests/mysql/common.nix
index c4f14a6dc50d..37500edc61d8 100644
--- a/nixos/tests/mysql/common.nix
+++ b/nixos/tests/mysql/common.nix
@@ -10,5 +10,8 @@
     inherit (pkgs) percona-server_8_4;
   };
   mkTestName =
-    pkg: "mariadb_${builtins.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor pkg.version)}";
+    pkg:
+    "${builtins.replaceStrings [ "-" ] [ "_" ] pkg.pname}_${
+      builtins.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor pkg.version)
+    }";
 }
diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
index 7017e77f9518..4f3208796fca 100644
--- a/nixos/tests/mysql/mysql.nix
+++ b/nixos/tests/mysql/mysql.nix
@@ -33,7 +33,7 @@ let
 
       nodes = {
         ${name} =
-          { pkgs, ... }:
+          { pkgs, config, ... }:
           {
 
             users = {
@@ -61,18 +61,18 @@ let
               # note that using pkgs.writeText here is generally not a good idea,
               # as it will store the password in world-readable /nix/store ;)
               initialScript = pkgs.writeText "mysql-init.sql" (
-                if (!useSocketAuth) then
-                  ''
-                    CREATE USER 'testuser3'@'localhost' IDENTIFIED BY 'secure';
-                    GRANT ALL PRIVILEGES ON testdb3.* TO 'testuser3'@'localhost';
-                  ''
-                else
+                if config.services.mysql.package.pname == "mariadb" then
                   ''
                     ALTER USER root@localhost IDENTIFIED WITH unix_socket;
                     DELETE FROM mysql.user WHERE password = ''' AND plugin = ''';
                     DELETE FROM mysql.user WHERE user = ''';
                     FLUSH PRIVILEGES;
                   ''
+                else
+                  # just some smoketest initial script sql statement
+                  ''
+                    SELECT * FROM mysql.user;
+                  ''
               );
 
               ensureDatabases = [
@@ -185,7 +185,6 @@ lib.mapAttrs (
   _: package:
   makeMySQLTest {
     inherit package;
-    name = builtins.replaceStrings [ "-" ] [ "_" ] package.pname;
     hasMroonga = false;
     useSocketAuth = false;
   }
