From: "PhysShell" <mouse.kcsource@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/davis: fix Doctrine unix-socket DSN parameter name
Date: Wed, 16 Sep 2026 06:30:08 +0000
Message-ID: <563787.patch.dc9ba1bda45f@nixpkgs.nixlore.dev>
In-Reply-To: <563787@nixpkgs.nixlore.dev>
References: <563787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563787/commits/dc9ba1bda45f99e5d664d34feebe72bf19e875f8
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doctrine DBAL's DsnParser (Doctrine\DBAL\Tools\DsnParser::parseDatabaseUrlQuery)
ingests DATABASE_URL query-string parameters verbatim via PHP's parse_str(),
with no key normalization. Its PDO MySQL driver
(Doctrine\DBAL\Driver\PDO\MySQL\Driver::constructPdoDsn) then only recognizes
$params['unix_socket'] when building the PDO DSN.

davis.nix wrote `?socket=<path>` (a different key entirely) for its MySQL
branch. This was silently ignored by Doctrine, and the connection fell
back to TCP instead of the configured unix socket. Verified against the
doctrine/dbal 3.10.6 source (the version davis currently vendors) before
filing: constructPdoDsn() only checks isset($params['unix_socket']).

The existing test (nixos/tests/davis.nix) never exercised the mysql driver
branch with a local socket connection, so the bug was never caught, which
is why this shipped unnoticed since the module was first written
(2024-03-25).

Adds a regression scenario to the test: a third node with database.driver
set to mysql and MySQL's TCP listener disabled entirely (skip-networking),
so a successful request is only possible if davis is actually connecting
through the socket rather than silently falling back to a connection
method that would otherwise still work.

Assisted-by: Claude Code (claude-sonnet-5)
---
 nixos/modules/services/web-apps/davis.nix |  6 +++-
 nixos/tests/davis.nix                     | 40 +++++++++++++++++++++++
 2 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 515fa761a8c8..de1ba5b2f400 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -349,8 +349,12 @@ in
               # specifically the dummy hostname which is overridden by the host query parameter
               then
                 "postgres://${user}@localhost/${db.name}?host=/run/postgresql"
+              # note: Doctrine's PDO MySQL driver only recognizes the query
+              # parameter as `unix_socket`, not `socket` -- the latter is
+              # silently ignored and the connection falls back to TCP. See
+              # Doctrine\DBAL\Driver\PDO\MySQL\Driver::constructPdoDsn().
               else if mysqlLocal then
-                "mysql://${user}@localhost/${db.name}?socket=/run/mysqld/mysqld.sock"
+                "mysql://${user}@localhost/${db.name}?unix_socket=/run/mysqld/mysqld.sock"
               else
                 null;
           }
diff --git a/nixos/tests/davis.nix b/nixos/tests/davis.nix
index 4aa666dede95..515fe1b5442d 100644
--- a/nixos/tests/davis.nix
+++ b/nixos/tests/davis.nix
@@ -52,6 +52,36 @@
       };
     };
 
+  # Regression test for the MySQL branch of DATABASE_URL actually connecting
+  # through the local unix socket, rather than silently falling back to TCP:
+  # Doctrine DBAL's PDO MySQL driver only recognizes the query parameter
+  # `unix_socket`, not `socket`. MySQL has no TCP listener at all here, so a
+  # successful request is only possible if davis is actually using the
+  # socket.
+  nodes.machine3 =
+    { config, ... }:
+    {
+      virtualisation = {
+        memorySize = 512;
+      };
+
+      services.davis = {
+        enable = true;
+        hostname = "davis.example.com";
+        database = {
+          driver = "mysql";
+        };
+        mail = {
+          dsnFile = "${pkgs.writeText "davisMailDns" "smtp://username:password@example.com:25"}";
+          inviteFromAddress = "dav@example.com";
+        };
+        adminLogin = "admin";
+        appSecretFile = "${pkgs.writeText "davisAppSecret" "52882ef142066e09ab99ce816ba72522e789505caba224"}";
+        adminPasswordFile = "${pkgs.writeText "davisAdminPass" "nixos"}";
+      };
+      services.mysql.settings.mysqld.skip-networking = true;
+    };
+
   testScript = ''
     start_all()
 
@@ -90,5 +120,15 @@
       "REQUEST_METHOD=GET",
     );
     page = machine2.succeed(f"{' '.join(env)} ${pkgs.fcgi}/bin/cgi-fcgi -bind -connect ${config.nodes.machine2.services.phpfpm.pools.davis.socket}")
+
+    machine3.wait_for_unit("mysql.service")
+    machine3.wait_for_unit("davis-env-setup.service")
+    machine3.wait_for_unit("davis-db-migrate.service")
+    machine3.wait_for_unit("phpfpm-davis.service")
+
+    with subtest("welcome screen loads over a mysql unix socket connection"):
+        machine3.succeed(
+            "curl -sSfL --resolve davis.example.com:80:127.0.0.1 http://davis.example.com/ | grep '<title>Davis</title>'"
+        )
   '';
 }
