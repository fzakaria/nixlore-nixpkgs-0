From: "PhysShell" <mouse.kcsource@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/davis: make the mysql unix-socket regression test actually regress
Date: Wed, 16 Sep 2026 06:30:09 +0000
Message-ID: <563787.patch.b0c8ffb070bc@nixpkgs.nixlore.dev>
In-Reply-To: <563787@nixpkgs.nixlore.dev>
References: <563787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563787/commits/b0c8ffb070bc5fddf2fae88f7ded6c766508963b
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ramblurr correctly flagged that the machine3 test didn't distinguish the
bug from the fix: with host=localhost, PDO MySQL's own default Unix
socket is used regardless of whether unix_socket is in the DSN, and that
default happens to match /run/mysqld/mysqld.sock in a typical nixpkgs
config. Disabling MySQL's TCP listener (skip-networking) doesn't help,
since the connection was never going over TCP in the first place -- so
the old ?socket= (silently dropped by Doctrine) and the fixed
?unix_socket= both connected identically, via the coincidental default,
and the test passed either way.

Verified this directly against nixpkgs' own php-with-extensions build
(pdo_mysql.so has /run/mysqld/mysqld.sock baked in as its compiled-in
MYSQL_UNIX_ADDR default) before changing anything, and confirmed 127.0.0.1
was not the right fix either: PDO MySQL only honors the unix_socket DSN
parameter when host is "localhost" (or unset) -- any other host value
makes it use TCP unconditionally and ignore unix_socket entirely.

Fixed by giving php-fpm a deliberately invalid pdo_mysql.default_socket
for this node only, while MySQL keeps listening on the real path: the old
`socket` param (dropped by Doctrine) now falls through to that invalid
default and fails to connect; the fixed `unix_socket` param is passed
straight into the PDO DSN and connects regardless of the ini default.
skip-networking is kept as a belt-and-suspenders guard.

Also trimmed both comments per review feedback and dropped the inaccurate
"falls back to TCP" framing (it falls back to PDO's own default socket,
not TCP).

nix-build -A nixosTests.davis.driver builds clean (typecheck+lint pass,
override lands correctly in the generated php.ini); still can't run the
actual VM test locally (no /dev/kvm on this host), same limitation
already disclosed in the PR body.

Assisted-by: Claude Code (claude-sonnet-5)
---
 nixos/modules/services/web-apps/davis.nix |  5 +----
 nixos/tests/davis.nix                     | 23 ++++++++++-------------
 2 files changed, 11 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index de1ba5b2f400..55fe6d2c7db7 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -349,10 +349,7 @@ in
               # specifically the dummy hostname which is overridden by the host query parameter
               then
                 "postgres://${user}@localhost/${db.name}?host=/run/postgresql"
-              # note: Doctrine's PDO MySQL driver only recognizes the query
-              # parameter as `unix_socket`, not `socket` -- the latter is
-              # silently ignored and the connection falls back to TCP. See
-              # Doctrine\DBAL\Driver\PDO\MySQL\Driver::constructPdoDsn().
+              # Doctrine DBAL expects `unix_socket`, not `socket`.
               else if mysqlLocal then
                 "mysql://${user}@localhost/${db.name}?unix_socket=/run/mysqld/mysqld.sock"
               else
diff --git a/nixos/tests/davis.nix b/nixos/tests/davis.nix
index 515fe1b5442d..b6cd4ffa00d9 100644
--- a/nixos/tests/davis.nix
+++ b/nixos/tests/davis.nix
@@ -52,25 +52,17 @@
       };
     };
 
-  # Regression test for the MySQL branch of DATABASE_URL actually connecting
-  # through the local unix socket, rather than silently falling back to TCP:
-  # Doctrine DBAL's PDO MySQL driver only recognizes the query parameter
-  # `unix_socket`, not `socket`. MySQL has no TCP listener at all here, so a
-  # successful request is only possible if davis is actually using the
-  # socket.
+  # Use a deliberately invalid PDO default socket so this test only passes
+  # when Davis supplies the MySQL unix_socket explicitly.
   nodes.machine3 =
-    { config, ... }:
+    { lib, ... }:
     {
-      virtualisation = {
-        memorySize = 512;
-      };
+      virtualisation.memorySize = 512;
 
       services.davis = {
         enable = true;
         hostname = "davis.example.com";
-        database = {
-          driver = "mysql";
-        };
+        database.driver = "mysql";
         mail = {
           dsnFile = "${pkgs.writeText "davisMailDns" "smtp://username:password@example.com:25"}";
           inviteFromAddress = "dav@example.com";
@@ -79,6 +71,11 @@
         appSecretFile = "${pkgs.writeText "davisAppSecret" "52882ef142066e09ab99ce816ba72522e789505caba224"}";
         adminPasswordFile = "${pkgs.writeText "davisAdminPass" "nixos"}";
       };
+
+      services.phpfpm.pools.davis.phpOptions = lib.mkAfter ''
+        pdo_mysql.default_socket = /run/mysqld/does-not-exist.sock
+      '';
+
       services.mysql.settings.mysqld.skip-networking = true;
     };
 
