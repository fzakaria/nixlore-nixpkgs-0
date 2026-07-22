From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/hindsight-api: add module
Date: Wed, 22 Jul 2026 16:34:30 +0000
Message-ID: <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
In-Reply-To: <544604@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604/commits/1f27f624970bc49d6b969fcf593eef81a2288dde
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds services.hindsight-api, a systemd service running the hindsight-api
FastAPI server against PostgreSQL (with the pgvector extension provisioned
when database.createLocally is true). The ~200 HINDSIGHT_API_* env vars are
exposed via a free-form settings option plus an environmentFile for secrets;
typed options (host/port/database) stay authoritative over settings so the
firewall and derived DB URI cannot drift. Migrations run on server startup
(upstream default) and the worker runs in-process (upstream standalone mode).

The service runs as a named hindsight user/group that doubles as the
PostgreSQL role: NixOS uses peer authentication on the local socket, so the
OS user and the DB role must share a name. The local socket URI is the
host-less form postgresql://hindsight@/<db> rather than ...?host=/run/postgresql
because hindsight's to_libpq_url percent-encodes query values and the resulting
% breaks alembic's configparser; omitting host= is safe since NixOS' PostgreSQL
patches DEFAULT_PGSOCKET_DIR to /run/postgresql.

Includes a NixOS test that provisions PostgreSQL + pgvector and boots the
server end-to-end (DB connect via peer auth, startup migrations, /health 200).

Assisted-by: Z.Ai/GLM
---
 .../manual/release-notes/rl-2611.section.md   |   1 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/hindsight-api.nix | 226 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/hindsight-api.nix                 |  36 +++
 5 files changed, 265 insertions(+)
 create mode 100644 nixos/modules/services/misc/hindsight-api.nix
 create mode 100644 nixos/tests/hindsight-api.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 95067d3983a1..087087a37533 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -65,6 +65,7 @@
 - [Aurral](https://aurral.org), a Lidarr companion for self-hosted music discovery. Available as [services.aurral](#opt-services.aurral.enable).
 
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
+- [hindsight-api](https://github.com/vectorize-io/hindsight), a semantic agent-memory server exposing retain/recall/reflect operations over a PostgreSQL+pgvector store. Available as [services.hindsight-api](#opt-services.hindsight-api.enable).
 
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 50c362a9a6d5..a449dc5e9cd6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -918,6 +918,7 @@
   ./services/misc/guix
   ./services/misc/headphones.nix
   ./services/misc/heisenbridge.nix
+  ./services/misc/hindsight-api.nix
   ./services/misc/homepage-dashboard.nix
   ./services/misc/hyprwhspr-rs.nix
   ./services/misc/ihaskell.nix
diff --git a/nixos/modules/services/misc/hindsight-api.nix b/nixos/modules/services/misc/hindsight-api.nix
new file mode 100644
index 000000000000..7e5e916a2143
--- /dev/null
+++ b/nixos/modules/services/misc/hindsight-api.nix
@@ -0,0 +1,226 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.hindsight-api;
+  inherit (lib) mkIf mkOption types;
+  # Socket URI: explicit role for peer auth (PG role == dynamic service user
+  # "hindsight-api"); no ?host= since hindsight percent-encodes query values,
+  # breaking alembic. NixOS patches DEFAULT_PGSOCKET_DIR to /run/postgresql.
+  dbUri =
+    if cfg.database.uri != null then
+      cfg.database.uri
+    else if cfg.database.createLocally then
+      "postgresql://hindsight-api@/${cfg.database.name}"
+    else
+      null;
+in
+{
+  meta.maintainers = with lib.maintainers; [ gdifolco ];
+
+  options.services.hindsight-api = {
+    enable = lib.mkEnableOption "hindsight-api server";
+
+    package = lib.mkPackageOption pkgs [ "python3Packages" "hindsight-api" ] { };
+
+    host = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = ''
+        IP address the hindsight-api server binds to.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8888;
+      description = ''
+        Port the hindsight-api server listens on.
+      '';
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Open ports in the firewall for the hindsight-api server.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      description = ''
+        Free-form `HINDSIGHT_API_*` environment variables passed to the server
+        (e.g. `HINDSIGHT_API_LLM_PROVIDER`, `HINDSIGHT_API_EMBEDDINGS_PROVIDER`,
+        `HINDSIGHT_API_RERANKER_PROVIDER`). Values must be strings; use
+        `toString` for numerics.
+
+        The packaged `hindsight-api` ships no local embeddings, reranker or LLM
+        runtime, so the upstream default `local` providers cannot be used. Set
+        `HINDSIGHT_API_EMBEDDINGS_PROVIDER` (openai/gemini/cohere/tei/…) and
+        `HINDSIGHT_API_RERANKER_PROVIDER` (a remote provider, or `none`) plus the
+        corresponding API keys. Prefer [](#opt-services.hindsight-api.environmentFile)
+        for secrets.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.externalPath;
+      default = null;
+      description = ''
+        Environment file, e.g. for `HINDSIGHT_API_LLM_API_KEY` or a
+        `HINDSIGHT_API_DATABASE_URL` containing a password.
+      '';
+    };
+
+    database = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to provision a local PostgreSQL database with the pgvector
+          extension for hindsight-api.
+        '';
+      };
+
+      name = mkOption {
+        type = types.str;
+        default = "hindsight";
+        description = ''
+          Name of the local PostgreSQL database. Only used when
+          [](#opt-services.hindsight-api.database.createLocally) is enabled.
+        '';
+      };
+
+      uri = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Database URI overriding the locally derived socket URI. When `null`
+          and [](#opt-services.hindsight-api.database.createLocally) is enabled, a
+          local peer-authenticated socket URI is derived; otherwise
+          `HINDSIGHT_API_DATABASE_URL` must be provided through
+          [](#opt-services.hindsight-api.settings) or
+          [](#opt-services.hindsight-api.environmentFile).
+
+          An external database must have the `vector` (pgvector) extension
+          installed.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.database.createLocally
+          || cfg.database.uri != null
+          || cfg.settings ? "HINDSIGHT_API_DATABASE_URL"
+          || cfg.environmentFile != null;
+        message = "hindsight-api needs a database URL: set services.hindsight-api.database.uri, or HINDSIGHT_API_DATABASE_URL in settings/environmentFile.";
+      }
+    ];
+
+    services.postgresql = mkIf cfg.database.createLocally {
+      enable = true;
+      extensions = ps: with ps; [ pgvector ];
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [ { name = "hindsight-api"; } ];
+    };
+
+    systemd.services.postgresql-setup.serviceConfig.ExecStartPost =
+      let
+        sqlFile = pkgs.writeText "hindsight-pgvector.sql" ''
+          ALTER DATABASE "${cfg.database.name}" OWNER TO "hindsight-api";
+          CREATE EXTENSION IF NOT EXISTS vector;
+        '';
+      in
+      mkIf cfg.database.createLocally [
+        ''${lib.getExe' config.services.postgresql.package "psql"} -d "${cfg.database.name}" -f "${sqlFile}"''
+      ];
+
+    systemd.services.hindsight-api = {
+      description = "hindsight-api server";
+      after = [
+        "network-online.target"
+      ]
+      ++ lib.optionals cfg.database.createLocally [
+        "postgresql.target"
+        "postgresql-setup.service"
+      ];
+      wants = [
+        "network-online.target"
+      ]
+      ++ lib.optionals cfg.database.createLocally [
+        "postgresql.target"
+        "postgresql-setup.service"
+      ];
+      requires = lib.optionals cfg.database.createLocally [
+        "postgresql.target"
+        "postgresql-setup.service"
+      ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment =
+        cfg.settings
+        // {
+          HINDSIGHT_API_HOST = cfg.host;
+          HINDSIGHT_API_PORT = toString cfg.port;
+        }
+        // (lib.optionalAttrs (dbUri != null) { HINDSIGHT_API_DATABASE_URL = dbUri; });
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe' cfg.package "hindsight-api"}";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
+        Type = "simple";
+        Restart = "on-failure";
+        RestartSec = 5;
+        DynamicUser = true;
+        StateDirectory = "hindsight-api";
+        RuntimeDirectory = "hindsight-api";
+        RuntimeDirectoryMode = "0700";
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 440bf284f83c..08bc6a415757 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -863,6 +863,7 @@ in
     systemdStage1 = true;
   };
   hickory-dns = runTest ./hickory-dns.nix;
+  hindsight-api = runTest ./hindsight-api.nix;
   hister = runTest ./hister.nix;
   hitch = runTest ./hitch;
   hledger-web = runTest ./hledger-web.nix;
diff --git a/nixos/tests/hindsight-api.nix b/nixos/tests/hindsight-api.nix
new file mode 100644
index 000000000000..4c11794efaf0
--- /dev/null
+++ b/nixos/tests/hindsight-api.nix
@@ -0,0 +1,36 @@
+{ lib, ... }:
+{
+  name = "hindsight-api";
+  meta.maintainers = with lib.maintainers; [ gdifolco ];
+
+  nodes.server = { ... }: {
+    services.hindsight-api = {
+      enable = true;
+      host = "0.0.0.0";
+      port = 8888;
+      openFirewall = true;
+      # No local LLM/embeddings/reranker runtime is packaged; hermetic provider
+      # choices ("none" LLM, "rrf" reranker, lazy OpenAI embeddings) boot offline.
+      settings = {
+        HINDSIGHT_API_LLM_PROVIDER = "none";
+        HINDSIGHT_API_EMBEDDINGS_PROVIDER = "openai";
+        HINDSIGHT_API_EMBEDDINGS_OPENAI_API_KEY = "sk-test-dummy";
+        HINDSIGHT_API_RERANKER_PROVIDER = "rrf";
+        HINDSIGHT_API_SKIP_LLM_VERIFICATION = "true";
+        HINDSIGHT_API_MODEL_INIT_TIMEOUT = "10";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_until_succeeds(
+        "sudo -u postgres psql -d hindsight -tAc \"SELECT extname FROM pg_extension WHERE extname='vector'\" | grep -q vector",
+        timeout=60,
+    )
+
+    server.wait_for_unit("hindsight-api.service", timeout=60)
+    server.wait_until_succeeds("curl -fsS http://localhost:8888/health", timeout=90)
+  '';
+}
