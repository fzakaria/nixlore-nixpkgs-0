From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wanderer: improve secrets handling
Date: Mon, 02 Nov 2026 14:19:34 +0000
Message-ID: <582248.patch.fd590265eb1b@nixpkgs.nixlore.dev>
In-Reply-To: <582248@nixpkgs.nixlore.dev>
References: <582248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582248/commits/fd590265eb1b6ecd1854c74e71f4eb8c984a0f00
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wanderer.md  |  23 ++--
 nixos/modules/services/web-apps/wanderer.nix | 115 +++++++++++++------
 nixos/tests/wanderer.nix                     |  18 ++-
 3 files changed, 112 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/web-apps/wanderer.md b/nixos/modules/services/web-apps/wanderer.md
index 7ff48f98d285..6ff7f39af3f2 100644
--- a/nixos/modules/services/web-apps/wanderer.md
+++ b/nixos/modules/services/web-apps/wanderer.md
@@ -16,8 +16,8 @@ Run wanderer with a local meilisearch instance:
     enable = true;
     settings.ORIGIN = "https://wanderer.example.com";
     secrets = {
-      POCKETBASE_ENCRYPTION_KEY = "/run/secrets/wanderer-encryption-key";
-      POCKETBASE_PROXY_SECRET = "/run/secrets/wanderer-proxy-secret";
+      shared.POCKETBASE_PROXY_SECRET = "/run/secrets/wanderer-proxy-secret";
+      backend.POCKETBASE_ENCRYPTION_KEY = "/run/secrets/wanderer-encryption-key";
     };
   };
 }
@@ -73,14 +73,21 @@ If the link has expired, restart `wanderer.service` to get a new one.
 ## Secrets {#module-services-wanderer-secrets}
 
 Set each attribute of {option}`services.wanderer.secrets` to a file.
-The backend reads the content of each file into the environment variable of the same name.
+The content of each file is read into the environment variable of the same name.
+The secrets are split by who needs them:
+
+- {option}`services.wanderer.secrets.shared` is passed to the backend and the frontend.
+- {option}`services.wanderer.secrets.backend` is passed to the backend only.
+- {option}`services.wanderer.secrets.web` is passed to the frontend only.
+
 wanderer requires the following secrets:
 
-- {env}`MEILI_MASTER_KEY`: defaults to {option}`services.meilisearch.masterKeyFile` if the local meilisearch instance is enabled.
-- {env}`POCKETBASE_ENCRYPTION_KEY`: exactly 32 characters, for example generated with `openssl rand -hex 16`.
-- {env}`POCKETBASE_PROXY_SECRET`: for example generated with `openssl rand -hex 32`. The frontend receives this secret as well.
+- {env}`POCKETBASE_PROXY_SECRET` (`shared`): for example generated with `openssl rand -hex 32`.
+- {env}`MEILI_MASTER_KEY` (`backend`): defaults to {option}`services.meilisearch.masterKeyFile` if the local meilisearch instance is enabled.
+- {env}`POCKETBASE_ENCRYPTION_KEY` (`backend`): exactly 32 characters, for example generated with `openssl rand -hex 16`.
 
-Add further secrets, such as {env}`POCKETBASE_SMTP_PASSWORD`, the same way.
+Add further secrets the same way, to the group that matches where they are read.
+For example, {env}`POCKETBASE_SMTP_PASSWORD` belongs to `backend`.
 
 ## Plugins {#module-services-wanderer-plugins}
 
@@ -107,7 +114,7 @@ Use an existing meilisearch instance instead of a local one:
   services.wanderer = {
     meilisearch.enable = false;
     settings.MEILI_URL = "https://meilisearch.example.com";
-    secrets.MEILI_MASTER_KEY = "/run/secrets/meilisearch-master-key";
+    secrets.backend.MEILI_MASTER_KEY = "/run/secrets/meilisearch-master-key";
   };
 }
 ```
diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
index eb6948d26d21..59d9a1e30cd4 100644
--- a/nixos/modules/services/web-apps/wanderer.nix
+++ b/nixos/modules/services/web-apps/wanderer.nix
@@ -42,8 +42,26 @@ let
         aboutFile = if types.path.check cfg.about then cfg.about else pkgs.writeText "about.md" cfg.about;
       };
 
-  secrets = filterAttrs (_: v: v != null) cfg.secrets;
-  webSecrets = filterAttrs (n: _: n == "POCKETBASE_PROXY_SECRET") secrets;
+  nonNull = filterAttrs (_: v: v != null);
+  sharedSecrets = nonNull cfg.secrets.shared;
+  backendSecrets = sharedSecrets // nonNull cfg.secrets.backend;
+  webSecrets = sharedSecrets // nonNull cfg.secrets.web;
+
+  # a secrets group accepts arbitrary additional environment variables next to the declared ones
+  mkSecretsOption =
+    {
+      options ? { },
+      example ? { },
+      description,
+    }:
+    mkOption {
+      type = types.submodule {
+        freeformType = with types; attrsOf (nullOr path);
+        inherit options;
+      };
+      default = { };
+      inherit example description;
+    };
 
   # wanderer only reads secrets from environment variables, so export each credential loaded through `LoadCredential`
   exportSecrets =
@@ -233,14 +251,27 @@ in
       description = ''
         Environment variables passed to the wanderer backend and frontend.
         See [the wanderer documentation](https://wanderer.to/run/environment-configuration/) for available options.
-        Secrets must be set using {option}`services.wanderer.secrets` instead.
+        Secrets must be set using {option}`services.wanderer.secrets.shared`, {option}`services.wanderer.secrets.backend` or {option}`services.wanderer.secrets.web` instead.
       '';
     };
 
-    secrets = mkOption {
-      type = types.submodule {
-        freeformType = with types; attrsOf (nullOr path);
+    secrets = {
+      shared = mkSecretsOption {
+        options.POCKETBASE_PROXY_SECRET = mkOption {
+          type = with types; nullOr path;
+          default = null;
+          example = "/run/secrets/wanderer-proxy-secret";
+          description = ''
+            File containing the secret authenticating the frontend to the backend, for example generated with `openssl rand -hex 32`.
+          '';
+        };
+        description = ''
+          Files containing secrets, passed to both the backend and the frontend as environment variables named after the attribute.
+          The files are loaded with systemd's `LoadCredential` and need not be readable by the service user.
+        '';
+      };
 
+      backend = mkSecretsOption {
         options = {
           MEILI_MASTER_KEY = mkOption {
             type = with types; nullOr path;
@@ -258,42 +289,58 @@ in
               Must be exactly 32 characters long, for example generated with `openssl rand -hex 16`.
             '';
           };
-
-          POCKETBASE_PROXY_SECRET = mkOption {
-            type = with types; nullOr path;
-            default = null;
-            example = "/run/secrets/wanderer-proxy-secret";
-            description = ''
-              File containing the secret authenticating the frontend to the backend, for example generated with `openssl rand -hex 32`.
-            '';
-          };
         };
+        example = {
+          POCKETBASE_SMTP_PASSWORD = "/run/secrets/wanderer-smtp-password";
+        };
+        description = ''
+          Files containing secrets, passed only to the backend as environment variables named after the attribute.
+          The files are loaded with systemd's `LoadCredential` and need not be readable by the service user.
+        '';
       };
-      default = { };
-      example = {
-        POCKETBASE_ENCRYPTION_KEY = "/run/secrets/wanderer-encryption-key";
-        POCKETBASE_PROXY_SECRET = "/run/secrets/wanderer-proxy-secret";
-        POCKETBASE_SMTP_PASSWORD = "/run/secrets/wanderer-smtp-password";
+
+      web = mkSecretsOption {
+        options.PROTOMAPS_API_KEY = mkOption {
+          type = with types; nullOr path;
+          default = null;
+          example = "/run/secrets/wanderer-protomaps-api-key";
+          description = ''
+            File containing a Protomaps API key, used by the mobile app to load map tiles.
+            Not needed if {env}`TILE_SERVER_URL` is set in {option}`services.wanderer.settings`.
+            Note that wanderer hands this key to every logged-in app user.
+          '';
+        };
+        description = ''
+          Files containing secrets, passed only to the frontend as environment variables named after the attribute.
+          The files are loaded with systemd's `LoadCredential` and need not be readable by the service user.
+        '';
       };
-      description = ''
-        Files containing secrets, passed to the backend as environment variables named after the attribute.
-        {env}`POCKETBASE_PROXY_SECRET` is passed to the frontend as well.
-        The files are loaded with systemd's `LoadCredential` and need not be readable by the service user.
-      '';
     };
   };
 
   config = mkIf cfg.enable {
     assertions =
       map
-        (name: {
-          assertion = cfg.secrets.${name} != null;
-          message = "services.wanderer.secrets.${name} must be set.";
-        })
+        (
+          { group, name }:
+          {
+            assertion = cfg.secrets.${group}.${name} != null;
+            message = "services.wanderer.secrets.${group}.${name} must be set.";
+          }
+        )
         [
-          "MEILI_MASTER_KEY"
-          "POCKETBASE_ENCRYPTION_KEY"
-          "POCKETBASE_PROXY_SECRET"
+          {
+            group = "shared";
+            name = "POCKETBASE_PROXY_SECRET";
+          }
+          {
+            group = "backend";
+            name = "MEILI_MASTER_KEY";
+          }
+          {
+            group = "backend";
+            name = "POCKETBASE_ENCRYPTION_KEY";
+          }
         ];
 
     services.meilisearch.enable = mkIf cfg.meilisearch.enable (lib.mkDefault true);
@@ -307,7 +354,7 @@ in
       inherit environment;
 
       script = ''
-        ${exportSecrets secrets}
+        ${exportSecrets backendSecrets}
         exec ${
           lib.escapeShellArgs [
             (getExe cfg.package)
@@ -329,7 +376,7 @@ in
           "${cfg.package}/share/wanderer/initial_data:${stateDir}/migrations/initial_data"
         ]
         ++ optional (cfg.plugins != [ ]) "${pluginDir}:${stateDir}/data/plugins";
-        LoadCredential = mapAttrsToList (name: path: "${name}:${path}") secrets;
+        LoadCredential = mapAttrsToList (name: path: "${name}:${path}") backendSecrets;
       };
     };
 
diff --git a/nixos/tests/wanderer.nix b/nixos/tests/wanderer.nix
index 75e98dde558e..7c28f7ec4f72 100644
--- a/nixos/tests/wanderer.nix
+++ b/nixos/tests/wanderer.nix
@@ -10,8 +10,9 @@
       enable = true;
       settings.ORIGIN = "http://localhost:3000";
       secrets = {
-        POCKETBASE_ENCRYPTION_KEY = pkgs.writeText "encryption-key" "12345678901234567890123456789012";
-        POCKETBASE_PROXY_SECRET = pkgs.writeText "proxy-secret" "proxy-secret";
+        shared.POCKETBASE_PROXY_SECRET = pkgs.writeText "proxy-secret" "proxy-secret";
+        backend.POCKETBASE_ENCRYPTION_KEY = pkgs.writeText "encryption-key" "12345678901234567890123456789012";
+        web.PROTOMAPS_API_KEY = pkgs.writeText "protomaps-api-key" "protomaps-api-key";
       };
       plugins = [ pkgs.wanderer.plugins.komoot ];
       about = ''
@@ -43,6 +44,19 @@
                   assert f"content-encoding: {encoding}" in headers.lower(), headers
               machine.succeed(f"curl -fsS --compressed -H 'Accept-Encoding: {encoding}' http://localhost:3000/md/about.md | grep -x nixos-about-marker")
 
+      with subtest("secrets only reach the services they are meant for"):
+          def env_of(unit):
+              pid = machine.succeed(f"systemctl show -p MainPID --value {unit}").strip()
+              return machine.succeed(f"tr '\\0' '\\n' < /proc/{pid}/environ")
+          web_env = env_of("wanderer-web.service")
+          backend_env = env_of("wanderer.service")
+          assert "PROTOMAPS_API_KEY=protomaps-api-key" in web_env, web_env
+          assert "POCKETBASE_PROXY_SECRET=proxy-secret" in web_env, web_env
+          assert "POCKETBASE_ENCRYPTION_KEY" not in web_env, web_env
+          assert "PROTOMAPS_API_KEY" not in backend_env, backend_env
+          assert "POCKETBASE_PROXY_SECRET=proxy-secret" in backend_env, backend_env
+          assert "POCKETBASE_ENCRYPTION_KEY=" in backend_env, backend_env
+
       with subtest("plugins are discovered"):
           credentials = json.dumps({"username": "test", "email": "test@example.com", "password": "password1234", "passwordConfirm": "password1234"})
           machine.succeed(f"curl -fsS -H 'Content-Type: application/json' -d '{credentials}' http://127.0.0.1:8090/api/collections/users/records")
