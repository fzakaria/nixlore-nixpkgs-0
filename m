From: "Athan Clark" <athan.clark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/openchronology: init
Date: Thu, 12 Nov 2026 06:01:45 +0000
Message-ID: <587041.patch.b31d9603ce45@nixpkgs.nixlore.dev>
In-Reply-To: <587041@nixpkgs.nixlore.dev>
References: <587041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587041/commits/b31d9603ce45d32c7b2eccac737fef95c0ce2e67
X-GitHub-Login: athanclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/openchronology.nix      | 483 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 .../tests/web-apps/openchronology/client.mjs  |  70 +++
 .../tests/web-apps/openchronology/default.nix |  75 +++
 6 files changed, 632 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/openchronology.nix
 create mode 100644 nixos/tests/web-apps/openchronology/client.mjs
 create mode 100644 nixos/tests/web-apps/openchronology/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d0d80e9e2ce3..5c3ed67cd82b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -31,6 +31,8 @@
 
 - Management of `$XDG_*_HOME` environment variables from [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/). Available as [xdg.directories](#opt-xdg.directories.enable).
 
+- [OpenChronology](https://github.com/openchronology/timeline-app), an editor and publishing platform for timelines with exact times. Available as [services.openchronology](#opt-services.openchronology.enable).
+
 - Enable [Dux Calendar](#opt-programs.dux-calendar.enable):
 
   ```nix
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8875a29a26dc..11faf1c8c43e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1831,6 +1831,7 @@
   ./services/web-apps/oncall.nix
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/open-web-calendar.nix
+  ./services/web-apps/openchronology.nix
   ./services/web-apps/opencloud.nix
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/openwebrx.nix
diff --git a/nixos/modules/services/web-apps/openchronology.nix b/nixos/modules/services/web-apps/openchronology.nix
new file mode 100644
index 000000000000..e1a25c89fa93
--- /dev/null
+++ b/nixos/modules/services/web-apps/openchronology.nix
@@ -0,0 +1,483 @@
+# OpenChronology's server on NixOS: system users (the log importers their own), a local
+# PostgreSQL database with pgmp, a generated AUTH_ENCRYPTION_KEY, the migration before each
+# start, the server as a hardened systemd service, and optionally the mail worker, the log
+# importers and an nginx virtual host in front of it.
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.openchronology;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    types
+    ;
+  state = "/var/lib/openchronology";
+  # The settings as the server reads them: strings, with booleans as 1 and 0.
+  environment = lib.mapAttrs (
+    _: value: if lib.isBool value then (if value then "1" else "0") else toString value
+  ) cfg.settings;
+  # The systemd hardening of the Debian units.
+  hardening = {
+    NoNewPrivileges = true;
+    CapabilityBoundingSet = "";
+    PrivateTmp = true;
+    PrivateDevices = true;
+    ProtectSystem = "strict";
+    ProtectHome = true;
+    ProtectKernelTunables = true;
+    ProtectKernelModules = true;
+    ProtectKernelLogs = true;
+    ProtectControlGroups = true;
+    ProtectClock = true;
+    RestrictSUIDSGID = true;
+    RestrictNamespaces = true;
+    # AF_NETLINK is for Node's network interface list.
+    RestrictAddressFamilies = [
+      "AF_UNIX"
+      "AF_INET"
+      "AF_INET6"
+      "AF_NETLINK"
+    ];
+    LockPersonality = true;
+    SystemCallArchitectures = "native";
+    SystemCallFilter = [ "@system-service" ];
+    SystemCallErrorNumber = "EPERM";
+    UMask = "0077";
+  };
+  # A service running one of the package's commands as the openchronology user, with the
+  # settings, the generated key and the administrator's environment file (which wins).
+  service =
+    {
+      description,
+      command,
+      extra ? { },
+    }:
+    {
+      inherit description;
+      after = [
+        "network.target"
+        "openchronology-setup.service"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.service"
+      ++ lib.optional (command != "openchronology-server") "openchronology.service";
+      requires = [ "openchronology-setup.service" ];
+      # The workers after the server, which migrates the database as it starts.
+      wants = lib.optional (command != "openchronology-server") "openchronology.service";
+      wantedBy = [ "multi-user.target" ];
+      inherit environment;
+      serviceConfig =
+        hardening
+        // {
+          Type = "simple";
+          User = "openchronology";
+          Group = "openchronology";
+          EnvironmentFile = [
+            "${state}/generated.env"
+          ]
+          ++ lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+          ExecStart = "${cfg.package}/bin/${command}";
+          Restart = "on-failure";
+          RestartSec = 5;
+          # Node exits with 128 + SIGTERM when stopped; that is a clean stop, not a failure.
+          SuccessExitStatus = 143;
+          WorkingDirectory = "${cfg.package}/lib/openchronology";
+        }
+        // extra;
+    };
+  # A log importer: as the openchronology-logs user, with only its own settings and
+  # environment file, not the server's settings, generated key or environment file. It cannot
+  # log in to the local database, which has no role for it.
+  logService =
+    {
+      description,
+      command,
+      settings,
+      environmentFile,
+      extra ? { },
+    }:
+    {
+      inherit description;
+      after = [
+        "network.target"
+        "openchronology.service"
+      ];
+      wants = [ "openchronology.service" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = {
+        OCH_API_URL = "http://${cfg.host}:${toString cfg.port}";
+      }
+      // settings;
+      serviceConfig =
+        hardening
+        // {
+          Type = "simple";
+          User = "openchronology-logs";
+          Group = "openchronology-logs";
+          EnvironmentFile = lib.optional (environmentFile != null) environmentFile;
+          ExecStart = "${cfg.package}/bin/${command}";
+          Restart = "on-failure";
+          RestartSec = 10;
+          # Node exits with 128 + SIGTERM when stopped; that is a clean stop, not a failure.
+          SuccessExitStatus = 143;
+          WorkingDirectory = "${cfg.package}/lib/openchronology";
+          # Other users' processes are hidden from it.
+          ProtectProc = "invisible";
+        }
+        // extra;
+    };
+  # A log importer's own environment file.
+  logEnvironmentFile =
+    name:
+    mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/openchronology-${name}.env";
+      description = ''
+        A file of KEY=value lines with the ${name} importer's secrets, such as OCH_API_KEY,
+        overriding its `settings`. Only it reads this file, and it does not read the server's
+        `environmentFile`. Files its settings name (routes, keys) must be readable by the
+        openchronology-logs user.
+      '';
+    };
+in
+{
+  options.services.openchronology = {
+    enable = mkEnableOption "OpenChronology, the exact timeline platform";
+
+    package = mkPackageOption pkgs "openchronology-server" { };
+
+    origin = mkOption {
+      type = types.str;
+      example = "https://timelines.example.org";
+      description = ''
+        The public origin, exactly as people reach it, without a trailing slash (APP_ORIGIN).
+        The server refuses an http:// origin other than localhost unless
+        `settings.ALLOW_INSECURE_ORIGIN` is set.
+      '';
+    };
+
+    host = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = "The address the server listens on (HOST). Keep it on loopback behind nginx.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 5173;
+      description = "The port the server listens on (PORT).";
+    };
+
+    settings = mkOption {
+      type = types.attrsOf (
+        types.oneOf [
+          types.str
+          types.int
+          types.bool
+        ]
+      );
+      default = { };
+      example = {
+        PLATFORM_NAME = "Our timelines";
+        TIMELINE_LINK_LIMIT = 5000;
+        LANDING_PAGE = true;
+      };
+      description = ''
+        Further configuration, as environment variables: any setting in
+        [openchronology.env](https://github.com/openchronology/timeline-app/blob/main/deploy/debian-server/openchronology.env). Booleans become 1 and 0. Keep secrets
+        (RESEND_API_KEY, ADMIN_INITIAL_PASSWORD, OAuth secrets) in `environmentFile`
+        instead: these are written to the world-readable Nix store.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/openchronology.env";
+      description = ''
+        A file of KEY=value lines with secrets, read by every OpenChronology service and
+        overriding `settings`. AUTH_ENCRYPTION_KEY may be given here; otherwise one is generated
+        on first start in ${state}/generated.env (back it up apart from the database).
+      '';
+    };
+
+    database = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Run PostgreSQL on this machine with the pgmp extension, and create the database and
+          its role (both named openchronology, reached by peer authentication over the Unix
+          socket). Otherwise set DATABASE_URL in `settings` or `environmentFile`, to a database
+          where a superuser has run CREATE EXTENSION pgmp.
+        '';
+      };
+    };
+
+    mail.enable = mkEnableOption ''
+      the account email worker, which sends sign-up, sign-in and other account mail through
+      Resend (RESEND_API_KEY and AUTH_EMAIL_FROM)
+    '';
+
+    syslog = {
+      enable = mkEnableOption "the syslog receiver, which records syslog messages as timelines";
+      environmentFile = logEnvironmentFile "syslog";
+      settings = mkOption {
+        type = types.attrsOf types.str;
+        default = { };
+        example = {
+          SYSLOG_HOST = "0.0.0.0";
+          SYSLOG_PORT = "5514";
+          SYSLOG_ROUTES = "/etc/openchronology/syslog-routes.json";
+        };
+        description = ''
+          Its configuration ([syslog.env](https://github.com/openchronology/timeline-app/blob/main/deploy/debian-server/syslog.env)). OCH_API_URL defaults to this
+          server; give its OCH_API_KEY in its own `environmentFile`.
+        '';
+      };
+    };
+
+    github = {
+      enable = mkEnableOption "the GitHub receiver, which records issues and pull requests as timelines";
+      environmentFile = logEnvironmentFile "github";
+      settings = mkOption {
+        type = types.attrsOf types.str;
+        default = { };
+        example = {
+          GITHUB_PORT = "5580";
+          GITHUB_ROUTES = "/etc/openchronology/github-routes.json";
+        };
+        description = ''
+          Its configuration ([github.env](https://github.com/openchronology/timeline-app/blob/main/deploy/debian-server/github.env)). OCH_API_URL defaults to this
+          server and GITHUB_STATE to a file in its state directory; give its OCH_API_KEY and
+          GITHUB_WEBHOOK_SECRET (and GITHUB_TOKEN) in its own `environmentFile`.
+        '';
+      };
+    };
+
+    journald = {
+      enable = mkEnableOption "the journald follower, which records the systemd journal as timelines";
+      environmentFile = logEnvironmentFile "journald";
+      settings = mkOption {
+        type = types.attrsOf types.str;
+        default = { };
+        example = {
+          JOURNALD_TIMELINE = "00000000-0000-0000-0000-000000000000";
+          JOURNALD_UNITS = "nginx.service";
+        };
+        description = ''
+          Its configuration ([journald.env](https://github.com/openchronology/timeline-app/blob/main/deploy/debian-server/journald.env)). OCH_API_URL defaults to this
+          server; give its OCH_API_KEY in its own `environmentFile`.
+        '';
+      };
+    };
+
+    nginx = {
+      enable = mkEnableOption "an nginx virtual host in front of the server";
+      hostName = mkOption {
+        type = types.str;
+        default = lib.head (
+          lib.splitString ":" (lib.removePrefix "https://" (lib.removePrefix "http://" cfg.origin))
+        );
+        defaultText = lib.literalExpression "the host of `origin`";
+        description = ''
+          The virtual host's name. Set `services.nginx.virtualHosts.<name>.enableACME` and
+          `forceSSL` for HTTPS.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      services.openchronology.settings = {
+        APP_ORIGIN = lib.mkDefault cfg.origin;
+        HOST = lib.mkDefault cfg.host;
+        PORT = lib.mkDefault cfg.port;
+        # Downloads are cached in the service's cache directory (EXPORT_CACHE).
+        EXPORT_CACHE_DIR = lib.mkDefault "/var/cache/openchronology";
+      };
+
+      users.users.openchronology = {
+        isSystemUser = true;
+        group = "openchronology";
+        home = state;
+        description = "OpenChronology server";
+      };
+      users.groups.openchronology = { };
+
+      environment.systemPackages = [ cfg.package ];
+
+      # Before the services: the encryption key, generated once, and pgmp in the database, which
+      # only a superuser may create. The server migrates the database each time it starts.
+      systemd.services.openchronology-setup = {
+        description = "OpenChronology setup: its key and pgmp";
+        after = [
+          "network.target"
+        ]
+        ++ lib.optionals cfg.database.createLocally [
+          "postgresql.service"
+          "postgresql-setup.service"
+        ];
+        requires = lib.optional cfg.database.createLocally "postgresql.service";
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          StateDirectory = "openchronology";
+          StateDirectoryMode = "0750";
+        };
+        path = [
+          pkgs.util-linux
+          pkgs.coreutils
+        ];
+        script = ''
+          set -eu
+          if [ ! -s ${state}/generated.env ]; then
+            umask 0077
+            echo "AUTH_ENCRYPTION_KEY=$(od -An -tx1 -N32 /dev/urandom | tr -d ' \n')" > ${state}/generated.env.new
+            mv ${state}/generated.env.new ${state}/generated.env
+          fi
+          chown root:openchronology ${state}/generated.env
+          chmod 0640 ${state}/generated.env
+          ${lib.optionalString cfg.database.createLocally ''
+            runuser -u postgres -- ${config.services.postgresql.package}/bin/psql -X -q \
+              -v ON_ERROR_STOP=1 -d openchronology -c 'CREATE EXTENSION IF NOT EXISTS pgmp'
+          ''}
+        '';
+      };
+
+      systemd.services.openchronology = service {
+        description = "OpenChronology platform";
+        command = "openchronology-server";
+        extra = {
+          # The database brought up to this version's schema first (openchronology-migrate).
+          ExecStartPre = "${cfg.package}/bin/openchronology-migrate";
+          # Open live views keep the server from exiting promptly; do not wait long for them.
+          TimeoutStopSec = 10;
+          CacheDirectory = "openchronology";
+        };
+      };
+    }
+
+    (mkIf cfg.database.createLocally {
+      services.postgresql = {
+        enable = true;
+        extensions = ps: [ ps.pgmp ];
+        ensureDatabases = [ "openchronology" ];
+        ensureUsers = [
+          {
+            name = "openchronology";
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+      services.openchronology.settings.DATABASE_URL = lib.mkDefault "postgresql:///openchronology?host=/run/postgresql";
+    })
+
+    (mkIf cfg.mail.enable {
+      systemd.services.openchronology-mail = service {
+        description = "OpenChronology account email delivery (Resend)";
+        command = "openchronology-mail";
+      };
+    })
+
+    (mkIf (cfg.syslog.enable || cfg.github.enable || cfg.journald.enable) {
+      # The log importers' own user.
+      users.users.openchronology-logs = {
+        isSystemUser = true;
+        group = "openchronology-logs";
+        description = "OpenChronology log receivers";
+      };
+      users.groups.openchronology-logs = { };
+    })
+
+    (mkIf cfg.syslog.enable {
+      warnings = lib.optional (cfg.syslog.environmentFile == null) ''
+        services.openchronology.syslog.environmentFile is not set: the syslog receiver does not
+        read services.openchronology.environmentFile, so give its OCH_API_KEY there.
+      '';
+      systemd.services.openchronology-syslog = logService {
+        description = "OpenChronology syslog receiver";
+        command = "openchronology-syslog";
+        inherit (cfg.syslog) settings environmentFile;
+      };
+    })
+
+    (mkIf cfg.github.enable {
+      warnings = lib.optional (cfg.github.environmentFile == null) ''
+        services.openchronology.github.environmentFile is not set: the GitHub receiver does not
+        read services.openchronology.environmentFile, so give its OCH_API_KEY and
+        GITHUB_WEBHOOK_SECRET there.
+      '';
+      systemd.services.openchronology-github = logService {
+        description = "OpenChronology GitHub receiver";
+        command = "openchronology-github";
+        settings = {
+          GITHUB_STATE = "/var/lib/openchronology-github/github-state.json";
+        }
+        // cfg.github.settings;
+        inherit (cfg.github) environmentFile;
+        extra = {
+          # Each item's board column, kept across restarts (GITHUB_STATE).
+          StateDirectory = "openchronology-github";
+        };
+      };
+    })
+
+    (mkIf cfg.journald.enable {
+      warnings = lib.optional (cfg.journald.environmentFile == null) ''
+        services.openchronology.journald.environmentFile is not set: the journald follower does
+        not read services.openchronology.environmentFile, so give its OCH_API_KEY there.
+      '';
+      systemd.services.openchronology-journald = logService {
+        description = "OpenChronology journald follower";
+        command = "openchronology-journald";
+        inherit (cfg.journald) settings environmentFile;
+        extra = {
+          # Reading the journal needs systemd-journal, which the syslog receiver (also
+          # openchronology-logs) does not have. As the main group, it also keeps the receiver
+          # from tracing this process or reading its memory (that needs the same groups).
+          Group = "systemd-journal";
+          SupplementaryGroups = [ "openchronology-logs" ];
+          # The cursor of the last entry sent (and, over SSH, the hosts seen).
+          StateDirectory = "openchronology-journald";
+        };
+      };
+    })
+
+    (mkIf cfg.nginx.enable {
+      # nginx replaces X-Forwarded-For with the client's address, so the server may trust it.
+      services.openchronology.settings.TRUST_PROXY = lib.mkDefault true;
+      services.nginx = {
+        enable = true;
+        # No nginx version in the Server header and error pages; NixOS's default too.
+        serverTokens = lib.mkDefault false;
+        virtualHosts.${cfg.nginx.hostName}.locations."/" = {
+          proxyPass = "http://${cfg.host}:${toString cfg.port}";
+          proxyWebsockets = true;
+          # Only this location's headers: services.nginx.recommendedProxySettings would add a
+          # second X-Forwarded-For (the client's list), and the server, which takes the header
+          # only as a single address, would then count every client as nginx itself.
+          recommendedProxySettings = false;
+          extraConfig = ''
+            proxy_set_header Host $host;
+            proxy_set_header X-Forwarded-For $remote_addr;
+            proxy_set_header X-Forwarded-Proto $scheme;
+            client_max_body_size 256m;
+            proxy_buffering off;
+            proxy_read_timeout 1h;
+          '';
+        };
+      };
+    })
+  ]);
+
+  meta.maintainers = with lib.maintainers; [ athanclark ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7c3d002fb579..564638282786 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1371,6 +1371,7 @@ in
   onlyoffice = runTest ./onlyoffice.nix;
   open-web-calendar = runTest ./web-apps/open-web-calendar.nix;
   open-webui = runTest ./open-webui.nix;
+  openchronology = runTest ./web-apps/openchronology;
   openafs = runTest ./openafs.nix;
   openarena = runTest ./openarena.nix;
   openbao = runTest ./openbao.nix;
diff --git a/nixos/tests/web-apps/openchronology/client.mjs b/nixos/tests/web-apps/openchronology/client.mjs
new file mode 100644
index 000000000000..b03a5b7841ab
--- /dev/null
+++ b/nixos/tests/web-apps/openchronology/client.mjs
@@ -0,0 +1,70 @@
+// The NixOS test's client: through the server at the origin given, signs in as the
+// administrator the module's configuration bootstraps, agrees to the terms, saves a timeline,
+// reads it back, finds its moment in the site-wide search, and downloads it as an .och file
+// (made by the packaged och-convert). Exits non-zero, saying why, on any failure.
+// Usage: node client.mjs <origin> <username> <password>
+import assert from 'node:assert/strict';
+
+const [origin, username, password] = process.argv.slice(2);
+const cookies = new Map();
+let csrf;
+/** A request to the API, keeping cookies and the CSRF token; its JSON, or its bytes. */
+async function call(path, data, { method = data ? 'POST' : 'GET', bytes = false } = {}) {
+  const res = await fetch(origin + path, {
+    method,
+    headers: {
+      Origin: origin,
+      ...(cookies.size ? { Cookie: [...cookies].map(([k, v]) => `${k}=${v}`).join('; ') } : {}),
+      ...(csrf ? { 'X-CSRF-Token': csrf } : {}),
+      ...(data ? { 'Content-Type': 'application/json' } : {}),
+    },
+    ...(data ? { body: JSON.stringify(data) } : {}),
+  });
+  for (const header of res.headers.getSetCookie()) {
+    const [key, value] = header.split(';')[0].split('=');
+    if (value) cookies.set(key, value);
+    else cookies.delete(key);
+  }
+  if (bytes) {
+    assert(res.ok, `${path}: ${res.status}`);
+    return Buffer.from(await res.arrayBuffer());
+  }
+  const value = await res.json();
+  assert(res.ok, `${path}: ${res.status} ${JSON.stringify(value)}`);
+  csrf = value.csrf ?? csrf;
+  return value;
+}
+
+await call('/api/session');
+await call('/api/auth/login', { username, password });
+const session = await call('/api/session');
+assert.equal(session.user?.username, username);
+assert(session.fileExchange, 'the server converts .och files');
+if (session.user.termsRequired) await call('/api/auth/terms', { acceptTerms: session.terms });
+
+const created = await call('/api/timelines', {
+  format: 'openchronology',
+  version: 1,
+  title: 'Lighthouses of NixOS',
+  description: 'Saved by the NixOS test.',
+  events: [{ id: 'beacon', time: '1/1', metadata: { title: 'First beacon lit' } }],
+});
+const read = await call(`/api/timelines/${created.id}`);
+assert.equal(read.title, 'Lighthouses of NixOS');
+// The search rows are written as the timeline is indexed: retried for a while.
+let found = [];
+for (let attempt = 0; attempt < 30 && !found.length; attempt++) {
+  found = (
+    await call('/api/timelines/entities/search', { search: 'beacon', scope: 'mine' })
+  ).entities;
+  if (!found.length) await new Promise((resolve) => setTimeout(resolve, 500));
+}
+assert.deepEqual(
+  found.map((e) => e.title),
+  ['First beacon lit'],
+);
+const file = await call(`/api/timelines/${created.id}/file`, undefined, {
+  bytes: true,
+});
+assert.equal(file.subarray(0, 16).toString('latin1'), 'SQLite format 3\0', 'an .och file');
+console.log(`PASS signed in, saved, read, searched and downloaded ${created.id} as .och`);
diff --git a/nixos/tests/web-apps/openchronology/default.nix b/nixos/tests/web-apps/openchronology/default.nix
new file mode 100644
index 000000000000..092e09377d3a
--- /dev/null
+++ b/nixos/tests/web-apps/openchronology/default.nix
@@ -0,0 +1,75 @@
+# services.openchronology with nginx in front: the server answers through nginx; PostgreSQL has
+# pgmp; a client signs in as the configured administrator, saves, searches and downloads a
+# timeline as .och; the generated key survives a restart; and the syslog receiver runs as its
+# own user, which cannot read the server's key or log in to its database.
+{ pkgs, lib, ... }:
+{
+  name = "openchronology";
+  meta.maintainers = with lib.maintainers; [ athanclark ];
+
+  nodes.machine = {
+    virtualisation.memorySize = 2048;
+    virtualisation.cores = 2;
+    # Without KVM the machine is emulated, many times slower: PostgreSQL's first initdb and
+    # the first migration then outlast systemd's usual 90 seconds.
+    systemd.services.postgresql.serviceConfig.TimeoutStartSec = "20min";
+    systemd.services.openchronology.serviceConfig.TimeoutStartSec = "20min";
+    # As many servers set it: the module's virtual host keeps its own proxy headers regardless.
+    services.nginx.recommendedProxySettings = true;
+    services.openchronology = {
+      enable = true;
+      origin = "http://localhost";
+      nginx.enable = true;
+      # A test's secrets may be in the store; a real server's belong outside it.
+      environmentFile = pkgs.writeText "openchronology-test.env" ''
+        ADMIN_USERNAME=nixadmin
+        ADMIN_INITIAL_PASSWORD=a long test password for nixos
+      '';
+      syslog = {
+        enable = true;
+        settings.SYSLOG_ROUTES_JSON = ''{"default":"00000000-0000-0000-0000-000000000000"}'';
+        environmentFile = pkgs.writeText "openchronology-syslog-test.env" ''
+          OCH_API_KEY=och_key_00000000000000000000000000000000_0000000000000000000000000000000000000000000000000000000000000000
+        '';
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("openchronology.service")
+    machine.wait_until_succeeds("curl -fs http://127.0.0.1:5173/healthz", timeout=1800)
+    machine.wait_for_unit("nginx.service")
+    machine.succeed("curl -fs http://localhost/healthz | grep -q '\"status\":\"ok\"'")
+    machine.succeed("curl -fs http://localhost/ | grep -q 'Explore timelines'")
+    # nginx names itself without its version.
+    machine.succeed(
+        r"curl -fs -o /dev/null -D - http://localhost/healthz | tr -d '\r' | grep -qix 'server: nginx'"
+    )
+    machine.succeed(
+        "runuser -u postgres -- psql -d openchronology -tAc "
+        "\"SELECT extname FROM pg_extension WHERE extname='pgmp'\" | grep -qx pgmp"
+    )
+    key = machine.succeed("cat /var/lib/openchronology/generated.env")
+    machine.succeed(
+        "${pkgs.nodejs_24}/bin/node ${./client.mjs} http://localhost nixadmin "
+        "'a long test password for nixos' >&2"
+    )
+    # Restarted (the setup and its migration again), the server keeps its key.
+    machine.systemctl("restart openchronology-setup.service openchronology.service")
+    machine.wait_until_succeeds("curl -fs http://127.0.0.1:5173/healthz", timeout=1800)
+    assert key == machine.succeed("cat /var/lib/openchronology/generated.env"), "the key changed"
+    # The syslog receiver, as openchronology-logs: listening, without the server's key or database.
+    machine.wait_until_succeeds(
+        "journalctl -u openchronology-syslog.service | grep -q 'syslog: listening'", timeout=600
+    )
+    machine.succeed(
+        "test \"$(stat -c %U /proc/$(systemctl show -P MainPID openchronology-syslog.service))\" "
+        "= openchronology-logs"
+    )
+    machine.fail("runuser -u openchronology-logs -- cat /var/lib/openchronology/generated.env")
+    machine.fail(
+        "runuser -u openchronology-logs -- ${pkgs.postgresql}/bin/psql -h /run/postgresql "
+        "-d openchronology -Atc 'SELECT 1'"
+    )
+  '';
+}
