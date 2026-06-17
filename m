From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] nixos/turnstone: fix console encryption key, SQLite paths, and docs
Date: Wed, 17 Jun 2026 10:04:28 +0000
Message-ID: <532604.patch.9526afe5cdb5@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/9526afe5cdb5f5b24ad520559d3b53bb90b5db11
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/turnstone.md  | 20 ++++++++++++++-
 nixos/modules/services/misc/turnstone.nix | 31 +++++++++++++++++------
 2 files changed, 42 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/turnstone.md b/nixos/modules/services/misc/turnstone.md
index 6648cc620909..7219e0f67f3c 100644
--- a/nixos/modules/services/misc/turnstone.md
+++ b/nixos/modules/services/misc/turnstone.md
@@ -20,7 +20,6 @@ A minimal single-node server using SQLite:
 ```nix
 {
   services.turnstone = {
-    enable = true;
     database.backend = "sqlite";
     server.enable = true;
   };
@@ -122,3 +121,22 @@ External tool servers implementing the Model Context Protocol can be declared un
 ## Reverse Proxy {#module-services-turnstone-proxy}
 
 The server and console bind to `127.0.0.1` by default. Expose them publicly by configuring a reverse proxy such as Nginx or Caddy with TLS termination.
+
+## OIDC Authentication {#module-services-turnstone-oidc}
+
+Bootstrap OIDC settings can be configured via `extraBootstrapSettings.oidc` (or `TURNSTONE_OIDC_*` environment variables) together with `services.turnstone.oidcClientSecretFile`:
+
+```nix
+{
+  services.turnstone = {
+    oidcClientSecretFile = "/run/secrets/turnstone-oidc.secret";
+
+    server.extraBootstrapSettings.oidc = {
+      enabled = true;
+      issuer = "https://auth.example.com";
+      client_id = "turnstone";
+      redirect_base = "https://turnstone.example.com";
+    };
+  };
+}
+```
diff --git a/nixos/modules/services/misc/turnstone.nix b/nixos/modules/services/misc/turnstone.nix
index b2daf0634688..14c6cd30964b 100644
--- a/nixos/modules/services/misc/turnstone.nix
+++ b/nixos/modules/services/misc/turnstone.nix
@@ -415,15 +415,23 @@ in
               && cfg.database.url != null
               && cfg.database.createLocally
             )
-            "services.turnstone: a custom database.url is set but database.createLocally is also true. The locally provisioned database will be created but not used.";
+            "services.turnstone: a custom database.url is set but database.createLocally is also true. The locally provisioned database will be created but not used."
+        ++
+          lib.optional
+            (
+              cfg.database.backend == "sqlite"
+              && cfg.server.enable
+              && cfg.console.enable
+            )
+            "services.turnstone: running both server and console with SQLite is not recommended for production; consider using the PostgreSQL backend for shared storage.";
     })
 
     # ── PostgreSQL auto-provisioning ───────────────────────────────
     (lib.mkIf (cfg.database.createLocally && cfg.database.backend == "postgresql" && (cfg.server.enable || cfg.console.enable)) {
       assertions = [
         {
-          assertion = cfg.database.user == cfg.database.name;
-          message = "services.turnstone.database.user must equal database.name when database.createLocally is true for peer authentication.";
+          assertion = cfg.database.user == "turnstone";
+          message = "services.turnstone.database.user must be \"turnstone\" when database.createLocally is true for Unix socket peer authentication.";
         }
       ];
       services.postgresql = {
@@ -508,13 +516,13 @@ in
           script = ''
             set -euo pipefail
             ${lib.optionalString (cfg.jwtSecretFile != null) ''
-              export TURNSTONE_JWT_SECRET="$(cat "$CREDENTIALS_DIRECTORY/jwt-secret")"
+              export TURNSTONE_JWT_SECRET="$(< "$CREDENTIALS_DIRECTORY/jwt-secret")"
             ''}
             ${lib.optionalString (cfg.oidcClientSecretFile != null) ''
-              export TURNSTONE_OIDC_CLIENT_SECRET="$(cat "$CREDENTIALS_DIRECTORY/oidc-client-secret")"
+              export TURNSTONE_OIDC_CLIENT_SECRET="$(< "$CREDENTIALS_DIRECTORY/oidc-client-secret")"
             ''}
             ${lib.optionalString (cfg.server.openrouterKeyFile != null) ''
-              export OPENROUTER_API_KEY="$(cat "$CREDENTIALS_DIRECTORY/openrouter-key")"
+              export OPENROUTER_API_KEY="$(< "$CREDENTIALS_DIRECTORY/openrouter-key")"
             ''}
             exec ${lib.getExe' cfg.package "turnstone-server"} ${
               lib.escapeShellArgs (
@@ -545,6 +553,9 @@ in
               inherit (cfg.console) host port;
             };
             database = databaseSettings;
+            security = lib.optionalAttrs (cfg.mcpEncryptionKeyFile != null) {
+              mcp_token_encryption_key = "@MCP_ENCRYPTION_KEY@";
+            };
           } cfg.console.extraBootstrapSettings;
 
           consoleConfigFile = settingsFormat.generate "turnstone-console-config.toml" consoleSettings;
@@ -552,6 +563,7 @@ in
           setupScript = pkgs.writeShellScript "turnstone-console-setup" ''
             set -euo pipefail
             install -m 0600 ${consoleConfigFile} ${consoleStateDir}/console-config.toml
+            ${mkReplaceSecretLines { target = "${consoleStateDir}/console-config.toml"; }}
           '';
         in
         {
@@ -571,6 +583,9 @@ in
             User = "turnstone";
             Group = "turnstone";
             StateDirectory = "turnstone-console";
+            ReadWritePaths = lib.optional (
+              cfg.database.backend == "sqlite" && cfg.database.path != null
+            ) (builtins.dirOf cfg.database.path);
             WorkingDirectory = consoleStateDir;
             LoadCredential = mkLoadCredentials { isServer = false; };
             ExecStartPre = [ "${setupScript}" ];
@@ -580,10 +595,10 @@ in
           script = ''
             set -euo pipefail
             ${lib.optionalString (cfg.jwtSecretFile != null) ''
-              export TURNSTONE_JWT_SECRET="$(cat "$CREDENTIALS_DIRECTORY/jwt-secret")"
+              export TURNSTONE_JWT_SECRET="$(< "$CREDENTIALS_DIRECTORY/jwt-secret")"
             ''}
             ${lib.optionalString (cfg.oidcClientSecretFile != null) ''
-              export TURNSTONE_OIDC_CLIENT_SECRET="$(cat "$CREDENTIALS_DIRECTORY/oidc-client-secret")"
+              export TURNSTONE_OIDC_CLIENT_SECRET="$(< "$CREDENTIALS_DIRECTORY/oidc-client-secret")"
             ''}
             exec ${lib.getExe' cfg.package "turnstone-console"} ${
               lib.escapeShellArgs [
