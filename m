From: "PhysShell" <mouse.kcsource@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/kimai: fix regression test to actually distinguish the unix_socket fix
Date: Wed, 16 Sep 2026 06:25:24 +0000
Message-ID: <563785.patch.861fa9782aef@nixpkgs.nixlore.dev>
In-Reply-To: <563785@nixpkgs.nixlore.dev>
References: <563785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563785/commits/861fa9782aef533dbc33e2a59d6cddf4b646851e
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version left database.host at its "localhost" default,
which happens to match nixpkgs' own compiled-in pdo_mysql.default_socket
php.ini value (/run/mysqld/mysqld.sock, same as services.mysql's actual
socket) -- so even the buggy camelCase unixSocket param (silently dropped
by Doctrine's DSN parser) still connected successfully by coincidence,
and the test passed identically whether the fix was applied or not.

A follow-up attempt set database.host to 127.0.0.1 to force genuine
DSN semantics, but this also failed to distinguish the two cases: MySQL
client libraries (and PDO/mysqlnd) only honor the unix_socket DSN
parameter when host is NULL or the literal string "localhost" -- any
other host value makes the client use TCP unconditionally regardless of
whether unix_socket is present. With skip-networking enabled, host=127.0.0.1
then fails identically whether the fix is applied or not, since TCP is
never available either way.

This version keeps host at its "localhost" default (where unix_socket
is actually honored) and instead overrides the kimai-localhost php-fpm
pool's pdo_mysql.default_socket ini value to a bogus, nonexistent path.
This isolates the test to exactly whether Kimai's generated DATABASE_URL
carries an explicit unix_socket parameter pointing at the real socket --
verified to actually distinguish the two cases: passes with the fix
applied, and fails (socketMachine's curl assertion gets HTTP 500, since
the web-serving php-fpm pool can no longer reach MySQL) when reverted to
the buggy unixSocket= camelCase parameter name.

Assisted-by: Claude Code (claude-sonnet-5)
---
 nixos/tests/kimai.nix | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/kimai.nix b/nixos/tests/kimai.nix
index 6d82337cd1e6..bd64e031deba 100644
--- a/nixos/tests/kimai.nix
+++ b/nixos/tests/kimai.nix
@@ -13,11 +13,28 @@
     };
 
   # Regression test for `database.socket` actually being used, rather than
-  # silently falling back to TCP: Doctrine DBAL's DSN parser ingests query
-  # parameters verbatim (no camelCase/snake_case normalization), and its PDO
-  # MySQL driver only recognizes `unix_socket`, not `unixSocket`. MySQL has
-  # no TCP listener at all here, so a request only succeeds if Kimai is
-  # actually connecting through the configured socket.
+  # silently falling back to a default socket path: Doctrine DBAL's DSN
+  # parser ingests query parameters verbatim (no camelCase/snake_case
+  # normalization), and its PDO MySQL driver only recognizes `unix_socket`,
+  # not `unixSocket`.
+  #
+  # database.host is deliberately left at its "localhost" default rather
+  # than set to an IP: per the MySQL client library's own documented
+  # behaviour, the unix_socket DSN parameter is used *only* when host is
+  # NULL or the literal string "localhost" -- any other host value (e.g.
+  # 127.0.0.1) makes the client use TCP unconditionally and ignore
+  # unix_socket entirely, which would make this test pass or fail for
+  # reasons unrelated to whether the socket parameter was honored (verified
+  # empirically: with skip-networking enabled, host=127.0.0.1 fails
+  # identically regardless of the fix, since TCP is unavailable either way).
+  #
+  # To still force the outcome to depend on the socket param actually being
+  # passed through, we instead make the *default* socket path php would
+  # silently fall back to (if unix_socket were dropped) point at a socket
+  # that doesn't exist -- php.ini's pdo_mysql.default_socket is overridden
+  # per-pool to a bogus path, while MySQL itself keeps listening on the real
+  # default path. skip-networking is also enabled as a belt-and-suspenders
+  # guard against any TCP fallback masking the result.
   containers.socketMachine =
     { ... }:
     {
@@ -25,6 +42,8 @@
         database.createLocally = true;
         database.socket = "/run/mysqld/mysqld.sock";
       };
+      services.phpfpm.pools."kimai-localhost".settings."php_admin_value[pdo_mysql.default_socket]" =
+        "/run/mysqld/does-not-exist.sock";
       services.mysql.settings.mysqld.skip-networking = true;
     };
 
