From: "PhysShell" <mouse.kcsource@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/kimai: fix Doctrine unix-socket DSN parameter name
Date: Wed, 16 Sep 2026 06:25:23 +0000
Message-ID: <563785.patch.e0f6f4d89c09@nixpkgs.nixlore.dev>
In-Reply-To: <563785@nixpkgs.nixlore.dev>
References: <563785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563785/commits/e0f6f4d89c098966802a163f920f77b0e00212b1
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doctrine DBAL's DsnParser (Doctrine\DBAL\Tools\DsnParser::parseDatabaseUrlQuery)
ingests DATABASE_URL query-string parameters verbatim via PHP's parse_str(),
with no key normalization. Its PDO MySQL driver
(Doctrine\DBAL\Driver\PDO\MySQL\Driver::constructPdoDsn) then only recognizes
$params['unix_socket'] when building the PDO DSN.

kimai.nix wrote `&unixSocket=<path>` (camelCase) into DATABASE_URL when
services.kimai.sites.<name>.database.socket was set. This was silently
ignored by Doctrine, and the connection fell back to TCP instead of the
configured unix socket. Verified against the doctrine/dbal 3.10.6 source
(the version kimai currently vendors) before filing: constructPdoDsn()
only checks isset($params['unix_socket']).

The existing test (nixos/tests/kimai.nix) never set database.socket, so
the bug was never exercised - the option's own default is null, and
dbUnixSocket is simply absent from the query string in that case, which
is why this shipped unnoticed since the module was first written
(2024-11-01).

Adds a regression scenario to the test: a second container with
database.socket set explicitly and MySQL's TCP listener disabled entirely
(skip-networking), so a successful request is only possible if the app is
actually connecting through the socket rather than silently falling back
to a connection method that would otherwise still work.

Assisted-by: Claude Code (claude-sonnet-5)
---
 nixos/modules/services/web-apps/kimai.nix | 10 +++++++++-
 nixos/tests/kimai.nix                     | 23 +++++++++++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
index 0989b97eae4e..f50d214e9003 100644
--- a/nixos/modules/services/web-apps/kimai.nix
+++ b/nixos/modules/services/web-apps/kimai.nix
@@ -277,7 +277,15 @@ in
                 dbPort = toString cfg.database.port;
                 dbName = cfg.database.name;
                 dbCharset = cfg.database.charset;
-                dbUnixSocket = if cfg.database.socket != null then "&unixSocket=${cfg.database.socket}" else "";
+                # Doctrine DBAL's own DSN parser (Doctrine\DBAL\Tools\DsnParser)
+                # ingests URL query parameters verbatim via PHP's parse_str(),
+                # with no key normalization. Its PDO MySQL driver then only
+                # recognizes $params['unix_socket'] (snake_case) when building
+                # the PDO DSN -- a camelCase "unixSocket" key is silently
+                # ignored and the connection falls back to TCP instead of the
+                # requested socket. See nixos/tests/kimai.nix for a regression
+                # test asserting the socket is actually used.
+                dbUnixSocket = if cfg.database.socket != null then "&unix_socket=${cfg.database.socket}" else "";
                 # Note: serverVersion is a shell variable. See below.
                 dbUri =
                   "mysql://${dbUser}${dbPwd}@${dbHost}:${dbPort}"
diff --git a/nixos/tests/kimai.nix b/nixos/tests/kimai.nix
index 35a4e6c79b51..6d82337cd1e6 100644
--- a/nixos/tests/kimai.nix
+++ b/nixos/tests/kimai.nix
@@ -12,7 +12,25 @@
       };
     };
 
+  # Regression test for `database.socket` actually being used, rather than
+  # silently falling back to TCP: Doctrine DBAL's DSN parser ingests query
+  # parameters verbatim (no camelCase/snake_case normalization), and its PDO
+  # MySQL driver only recognizes `unix_socket`, not `unixSocket`. MySQL has
+  # no TCP listener at all here, so a request only succeeds if Kimai is
+  # actually connecting through the configured socket.
+  containers.socketMachine =
+    { ... }:
+    {
+      services.kimai.sites."localhost" = {
+        database.createLocally = true;
+        database.socket = "/run/mysqld/mysqld.sock";
+      };
+      services.mysql.settings.mysqld.skip-networking = true;
+    };
+
   testScript = ''
+    start_all()
+
     machine.wait_for_unit("phpfpm-kimai-localhost.service")
     machine.wait_for_unit("nginx.service")
     machine.wait_for_open_port(80)
@@ -20,5 +38,10 @@
     # Make sure bundled assets are served.
     # https://github.com/NixOS/nixpkgs/issues/442208
     machine.succeed("curl -v --location --fail http://localhost/bundles/tabler/tabler.css")
+
+    socketMachine.wait_for_unit("phpfpm-kimai-localhost.service")
+    socketMachine.wait_for_unit("nginx.service")
+    socketMachine.wait_for_open_port(80)
+    socketMachine.succeed("curl -v --location --fail http://localhost/")
   '';
 }
