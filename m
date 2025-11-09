From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/umami: remove mysql support
Date: Sun, 09 Nov 2025 01:27:01 +0000
Message-ID: <459931.patch.729edfdd414d@nixpkgs.nixlore.dev>
In-Reply-To: <459931@nixpkgs.nixlore.dev>
References: <459931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459931/commits/729edfdd414d5073e698399e967fe8b04c0ff05a
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MySQL is no longer supported as of umami 3.0.0.
---
 nixos/modules/services/web-apps/umami.nix | 34 +++++------------------
 1 file changed, 7 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/web-apps/umami.nix b/nixos/modules/services/web-apps/umami.nix
index e59e8df95770..9709d6e8c9f4 100644
--- a/nixos/modules/services/web-apps/umami.nix
+++ b/nixos/modules/services/web-apps/umami.nix
@@ -94,10 +94,7 @@ in
             type = types.nullOr (
               types.str
               // {
-                check =
-                  it:
-                  isString it
-                  && ((hasPrefix "postgresql://" it) || (hasPrefix "postgres://" it) || (hasPrefix "mysql://" it));
+                check = it: isString it && ((hasPrefix "postgresql://" it) || (hasPrefix "postgres://" it));
               }
             );
             # For some reason, Prisma requires the username in the connection string
@@ -110,8 +107,7 @@ in
             defaultText = literalExpression ''if config.services.umami.createPostgresqlDatabase then "postgresql://umami@localhost/umami?host=/run/postgresql" else null'';
             example = "postgresql://root:root@localhost/umami";
             description = ''
-              Connection string for the database. Must start with `postgresql://`, `postgres://`
-              or `mysql://`.
+              Connection string for the database. Must start with `postgresql://` or `postgres://`.
             '';
           };
           DATABASE_URL_FILE = mkOption {
@@ -127,31 +123,11 @@ in
             example = "/run/secrets/umamiDatabaseUrl";
             description = ''
               A file containing a connection string for the database. The connection string
-              must start with `postgresql://`, `postgres://` or `mysql://`.
-              If using this, then DATABASE_TYPE must be set to the appropriate value.
+              must start with `postgresql://` or `postgres://`.
               The contents of the file are read through systemd credentials, therefore the
               user running umami does not need permissions to read the file.
             '';
           };
-          DATABASE_TYPE = mkOption {
-            type = types.nullOr (
-              types.enum [
-                "postgresql"
-                "mysql"
-              ]
-            );
-            default =
-              if cfg.settings.DATABASE_URL != null && hasPrefix "mysql://" cfg.settings.DATABASE_URL then
-                "mysql"
-              else
-                "postgresql";
-            defaultText = literalExpression ''if config.services.umami.settings.DATABASE_URL != null && hasPrefix "mysql://" config.services.umami.settings.DATABASE_URL then "mysql" else "postgresql"'';
-            example = "mysql";
-            description = ''
-              The type of database to use. This is automatically inferred from DATABASE_URL, but
-              must be set manually if you are using DATABASE_URL_FILE.
-            '';
-          };
           COLLECT_API_ENDPOINT = mkOption {
             type = types.nullOr types.str;
             default = null;
@@ -238,6 +214,10 @@ in
           -> cfg.settings.DATABASE_URL == "postgresql://umami@localhost/umami?host=/run/postgresql";
         message = "The option config.services.umami.createPostgresqlDatabase is enabled, but config.services.umami.settings.DATABASE_URL has been modified.";
       }
+      {
+        assertion = cfg.settings.DATABASE_TYPE or null != "mysql";
+        message = "Umami only supports PostgreSQL as of 3.0.0. Follow migration instructions if you are using MySQL: https://umami.is/docs/guides/migrate-mysql-postgresql";
+      }
     ];
 
     services.postgresql = mkIf cfg.createPostgresqlDatabase {
