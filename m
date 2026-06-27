From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/outline: fix crash from quoted DATABASE_URL default
Date: Sat, 27 Jun 2026 15:15:59 +0000
Message-ID: <536063.patch.e774dd9ac0b4@nixpkgs.nixlore.dev>
In-Reply-To: <536063@nixpkgs.nixlore.dev>
References: <536063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536063/commits/e774dd9ac0b41959856f03343260324be1a2cad1
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #532600 changed DATABASE_URL to be set via "${DATABASE_URL:-default}"
so it can be overridden from the environment. But the default is produced
by lib.escapeShellArg, which wraps its value in single quotes. Inside a
double-quoted ${VAR:-default} expansion the default undergoes parameter
expansion but not quote removal, so the literal single quotes ended up in
the connection string. outline then failed to parse it ("Failed to parse:
'postgres://localhost/outline?host=/run/postgresql'") and crashed on every
start, never opening its port.

Only substitute the default when DATABASE_URL is unset, which keeps
escapeShellArg in an unquoted assignment context where the shell strips
the quotes as intended.

Assisted-by: Claude Code, with Claude Opus 4.8
---
 nixos/modules/services/web-apps/outline.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
index 6046b2005858..bb0ab5f2751c 100644
--- a/nixos/modules/services/web-apps/outline.nix
+++ b/nixos/modules/services/web-apps/outline.nix
@@ -836,12 +836,18 @@ in
           ${
             if (cfg.databaseUrl == "local") then
               ''
-                export DATABASE_URL="''${DATABASE_URL:-${lib.escapeShellArg localPostgresqlUrl}}"
+                if [ -z "''${DATABASE_URL:-}" ]; then
+                  DATABASE_URL=${lib.escapeShellArg localPostgresqlUrl}
+                fi
+                export DATABASE_URL
                 export PGSSLMODE="''${PGSSLMODE:-disable}"
               ''
             else
               ''
-                export DATABASE_URL="''${DATABASE_URL:-${lib.escapeShellArg cfg.databaseUrl}}"
+                if [ -z "''${DATABASE_URL:-}" ]; then
+                  DATABASE_URL=${lib.escapeShellArg cfg.databaseUrl}
+                fi
+                export DATABASE_URL
               ''
           }
 
