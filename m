From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/keycloak: use the local PostgreSQL port for locally created databases
Date: Wed, 18 Mar 2026 20:54:51 +0000
Message-ID: <501144.patch.113369384d7e@nixpkgs.nixlore.dev>
In-Reply-To: <501144@nixpkgs.nixlore.dev>
References: <501144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501144/commits/113369384d7ef79da6a44cdee3b01ae7d8973947
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `createLocally`, `database.port` defaulted to 5432 and the init script ran `psql` without a port, so both broke when `services.postgresql.settings.port` was changed.

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/services/web-apps/keycloak.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 72f63219fca1..664a74abfa83 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -187,10 +187,21 @@ in
           in
           mkOption {
             type = port;
-            default = dbPorts.${cfg.database.type};
-            defaultText = literalMD "default port of selected database";
+            default =
+              if cfg.database.createLocally && cfg.database.type == "postgresql" then
+                config.services.postgresql.settings.port
+              else
+                dbPorts.${cfg.database.type};
+            defaultText = literalMD ''
+              [](#opt-services.postgresql.settings.port) for a locally created
+              PostgreSQL database, otherwise the default port of the selected database.
+            '';
             description = ''
               Port of the database to connect to.
+
+              For PostgreSQL socket connections, this selects the socket file
+              (`.s.PGSQL.<port>`) within the socket directory. It is unused for
+              MySQL and MariaDB socket connections.
             '';
           };
 
@@ -652,6 +663,7 @@ in
         before = [ "keycloak.service" ];
         bindsTo = [ "postgresql.target" ];
         path = [ config.services.postgresql.package ];
+        environment.PGPORT = toString config.services.postgresql.settings.port;
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
