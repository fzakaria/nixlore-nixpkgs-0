From: "PhysShell" <mouse.kcsource@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/kimai: fix inaccurate TCP-fallback wording, trim comments
Date: Wed, 16 Sep 2026 06:25:25 +0000
Message-ID: <563785.patch.23dbdecb1e61@nixpkgs.nixlore.dev>
In-Reply-To: <563785@nixpkgs.nixlore.dev>
References: <563785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563785/commits/23dbdecb1e61fbfcc142ac942ee85cd31e60f4c8
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same factual slip Ramblurr caught on the companion davis PR: the unix
socket parameter being dropped doesn't make the connection fall back to
TCP -- with host=localhost (which kimai uses), PDO's MySQL driver falls
back to its own default Unix socket path instead. The regression test's
own comment already described the real mechanism correctly; only the
module-side comment repeated the "falls back to TCP" framing.

Also trims both comments down per the same review feedback -- the
regression test's rationale doesn't need six lines of exposition longer
than the test setup itself.

No functional change: unix_socket=, the php_admin_value override, and
skip-networking are all unchanged. nix-build -A nixosTests.kimai.driver
still builds (comment-only edits don't change the evaluated derivation,
so this reused the already-verified prior build).

Assisted-by: Claude Code (claude-sonnet-5)
---
 nixos/modules/services/web-apps/kimai.nix |  9 +-------
 nixos/tests/kimai.nix                     | 25 ++---------------------
 2 files changed, 3 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
index f50d214e9003..9c99053dbbde 100644
--- a/nixos/modules/services/web-apps/kimai.nix
+++ b/nixos/modules/services/web-apps/kimai.nix
@@ -277,14 +277,7 @@ in
                 dbPort = toString cfg.database.port;
                 dbName = cfg.database.name;
                 dbCharset = cfg.database.charset;
-                # Doctrine DBAL's own DSN parser (Doctrine\DBAL\Tools\DsnParser)
-                # ingests URL query parameters verbatim via PHP's parse_str(),
-                # with no key normalization. Its PDO MySQL driver then only
-                # recognizes $params['unix_socket'] (snake_case) when building
-                # the PDO DSN -- a camelCase "unixSocket" key is silently
-                # ignored and the connection falls back to TCP instead of the
-                # requested socket. See nixos/tests/kimai.nix for a regression
-                # test asserting the socket is actually used.
+                # Doctrine DBAL expects `unix_socket`, not `unixSocket`.
                 dbUnixSocket = if cfg.database.socket != null then "&unix_socket=${cfg.database.socket}" else "";
                 # Note: serverVersion is a shell variable. See below.
                 dbUri =
diff --git a/nixos/tests/kimai.nix b/nixos/tests/kimai.nix
index bd64e031deba..310cdc769573 100644
--- a/nixos/tests/kimai.nix
+++ b/nixos/tests/kimai.nix
@@ -12,29 +12,8 @@
       };
     };
 
-  # Regression test for `database.socket` actually being used, rather than
-  # silently falling back to a default socket path: Doctrine DBAL's DSN
-  # parser ingests query parameters verbatim (no camelCase/snake_case
-  # normalization), and its PDO MySQL driver only recognizes `unix_socket`,
-  # not `unixSocket`.
-  #
-  # database.host is deliberately left at its "localhost" default rather
-  # than set to an IP: per the MySQL client library's own documented
-  # behaviour, the unix_socket DSN parameter is used *only* when host is
-  # NULL or the literal string "localhost" -- any other host value (e.g.
-  # 127.0.0.1) makes the client use TCP unconditionally and ignore
-  # unix_socket entirely, which would make this test pass or fail for
-  # reasons unrelated to whether the socket parameter was honored (verified
-  # empirically: with skip-networking enabled, host=127.0.0.1 fails
-  # identically regardless of the fix, since TCP is unavailable either way).
-  #
-  # To still force the outcome to depend on the socket param actually being
-  # passed through, we instead make the *default* socket path php would
-  # silently fall back to (if unix_socket were dropped) point at a socket
-  # that doesn't exist -- php.ini's pdo_mysql.default_socket is overridden
-  # per-pool to a bogus path, while MySQL itself keeps listening on the real
-  # default path. skip-networking is also enabled as a belt-and-suspenders
-  # guard against any TCP fallback masking the result.
+  # Use an invalid PDO default socket so the test only passes when
+  # database.socket is propagated as unix_socket.
   containers.socketMachine =
     { ... }:
     {
