From: "Alberto Barradas" <abcsds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kanbn: init
Date: Mon, 20 Jul 2026 13:24:04 +0000
Message-ID: <543850.patch.aae6dcb63e45@nixpkgs.nixlore.dev>
In-Reply-To: <543850@nixpkgs.nixlore.dev>
References: <543850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543850/commits/aae6dcb63e450b3fb82c85aaca1bc04fa12da163
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module for kanbn under services.kanbn with a matching VM
test in nixos/tests/web-apps/kanbn.nix.

The module provisions a system user, optionally sets up a local
PostgreSQL database, runs drizzle migrations as a oneshot before the web
service, and launches `kanbn-migrate` and `kanbn` as separate systemd
units. Secrets such as `BETTER_AUTH_SECRET` and `POSTGRES_URL` are meant
to be supplied via an `environmentFile` so they stay out of the Nix
store. An assertion fails evaluation early when no database URL can be
resolved from any configured source.

The VM test boots the stack behind nginx, signs up a user through the
better-auth API to confirm the Next.js server, migrations and database
are all wired together correctly, and pins the public-origin redirect
behaviour of the landing page.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/web-apps/kanbn.nix | 230 ++++++++++++++++++++++
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/web-apps/kanbn.nix            | 109 ++++++++++
 4 files changed, 341 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/kanbn.nix
 create mode 100644 nixos/tests/web-apps/kanbn.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index de6172266d5e..234393bb2973 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1712,6 +1712,7 @@
   ./services/web-apps/isso.nix
   ./services/web-apps/jirafeau.nix
   ./services/web-apps/jitsi-meet.nix
+  ./services/web-apps/kanbn.nix
   ./services/web-apps/kanboard.nix
   ./services/web-apps/karakeep.nix
   ./services/web-apps/kasmweb/default.nix
diff --git a/nixos/modules/services/web-apps/kanbn.nix b/nixos/modules/services/web-apps/kanbn.nix
new file mode 100644
index 000000000000..ce49575604dd
--- /dev/null
+++ b/nixos/modules/services/web-apps/kanbn.nix
@@ -0,0 +1,230 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.kanbn;
+
+  # Build the environment passed to both the migrate and web units. Only
+  # variables that are non-null are forwarded; everything else is left to
+  # the (optional) environmentFile so secrets can be kept out of the store.
+  baseEnv = {
+    PORT = toString cfg.port;
+    HOSTNAME = cfg.host;
+    NODE_ENV = "production";
+    NEXT_PUBLIC_BASE_URL = cfg.baseUrl;
+  }
+  // lib.optionalAttrs (cfg.database.url != null) {
+    POSTGRES_URL = cfg.database.url;
+  }
+  // cfg.extraEnvironment;
+
+  environmentFiles = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+in
+{
+  options.services.kanbn = {
+    enable = lib.mkEnableOption "kanbn, an open source Trello/Jira alternative";
+
+    package = lib.mkPackageOption pkgs "kanbn" { };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "Address the kanbn web server should bind to.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "TCP port the kanbn web server should listen on.";
+    };
+
+    baseUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "https://kanbn.example.com";
+      description = ''
+        Public base URL kanbn is reachable at. Forwarded as
+        `NEXT_PUBLIC_BASE_URL`.
+      '';
+    };
+
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to provision a local PostgreSQL database and user for
+          kanbn. When enabled, {option}`services.kanbn.database.url` is
+          set automatically to a unix-socket connection string.
+        '';
+      };
+
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "postgres://kanbn@localhost/kanbn";
+        description = ''
+          PostgreSQL connection URL passed as `POSTGRES_URL`. If null and
+          {option}`createLocally` is true, a unix-socket URL is generated
+          automatically. For secret credentials prefer
+          {option}`environmentFile`.
+        '';
+      };
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/kanbn.env";
+      description = ''
+        Path to an EnvironmentFile read by both kanbn services. Use this
+        to provide secrets such as `BETTER_AUTH_SECRET`, OAuth client
+        credentials or `POSTGRES_URL` without putting them into the
+        Nix store.
+      '';
+    };
+
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          NEXT_PUBLIC_DISABLE_SIGN_UP = "true";
+          LOG_LEVEL = "info";
+        }
+      '';
+      description = ''
+        Extra environment variables passed to the kanbn services. See the
+        upstream documentation and `docker-compose.yml` for the full list
+        of supported variables.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "kanbn";
+      description = "User the kanbn services run as.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "kanbn";
+      description = "Group the kanbn services run as.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        # kanbn cannot start without a database. POSTGRES_URL may also arrive
+        # through environmentFile (whose contents we cannot inspect), so only
+        # assert when no possible source is configured.
+        assertion =
+          cfg.database.createLocally
+          || cfg.database.url != null
+          || cfg.environmentFile != null
+          || cfg.extraEnvironment ? POSTGRES_URL;
+        message = ''
+          services.kanbn needs a PostgreSQL connection. Enable
+          services.kanbn.database.createLocally, set
+          services.kanbn.database.url, or provide POSTGRES_URL through
+          services.kanbn.environmentFile or services.kanbn.extraEnvironment.
+        '';
+      }
+    ];
+
+    # When createLocally is on, default POSTGRES_URL to a peer-auth socket
+    # connection (only if the user did not set one explicitly).
+    services.kanbn.database.url = lib.mkIf cfg.database.createLocally (
+      lib.mkDefault "postgres://${cfg.user}@localhost/kanbn?host=/run/postgresql"
+    );
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ "kanbn" ];
+      ensureUsers = [
+        {
+          name = cfg.user;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    users.users.${cfg.user} = lib.mkIf (cfg.user == "kanbn") {
+      isSystemUser = true;
+      group = cfg.group;
+      description = "kanbn service user";
+    };
+    users.groups.${cfg.group} = lib.mkIf (cfg.group == "kanbn") { };
+
+    systemd.services.kanbn-migrate = {
+      description = "kanbn database migrations";
+      wantedBy = [ "multi-user.target" ];
+      before = [ "kanbn.service" ];
+      after = lib.optional cfg.database.createLocally "postgresql.target";
+      requires = lib.optional cfg.database.createLocally "postgresql.target";
+      environment = baseEnv // {
+        # drizzle-kit tries to create ~/.local/share/drizzle-studio.
+        HOME = "/tmp";
+      };
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = environmentFiles;
+        ExecStart = "${cfg.package}/bin/kanbn-migrate";
+        PrivateTmp = true;
+      };
+    };
+
+    systemd.services.kanbn = {
+      description = "kanbn web server";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+        "kanbn-migrate.service"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.target";
+      requires = [ "kanbn-migrate.service" ];
+      environment = baseEnv;
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = environmentFiles;
+        # bootstrap.cjs writes apps/web/public/__ENV.js at startup with the
+        # current NEXT_PUBLIC_* values, so the web tree must be writable.
+        # Copy the read-only store tree into RuntimeDirectory before starting.
+        ExecStartPre = "${pkgs.coreutils}/bin/cp -a --no-preserve=mode,ownership ${cfg.package}/lib/kanbn/web/. /run/kanbn/";
+        ExecStart = "${lib.getExe pkgs.nodejs_24} /run/kanbn/bootstrap.cjs";
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        RuntimeDirectory = "kanbn";
+        RuntimeDirectoryMode = "0750";
+        StateDirectory = "kanbn";
+        WorkingDirectory = "/run/kanbn";
+
+        # Hardening
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    abcsds
+    mkg20001
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3dc717dbd2d2..4b8cba0c0ac2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -868,6 +868,7 @@ in
   };
   kafka = handleTest ./kafka { };
   kaidan = runTest ./kaidan;
+  kanbn = runTest ./web-apps/kanbn.nix;
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = runTest ./kanidm.nix;
   kanidm-provisioning = runTest ./kanidm-provisioning.nix;
diff --git a/nixos/tests/web-apps/kanbn.nix b/nixos/tests/web-apps/kanbn.nix
new file mode 100644
index 000000000000..c774bd72c762
--- /dev/null
+++ b/nixos/tests/web-apps/kanbn.nix
@@ -0,0 +1,109 @@
+{ lib, ... }:
+let
+  port = 3000;
+  domain = "kanban.localhost";
+in
+{
+  name = "kanbn";
+  meta.maintainers = with lib.maintainers; [
+    abcsds
+    mkg20001
+  ];
+
+  nodes.kanbn =
+    { pkgs, ... }:
+    {
+      networking.firewall.allowedTCPPorts = [
+        80
+        port
+      ];
+      # Make `kanban.localhost` resolve on the VM itself so curl can hit
+      # nginx by name (matches what an end user does in a browser).
+      networking.hosts."127.0.0.1" = [ domain ];
+
+      services.kanbn = {
+        enable = true;
+        host = "127.0.0.1";
+        inherit port;
+        baseUrl = "http://${domain}";
+        extraEnvironment = {
+          # Required by better-auth; the test does not depend on the value.
+          BETTER_AUTH_SECRET = "test-secret-test-secret-test-secret-32b";
+          # Allow email/password sign-up so the test can create a user.
+          NEXT_PUBLIC_ALLOW_CREDENTIALS = "true";
+          NEXT_PUBLIC_DISABLE_EMAIL = "true";
+          LOG_LEVEL = "info";
+        };
+      };
+
+      services.nginx = {
+        enable = true;
+        recommendedProxySettings = true;
+        virtualHosts.${domain} = {
+          locations."/" = {
+            proxyPass = "http://127.0.0.1:${toString port}";
+            proxyWebsockets = true;
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    import json
+
+    kanbn.wait_for_unit("postgresql.target")
+    kanbn.wait_for_unit("kanbn-migrate.service")
+    kanbn.wait_for_unit("kanbn.service")
+    kanbn.wait_for_unit("nginx.service")
+    kanbn.wait_for_open_port(${toString port})
+    kanbn.wait_for_open_port(80)
+
+    # The landing page should render via nginx.
+    kanbn.wait_until_succeeds(
+        "curl -sSf -o /dev/null http://${domain}/",
+        timeout=120,
+    )
+
+    # Regression: kanbn's middleware redirects "/" to "/login" for self-hosted
+    # installs. The redirect must respect NEXT_PUBLIC_BASE_URL and NOT leak the
+    # internal listen address (127.0.0.1:${toString port}) back to the client,
+    # i.e. the Location header must be an absolute URL anchored at the public
+    # base URL (http://${domain}/login), regardless of which Host header the
+    # client used.
+    def location_for(url):
+        headers = kanbn.succeed(f"curl -sSI {url}")
+        for line in headers.splitlines():
+            if line.lower().startswith("location:"):
+                return line.split(":", 1)[1].strip()
+        raise AssertionError(f"no Location header for {url}: {headers}")
+
+    for url in [
+        "http://${domain}/",
+        # Bypass nginx and hit the upstream directly via Host header to make
+        # sure the redirect still points at the public origin even if the
+        # client connected to the internal listener.
+        "-H 'Host: ${domain}' http://127.0.0.1:${toString port}/",
+        "http://127.0.0.1:${toString port}/",
+    ]:
+        loc = location_for(url)
+        assert loc == "http://${domain}/login", (
+            f"redirect for {url!r} does not honor NEXT_PUBLIC_BASE_URL: {loc}"
+        )
+
+    # Sign up a user via better-auth and confirm we get back a session.
+    payload = json.dumps({
+        "email": "test@example.com",
+        "password": "hunter22hunter22",
+        "name": "Test User",
+    })
+    resp = kanbn.succeed(
+        "curl -sSf -X POST "
+        "-H 'Content-Type: application/json' "
+        f"-d {json.dumps(payload)} "
+        "http://${domain}/api/auth/sign-up/email"
+    )
+    data = json.loads(resp)
+    assert "user" in data, f"sign-up did not return a user: {data}"
+    assert data["user"]["email"] == "test@example.com", data
+  '';
+}
