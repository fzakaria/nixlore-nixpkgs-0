From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] nixos/turnstone: modernize module for 1.9.x architecture
Date: Wed, 17 Jun 2026 10:04:24 +0000
Message-ID: <532604.patch.21d32456e0cc@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/21d32456e0cc5a13c923930b27966aa34c4614e1
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/turnstone.md  | 127 +++--
 nixos/modules/services/misc/turnstone.nix | 575 ++++++----------------
 2 files changed, 199 insertions(+), 503 deletions(-)

diff --git a/nixos/modules/services/misc/turnstone.md b/nixos/modules/services/misc/turnstone.md
index 88ea304b75d5..6648cc620909 100644
--- a/nixos/modules/services/misc/turnstone.md
+++ b/nixos/modules/services/misc/turnstone.md
@@ -2,111 +2,111 @@
 
 [Turnstone](https://github.com/turnstonelabs/turnstone) is a multi-node AI orchestration platform with tool use, agent routing, and cluster simulation.
 
-## Basic Configuration {#module-services-turnstone-basic}
+The NixOS module configures Turnstone's deployment and bootstrap configuration.
+Operational settings stored by Turnstone in `ConfigStore`, including model definitions,
+are intentionally not represented as NixOS options and are managed through the Turnstone
+Console or admin API.
 
-To enable the Turnstone server and console, you can use the following basic configuration:
+## Architecture & Configuration Model {#module-services-turnstone-arch}
+
+NixOS manages system resources, process isolation, secrets, and bootstrap parameters:
+- **NixOS Layer**: Package, systemd services, users, state directories, database provisioning, and secret injection via `LoadCredential`.
+- **Turnstone Layer**: Workstreams, model definitions, agents, tools, permissions, and operational settings persisted in the shared database.
+
+## Basic Standalone (SQLite) {#module-services-turnstone-basic}
+
+A minimal single-node server using SQLite:
 
 ```nix
 {
-  services.turnstone.server = {
-    enable = true;
-    port = 8080;
-    settings.database.backend = "sqlite";
-  };
-
-  services.turnstone.console = {
+  services.turnstone = {
     enable = true;
-    port = 8090;
-    settings.database.backend = "sqlite";
+    database.backend = "sqlite";
+    server.enable = true;
   };
 }
 ```
 
-## PostgreSQL Configuration {#module-services-turnstone-postgresql}
+## Recommended Setup (PostgreSQL with Server & Console) {#module-services-turnstone-postgresql}
 
-For production deployments, PostgreSQL is recommended over SQLite. Setting
-`database.createLocally` (which is the default) automatically provisions
-PostgreSQL databases for the server and console and connects via Unix socket
-peer authentication—no passwords required:
+For standard and production deployments, PostgreSQL provides shared storage between the API server and the Console dashboard. Setting `database.createLocally = true` (the default) automatically provisions the local database and connects via Unix domain socket peer authentication:
 
 ```nix
 {
   services.turnstone = {
-    database.createLocally = true;
+    database = {
+      backend = "postgresql";
+      createLocally = true;
+    };
 
     server = {
       enable = true;
-      settings.database.backend = "postgresql";
+      port = 8080;
     };
 
     console = {
       enable = true;
-      settings.database.backend = "postgresql";
+      port = 8090;
     };
   };
 }
 ```
 
-## Secrets Management {#module-services-turnstone-secrets}
-
-Turnstone requires several secrets (API keys, encryption keys, JWT secrets) for full functionality.
-To prevent these secrets from leaking into the Nix store, they are passed via files loaded securely using systemd's `LoadCredential`.
+## External PostgreSQL {#module-services-turnstone-external-pg}
 
-You must provision these files out-of-band and provide their paths in your configuration:
+When connecting to a remote or existing PostgreSQL cluster, provide the connection URL without putting credentials into the world-readable Nix store:
 
 ```nix
 {
   services.turnstone = {
-    # JWT signing secret (e.g., generated with `openssl rand -hex 32`)
-    jwtSecretFile = "/path/to/turnstone-jwt.secret";
-
-    # MCP encryption key (e.g., generated with `openssl rand -hex 32`)
-    mcpEncryptionKeyFile = "/path/to/turnstone-mcp.key";
-
-    server.models.gpt-4o = {
-      model = "gpt-4o";
-      provider = "openai";
-      apiKeyFile = "/path/to/openai.key";
+    database = {
+      backend = "postgresql";
+      createLocally = false;
+      url = "postgresql://turnstone@db.internal:5432/turnstone?sslmode=verify-full";
     };
+
+    server.enable = true;
+    console.enable = true;
   };
 }
 ```
 
-Alternatively, you can provide an `EnvironmentFile` containing environment variables.
+Passwords can alternatively be passed to the service at runtime via `services.turnstone.server.environmentFile` or `console.environmentFile` containing `TURNSTONE_DB_URL`.
 
-Tools like [sops-nix](https://github.com/Mic92/sops-nix) and
-[agenix](https://github.com/ryantm/agenix) integrate well here—they decrypt
-secrets at activation time and place them under `/run/secrets/`, which is where
-the `*File` options can point.
-
-## Model Configuration {#module-services-turnstone-models}
+## Secrets Management {#module-services-turnstone-secrets}
 
-Register LLM models under `services.turnstone.server.models`. Each model
-entry specifies the upstream model name, its provider, and a file containing
-the API key:
+Turnstone requires secrets (JWT tokens, OIDC secrets, MCP encryption keys) for secure operation.
+To prevent secrets from leaking into `/nix/store`, secret files are loaded via systemd's `LoadCredential`:
 
 ```nix
 {
-  services.turnstone.server.models = {
-    gpt-4o = {
-      model = "gpt-4o";
-      provider = "openai";
-      apiKeyFile = "/run/secrets/openai-key";
-    };
-    claude-sonnet = {
-      model = "claude-sonnet-4-20250514";
-      provider = "anthropic";
-      apiKeyFile = "/run/secrets/anthropic-key";
-      contextWindow = 200000;
-    };
+  services.turnstone = {
+    # JWT signing secret (e.g., generated with `openssl rand -hex 32`)
+    jwtSecretFile = "/run/secrets/turnstone-jwt.secret";
+
+    # MCP token encryption key (e.g., generated with `openssl rand -hex 32`)
+    mcpEncryptionKeyFile = "/run/secrets/turnstone-mcp.key";
+
+    # Optional OIDC client secret
+    oidcClientSecretFile = "/run/secrets/turnstone-oidc.secret";
   };
 }
 ```
 
+Tools like [sops-nix](https://github.com/Mic92/sops-nix) or [agenix](https://github.com/ryantm/agenix) can be used to decrypt these files into `/run/secrets/`.
+
+## Model Definitions & ConfigStore {#module-services-turnstone-models}
+
+In Turnstone 1.8 and 1.9, models are configured dynamically:
+1. Open the Turnstone Console dashboard (by default at `http://127.0.0.1:8090`).
+2. Navigate to the **Models** tab.
+3. Add your model endpoints (OpenAI-compatible endpoints, Anthropic, local vLLM/llama.cpp instances) and API keys.
+
+You can also use the `turnstone-admin` CLI command or the REST API (`POST /api/admin/model-definitions`) for programmatic onboarding.
+
 ## MCP Servers {#module-services-turnstone-mcp}
 
-External tool servers following the Model Context Protocol can be registered
-under `services.turnstone.server.mcpServers`:
+External tool servers implementing the Model Context Protocol can be declared under `services.turnstone.server.mcpServers`:
 
 ```nix
 {
@@ -117,15 +117,8 @@ under `services.turnstone.server.mcpServers`:
 }
 ```
 
-> **Warning:** Do not place secrets directly in `services.turnstone.server.mcpServers.<name>.env`, as these values are written to `mcp.json` which is world-readable in the Nix store. Use an `EnvironmentFile` or `LoadCredential` instead.
+> **Warning:** Do not place secrets directly in `services.turnstone.server.mcpServers.<name>.env`, as `mcp.json` is stored in the world-readable `/nix/store`. Use `environmentFile` for process environment secrets instead.
 
 ## Reverse Proxy {#module-services-turnstone-proxy}
 
-Both the server and console bind to `127.0.0.1` by default, so they are not
-reachable from the network without additional configuration. For public or
-LAN-facing deployments, place a reverse proxy such as nginx or Caddy in front
-of the services.
-
-The `services.turnstone.openFirewall` option opens the firewall for both
-services, but it is rarely needed—most setups should expose the services
-exclusively through a TLS-terminating reverse proxy.
+The server and console bind to `127.0.0.1` by default. Expose them publicly by configuring a reverse proxy such as Nginx or Caddy with TLS termination.
diff --git a/nixos/modules/services/misc/turnstone.nix b/nixos/modules/services/misc/turnstone.nix
index ce00c4a57297..b2daf0634688 100644
--- a/nixos/modules/services/misc/turnstone.nix
+++ b/nixos/modules/services/misc/turnstone.nix
@@ -10,28 +10,13 @@ let
   settingsFormat = pkgs.formats.toml { };
   jsonFormat = pkgs.formats.json { };
 
-  serverStateDir = "/var/lib/turnstone";
+  stateDir = "/var/lib/turnstone";
   consoleStateDir = "/var/lib/turnstone-console";
 
-  # Per-model API-key entries that need runtime substitution. Each maps a
-  # unique placeholder (keyed by the model alias, so duplicate `model` strings
-  # can't collide) to a systemd credential id. The credential id is sanitised
-  # to be a valid filename; the placeholder is matched literally by
-  # `replace-secret`, so it may contain any characters.
-  modelKeyEntries =
-    let
-      sanitizeCredId =
-        s: lib.stringAsChars (c: if lib.match "[a-zA-Z0-9._-]" c != null then c else "_") s;
-    in
-    lib.mapAttrsToList (alias: model: {
-      placeholder = "@MODEL_KEY_${alias}@";
-      credId = "model-${sanitizeCredId alias}";
-      file = model.apiKeyFile;
-    }) (lib.filterAttrs (_: m: m.apiKeyFile != null) cfg.server.models);
-
-  # systemd LoadCredential entries. systemd reads each secret as root at unit
-  # start and re-exposes it read-only under $CREDENTIALS_DIRECTORY, so the
-  # source files do not need to be readable by the `turnstone` user.
+  # systemd LoadCredential entries for secrets. systemd reads each secret as
+  # root at unit start and re-exposes it read-only under $CREDENTIALS_DIRECTORY,
+  # so source files do not need to be readable by the `turnstone` user and never
+  # enter the Nix store.
   mkLoadCredentials =
     {
       isServer ? false,
@@ -47,144 +32,34 @@ let
       lib.optional (
         cfg.server.openrouterKeyFile != null
       ) "openrouter-key:${toString cfg.server.openrouterKeyFile}"
-      ++ (map (e: "${e.credId}:${toString e.file}") modelKeyEntries)
     );
 
-  # Build the `replace-secret` invocation lines that substitute the
-  # @PLACEHOLDER@ tokens in a generated config file. `pkgs.replace-secret`
-  # performs a *literal* string replacement (no regex/sed metacharacters) and
-  # reads the secret from a file rather than argv, so secrets are never leaked
-  # through /proc/<pid>/cmdline and secret values can't inject config.
+  # Build replace-secret lines for secrets that must be substituted in config.toml
+  # at runtime (such as mcp_token_encryption_key).
   mkReplaceSecretLines =
-    {
-      isServer ? false,
-      target,
-    }:
-    let
-      common =
-        lib.optional (cfg.mcpEncryptionKeyFile != null)
-          "${lib.getExe pkgs.replace-secret} '@MCP_ENCRYPTION_KEY@' \"$CREDENTIALS_DIRECTORY/mcp-encryption-key\" ${target}";
-      models = lib.optionals isServer (
-        map (
-          e:
-          "${lib.getExe pkgs.replace-secret} '${e.placeholder}' \"$CREDENTIALS_DIRECTORY/${e.credId}\" ${target}"
-        ) modelKeyEntries
-      );
-    in
-    lib.concatLines (common ++ models);
-
-  # Build the full merged settings attrset for a given component.
-  # Secrets are injected as @PLACEHOLDER@ markers; the ExecStartPre script
-  # substitutes them at runtime so they never land in the Nix store.
-  mkMergedSettings =
-    {
-      settings,
-      dbName,
-      extraSettings ? { },
-    }:
-    let
-      filtered = lib.filterAttrsRecursive (_: v: v != null) settings;
-      # Effective PostgreSQL URL: an explicit value wins; otherwise, when
-      # locally provisioning PostgreSQL, default to the Unix socket so peer
-      # auth maps the `turnstone` OS user to its role without a password. For
-      # non-postgresql backends the URL is dropped. Computing this here (rather
-      # than via mkIf on `settings.database.url`) avoids a module-merge
-      # infinite recursion, since the body writes into `settings`.
-      effectiveUrl =
-        if settings.database.backend != "postgresql" then
-          null
-        else if settings.database.url != null then
-          settings.database.url
-        else if cfg.database.createLocally then
-          "postgresql:///${dbName}?host=/run/postgresql"
-        else
-          null;
-      base = lib.filterAttrsRecursive (_: v: v != null) (
-        lib.recursiveUpdate filtered { database.url = effectiveUrl; }
-      );
-      # extraSettings provides defaults (host, port, models); user `settings`
-      # win because they are the second argument to recursiveUpdate.
-      withExtra = lib.recursiveUpdate extraSettings base;
-      # Only MCP token encryption lives in config.toml's [security] section.
-      # The JWT signing secret is NOT read from config.toml — turnstone's
-      # load_jwt_secret() reads TURNSTONE_JWT_SECRET (env) first, then
-      # [auth] jwt_secret — so it is delivered exclusively via the env var
-      # exported in the service script below.
-      withSecurity = lib.recursiveUpdate withExtra (
-        lib.optionalAttrs (cfg.mcpEncryptionKeyFile != null) {
-          security.mcp_token_encryption_key = "@MCP_ENCRYPTION_KEY@";
-        }
-      );
-    in
-    withSecurity;
-
-  # Model entries written to the [models] section. API keys are placeholder
-  # tokens keyed by the model alias (unique), resolved at runtime.
-  modelEntries = lib.mapAttrs (
-    alias: model:
-    lib.filterAttrs (_: v: v != null) {
-      inherit (model) model provider enabled;
-      base_url = if model.baseUrl != "" then model.baseUrl else null;
-      api_key = if model.apiKeyFile != null then "@MODEL_KEY_${alias}@" else null;
-      context_window = model.contextWindow;
-      capabilities = model.capabilities;
-      temperature = model.temperature;
-      max_tokens = model.maxTokens;
-      reasoning_effort = model.reasoningEffort;
-    }
-  ) cfg.server.models;
-
-  # Shared, parameterised settings submodule so server and console stay in
-  # sync. Only the default SQLite path differs between the two.
-  mkSettingsOption =
-    {
-      defaultDbPath,
-      configFileName,
-    }:
-    lib.mkOption {
-      type = lib.types.submodule {
-        freeformType = settingsFormat.type;
-        options = {
-          database = {
-            backend = lib.mkOption {
-              type = lib.types.enum [
-                "sqlite"
-                "postgresql"
-              ];
-              default = "sqlite";
-              description = "Database backend to use.";
-            };
-            path = lib.mkOption {
-              type = lib.types.nullOr lib.types.str;
-              default = defaultDbPath;
-              description = "Path to the SQLite database file.";
-            };
-            url = lib.mkOption {
-              type = lib.types.nullOr lib.types.str;
-              default = null;
-              description = ''
-                PostgreSQL connection URL. Required when backend is postgresql,
-                unless `services.turnstone.database.createLocally` is enabled or
-                the URL is supplied to the service via an environment variable.
-              '';
-            };
-            pool_size = lib.mkOption {
-              type = lib.types.int;
-              default = 5;
-              description = "Database connection pool size.";
-            };
-          };
-        };
-      };
-      default = { };
-      description = ''
-        Turnstone configuration written to ${configFileName}. Any key accepted
-        by Turnstone's TOML config can be set here via the freeform type.
-        Secrets must use the dedicated `*File` options instead.
-      '';
-    };
+    { target }:
+    lib.optionalString (cfg.mcpEncryptionKeyFile != null) ''
+      ${lib.getExe pkgs.replace-secret} '@MCP_ENCRYPTION_KEY@' "$CREDENTIALS_DIRECTORY/mcp-encryption-key" ${target}
+    '';
+
+  # Compute the effective database URL for PostgreSQL
+  effectivePgUrl =
+    if cfg.database.url != null then
+      cfg.database.url
+    else if cfg.database.createLocally then
+      "postgresql:///${cfg.database.name}?host=/run/postgresql"
+    else
+      null;
+
+  # Shared database section for bootstrap TOML
+  databaseSettings = lib.filterAttrsRecursive (_: v: v != null) {
+    backend = cfg.database.backend;
+    url = if cfg.database.backend == "postgresql" then effectivePgUrl else null;
+    path = if cfg.database.backend == "sqlite" then cfg.database.path else null;
+    pool_size = cfg.database.poolSize;
+  };
 
-  # Shared systemd hardening for both server and console services.
+  # Shared systemd hardening for server and console services.
   sharedServiceConfig = {
     Type = "simple";
     Restart = "on-failure";
@@ -210,7 +85,7 @@ let
     ProcSubset = "pid";
     PrivateUsers = true;
     RemoveIPC = true;
-    # Disabled: the Python runtime needs writable+executable memory.
+    # Python runtime / ctypes needs writable+executable memory mappings.
     MemoryDenyWriteExecute = false;
     SystemCallArchitectures = "native";
     SystemCallFilter = [
@@ -228,38 +103,6 @@ let
     ];
   };
 
-  # Heuristic check for environment-variable names that look like secrets, used
-  # to warn when MCP server `env` values would leak into the world-readable store.
-  looksSecretish =
-    k:
-    let
-      lk = lib.toLower k;
-    in
-    lib.hasInfix "secret" lk
-    || lib.hasInfix "token" lk
-    || lib.hasInfix "password" lk
-    || lib.hasInfix "passwd" lk
-    || lib.hasInfix "apikey" lk
-    || lib.hasInfix "api_key" lk
-    || lib.hasSuffix "_key" lk
-    || lk == "key";
-
-  leakedMcpKeys = lib.unique (
-    lib.flatten (
-      lib.mapAttrsToList (
-        _n: srv: lib.attrNames (lib.filterAttrs (k: _v: looksSecretish k) srv.env)
-      ) cfg.server.mcpServers
-    )
-  );
-
-  bothComponentsPgLocal =
-    cfg.database.createLocally
-    && cfg.server.enable
-    && cfg.server.settings.database.backend == "postgresql"
-    && cfg.console.enable
-    && cfg.console.settings.database.backend == "postgresql"
-    && cfg.server.database.name == cfg.console.database.name;
-
 in
 {
   meta.maintainers = [ lib.maintainers.timvherpen ];
@@ -334,20 +177,61 @@ in
       '';
     };
 
-    # ── Database provisioning ────────────────────────────────────────
+    # ── Database (Deployment-level shared storage) ───────────────────
 
     database = {
+      backend = lib.mkOption {
+        type = lib.types.enum [
+          "postgresql"
+          "sqlite"
+        ];
+        default = "postgresql";
+        description = "Database backend for Turnstone persistence (shared by server and console).";
+      };
+
       createLocally = lib.mkOption {
         type = lib.types.bool;
         default = true;
         description = ''
-          Automatically provision local PostgreSQL databases and connect via
+          Automatically provision local PostgreSQL database and connect via
           the Unix socket (peer auth, no password). Ignored when the backend is
           sqlite. When disabled, the connection URL must be provided via
-          `services.turnstone.<component>.settings.database.url` or an
-          environment variable.
+          `services.turnstone.database.url` or an environment variable.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "turnstone";
+        description = "PostgreSQL database name.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "turnstone";
+        description = "PostgreSQL user name.";
+      };
+
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          PostgreSQL connection URL. Required when backend is postgresql and
+          `createLocally` is false, unless supplied via an environment variable.
         '';
       };
+
+      path = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = "${stateDir}/turnstone.db";
+        description = "Path to the SQLite database file.";
+      };
+
+      poolSize = lib.mkOption {
+        type = lib.types.int;
+        default = 5;
+        description = "Database connection pool size.";
+      };
     };
 
     # ── Server ───────────────────────────────────────────────────────
@@ -355,19 +239,6 @@ in
     server = {
       enable = lib.mkEnableOption "Turnstone API server";
 
-      database = {
-        name = lib.mkOption {
-          type = lib.types.str;
-          default = "turnstone";
-          description = "PostgreSQL database name for the server.";
-        };
-        user = lib.mkOption {
-          type = lib.types.str;
-          default = "turnstone";
-          description = "PostgreSQL user name for the server.";
-        };
-      };
-
       host = lib.mkOption {
         type = lib.types.str;
         default = "127.0.0.1";
@@ -413,7 +284,7 @@ in
       environmentFile = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
-        description = "Path to an EnvironmentFile loaded by the systemd service. Useful for providing secrets. The file is not added to the Nix store.";
+        description = "Path to an EnvironmentFile loaded by the systemd service. Useful for providing secrets.";
       };
 
       mcpServers = lib.mkOption {
@@ -436,7 +307,7 @@ in
                   Environment variables for the MCP server process. These are
                   written to `mcp.json`, which lives in the world-readable Nix
                   store, so do not place secrets here — provide them at runtime
-                  (e.g. via `services.turnstone.server.environmentFile`) instead.
+                  via `environmentFile` instead.
                 '';
               };
             };
@@ -446,75 +317,10 @@ in
         description = "MCP server definitions included in mcp.json.";
       };
 
-      models = lib.mkOption {
-        type = lib.types.attrsOf (
-          lib.types.submodule {
-            options = {
-              model = lib.mkOption {
-                type = lib.types.str;
-                description = "Upstream model identifier (e.g. `gpt-4o`, `claude-3.5-sonnet`).";
-              };
-              provider = lib.mkOption {
-                type = lib.types.enum [
-                  "openai"
-                  "anthropic"
-                ];
-                default = "openai";
-                description = "LLM provider backend.";
-              };
-              baseUrl = lib.mkOption {
-                type = lib.types.str;
-                default = "";
-                description = "Custom API base URL. Leave empty to use the provider default.";
-              };
-              apiKeyFile = lib.mkOption {
-                type = lib.types.nullOr lib.types.path;
-                default = null;
-                description = ''
-                  Path to a file containing the API key for this model. Loaded
-                  via systemd `LoadCredential`.
-                '';
-              };
-              contextWindow = lib.mkOption {
-                type = lib.types.int;
-                default = 131072;
-                description = "Maximum context window size in tokens.";
-              };
-              capabilities = lib.mkOption {
-                type = lib.types.listOf lib.types.str;
-                default = [ "tool_call" ];
-                description = "List of model capabilities (e.g. `tool_call`, `tool_search`).";
-              };
-              enabled = lib.mkOption {
-                type = lib.types.bool;
-                default = true;
-                description = "Whether this model is active.";
-              };
-              temperature = lib.mkOption {
-                type = lib.types.nullOr lib.types.float;
-                default = null;
-                description = "Sampling temperature override.";
-              };
-              maxTokens = lib.mkOption {
-                type = lib.types.nullOr lib.types.int;
-                default = null;
-                description = "Maximum output tokens override.";
-              };
-              reasoningEffort = lib.mkOption {
-                type = lib.types.nullOr lib.types.str;
-                default = null;
-                description = "Reasoning effort level (provider-specific).";
-              };
-            };
-          }
-        );
+      extraBootstrapSettings = lib.mkOption {
+        type = settingsFormat.type;
         default = { };
-        description = "Model definitions written to the `[models]` section of config.toml.";
-      };
-
-      settings = mkSettingsOption {
-        defaultDbPath = "${serverStateDir}/turnstone.db";
-        configFileName = "config.toml";
+        description = "Additional bootstrap settings written to server config.toml.";
       };
     };
 
@@ -523,19 +329,6 @@ in
     console = {
       enable = lib.mkEnableOption "Turnstone Console (admin dashboard)";
 
-      database = {
-        name = lib.mkOption {
-          type = lib.types.str;
-          default = "turnstone-console";
-          description = "PostgreSQL database name for the console.";
-        };
-        user = lib.mkOption {
-          type = lib.types.str;
-          default = "turnstone-console";
-          description = "PostgreSQL user name for the console.";
-        };
-      };
-
       host = lib.mkOption {
         type = lib.types.str;
         default = "127.0.0.1";
@@ -572,12 +365,13 @@ in
       environmentFile = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
-        description = "Path to an EnvironmentFile loaded by the systemd service. Useful for providing secrets. The file is not added to the Nix store.";
+        description = "Path to an EnvironmentFile loaded by the systemd service. Useful for providing secrets.";
       };
 
-      settings = mkSettingsOption {
-        defaultDbPath = "${consoleStateDir}/turnstone-console.db";
-        configFileName = "console-config.toml";
+      extraBootstrapSettings = lib.mkOption {
+        type = settingsFormat.type;
+        default = { };
+        description = "Additional bootstrap settings written to console-config.toml.";
       };
     };
   };
@@ -594,145 +388,65 @@ in
     })
 
     # ── Assertions ─────────────────────────────────────────────────
-    (lib.mkIf cfg.server.enable {
-      assertions = [
-        {
-          assertion =
-            cfg.server.settings.database.backend != "sqlite" || cfg.server.settings.database.path != null;
-          message = "services.turnstone.server.settings.database.path is required when using the SQLite backend.";
-        }
-      ];
-    })
-    (lib.mkIf cfg.console.enable {
+    (lib.mkIf (cfg.server.enable || cfg.console.enable) {
       assertions = [
         {
-          assertion =
-            cfg.console.settings.database.backend != "sqlite" || cfg.console.settings.database.path != null;
-          message = "services.turnstone.console.settings.database.path is required when using the SQLite backend.";
+          assertion = cfg.database.backend != "sqlite" || cfg.database.path != null;
+          message = "services.turnstone.database.path is required when using the SQLite backend.";
         }
         {
-          assertion =
-            !(
-              cfg.server.enable
-              && cfg.console.enable
-              && cfg.server.settings.database.backend == "sqlite"
-              && cfg.console.settings.database.backend == "sqlite"
-              && cfg.server.settings.database.path == cfg.console.settings.database.path
-            );
-          message = "services.turnstone: server and console must not share the same SQLite database path.";
+          assertion = !(cfg.server.enable && cfg.console.enable && cfg.server.port == cfg.console.port && cfg.server.host == cfg.console.host);
+          message = "services.turnstone: server and console cannot bind to the same host and port.";
         }
       ];
-    })
 
-    # ── Warnings ───────────────────────────────────────────────────
-    (lib.mkIf (cfg.server.enable || cfg.console.enable) {
       warnings =
         lib.optional
           (
-            cfg.server.enable
-            && cfg.server.settings.database.backend == "postgresql"
-            && cfg.server.settings.database.url == null
+            cfg.database.backend == "postgresql"
+            && cfg.database.url == null
             && !cfg.database.createLocally
           )
-          "services.turnstone.server: PostgreSQL backend is selected but no database.url is set and database.createLocally is false. Provide the connection URL via services.turnstone.server.settings.database.url or an environment file."
-        ++
-          lib.optional
-            (
-              cfg.console.enable
-              && cfg.console.settings.database.backend == "postgresql"
-              && cfg.console.settings.database.url == null
-              && !cfg.database.createLocally
-            )
-            "services.turnstone.console: PostgreSQL backend is selected but no database.url is set and database.createLocally is false. Provide the connection URL via services.turnstone.console.settings.database.url or an environment file."
-        ++ lib.optional (cfg.server.enable && leakedMcpKeys != [ ]) (
-          "services.turnstone.server.mcpServers: environment keys that look like secrets ("
-          + lib.concatStringsSep ", " leakedMcpKeys
-          + ") are written to mcp.json in the world-readable Nix store. Provide such values at runtime instead."
-        )
-        ++
-          lib.optional
-            (
-              cfg.server.enable
-              && cfg.server.settings.database.backend == "postgresql"
-              && cfg.server.settings.database.url != null
-              && cfg.database.createLocally
-            )
-            "services.turnstone.server: a custom database.url is set but database.createLocally is also true. The locally provisioned database will be created but not used."
+          "services.turnstone: PostgreSQL backend is selected but no database.url is set and database.createLocally is false. Provide the connection URL via services.turnstone.database.url or an environment file."
         ++
           lib.optional
             (
-              cfg.console.enable
-              && cfg.console.settings.database.backend == "postgresql"
-              && cfg.console.settings.database.url != null
+              cfg.database.backend == "postgresql"
+              && cfg.database.url != null
               && cfg.database.createLocally
             )
-            "services.turnstone.console: a custom database.url is set but database.createLocally is also true. The locally provisioned database will be created but not used."
-        ++ lib.optional bothComponentsPgLocal (
-          "services.turnstone: both server and console use PostgreSQL with database.createLocally; they share a single database/user ('"
-          + cfg.server.database.name
-          + "'). Ensure their schemas are compatible."
-        );
+            "services.turnstone: a custom database.url is set but database.createLocally is also true. The locally provisioned database will be created but not used.";
     })
 
     # ── PostgreSQL auto-provisioning ───────────────────────────────
-    (lib.mkIf cfg.database.createLocally (
-      lib.mkMerge [
-        (lib.mkIf (cfg.server.enable && cfg.server.settings.database.backend == "postgresql") {
-          assertions = [
-            {
-              assertion = cfg.server.database.user == cfg.server.database.name;
-              message = "services.turnstone.server.database.user must equal database.name when database.createLocally is true.";
-            }
-          ];
-          services.postgresql = {
-            enable = true;
-            ensureDatabases = [ cfg.server.database.name ];
-            ensureUsers = [
-              {
-                name = cfg.server.database.user;
-                ensureDBOwnership = true;
-              }
-            ];
-          };
-        })
-        (lib.mkIf (cfg.console.enable && cfg.console.settings.database.backend == "postgresql") {
-          assertions = [
-            {
-              assertion = cfg.console.database.user == cfg.console.database.name;
-              message = "services.turnstone.console.database.user must equal database.name when database.createLocally is true.";
-            }
-          ];
-          services.postgresql = {
-            enable = true;
-            ensureDatabases = [ cfg.console.database.name ];
-            ensureUsers = [
-              {
-                name = cfg.console.database.user;
-                ensureDBOwnership = true;
-              }
-            ];
-          };
-        })
-      ]
-    ))
+    (lib.mkIf (cfg.database.createLocally && cfg.database.backend == "postgresql" && (cfg.server.enable || cfg.console.enable)) {
+      assertions = [
+        {
+          assertion = cfg.database.user == cfg.database.name;
+          message = "services.turnstone.database.user must equal database.name when database.createLocally is true for peer authentication.";
+        }
+      ];
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ cfg.database.name ];
+        ensureUsers = [
+          {
+            name = cfg.database.user;
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+    })
 
     # ── User / group ───────────────────────────────────────────────
-    (lib.mkIf cfg.server.enable {
+    (lib.mkIf (cfg.server.enable || cfg.console.enable) {
       users.users.turnstone = {
         isSystemUser = true;
         group = "turnstone";
-        home = serverStateDir;
+        home = stateDir;
       };
       users.groups.turnstone = { };
     })
-    (lib.mkIf cfg.console.enable {
-      users.users."turnstone-console" = {
-        isSystemUser = true;
-        group = "turnstone-console";
-        home = consoleStateDir;
-      };
-      users.groups."turnstone-console" = { };
-    })
 
     # ── Firewall ───────────────────────────────────────────────────
     (lib.mkIf cfg.openFirewall {
@@ -750,26 +464,22 @@ in
             }) cfg.server.mcpServers;
           };
 
-          serverSettings = mkMergedSettings {
-            settings = cfg.server.settings;
-            dbName = cfg.server.database.name;
-            extraSettings = {
-              server = {
-                inherit (cfg.server) host port;
-              };
-              models = modelEntries;
+          serverSettings = lib.recursiveUpdate {
+            server = {
+              inherit (cfg.server) host port;
             };
-          };
+            database = databaseSettings;
+            security = lib.optionalAttrs (cfg.mcpEncryptionKeyFile != null) {
+              mcp_token_encryption_key = "@MCP_ENCRYPTION_KEY@";
+            };
+          } cfg.server.extraBootstrapSettings;
 
           serverConfigFile = settingsFormat.generate "turnstone-server-config.toml" serverSettings;
 
           setupScript = pkgs.writeShellScript "turnstone-server-setup" ''
             set -euo pipefail
-            install -m 0600 ${serverConfigFile} ${serverStateDir}/config.toml
-            ${mkReplaceSecretLines {
-              isServer = true;
-              target = "${serverStateDir}/config.toml";
-            }}
+            install -m 0600 ${serverConfigFile} ${stateDir}/config.toml
+            ${mkReplaceSecretLines { target = "${stateDir}/config.toml"; }}
           '';
         in
         {
@@ -778,10 +488,10 @@ in
             "network.target"
           ]
           ++ lib.optional (
-            cfg.server.settings.database.backend == "postgresql" && cfg.database.createLocally
+            cfg.database.backend == "postgresql" && cfg.database.createLocally
           ) "postgresql.service";
           requires = lib.optional (
-            cfg.server.settings.database.backend == "postgresql" && cfg.database.createLocally
+            cfg.database.backend == "postgresql" && cfg.database.createLocally
           ) "postgresql.service";
           wantedBy = [ "multi-user.target" ];
 
@@ -789,7 +499,7 @@ in
             User = "turnstone";
             Group = "turnstone";
             StateDirectory = "turnstone";
-            WorkingDirectory = serverStateDir;
+            WorkingDirectory = stateDir;
             LoadCredential = mkLoadCredentials { isServer = true; };
             ExecStartPre = [ "${setupScript}" ];
             EnvironmentFile = lib.optional (cfg.server.environmentFile != null) cfg.server.environmentFile;
@@ -810,7 +520,7 @@ in
               lib.escapeShellArgs (
                 [
                   "--config"
-                  "${serverStateDir}/config.toml"
+                  "${stateDir}/config.toml"
                   "--log-level"
                   cfg.server.logLevel
                   "--log-format"
@@ -830,25 +540,18 @@ in
     (lib.mkIf cfg.console.enable {
       systemd.services.turnstone-console =
         let
-          consoleSettings = mkMergedSettings {
-            settings = cfg.console.settings;
-            dbName = cfg.console.database.name;
-            extraSettings = {
-              console = {
-                inherit (cfg.console) host port;
-              };
+          consoleSettings = lib.recursiveUpdate {
+            console = {
+              inherit (cfg.console) host port;
             };
-          };
+            database = databaseSettings;
+          } cfg.console.extraBootstrapSettings;
 
           consoleConfigFile = settingsFormat.generate "turnstone-console-config.toml" consoleSettings;
 
           setupScript = pkgs.writeShellScript "turnstone-console-setup" ''
             set -euo pipefail
             install -m 0600 ${consoleConfigFile} ${consoleStateDir}/console-config.toml
-            ${mkReplaceSecretLines {
-              isServer = false;
-              target = "${consoleStateDir}/console-config.toml";
-            }}
           '';
         in
         {
@@ -857,16 +560,16 @@ in
             "network.target"
           ]
           ++ lib.optional (
-            cfg.console.settings.database.backend == "postgresql" && cfg.database.createLocally
+            cfg.database.backend == "postgresql" && cfg.database.createLocally
           ) "postgresql.service";
           requires = lib.optional (
-            cfg.console.settings.database.backend == "postgresql" && cfg.database.createLocally
+            cfg.database.backend == "postgresql" && cfg.database.createLocally
           ) "postgresql.service";
           wantedBy = [ "multi-user.target" ];
 
           serviceConfig = sharedServiceConfig // {
-            User = "turnstone-console";
-            Group = "turnstone-console";
+            User = "turnstone";
+            Group = "turnstone";
             StateDirectory = "turnstone-console";
             WorkingDirectory = consoleStateDir;
             LoadCredential = mkLoadCredentials { isServer = false; };
