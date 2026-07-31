From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/romm: init
Date: Fri, 31 Jul 2026 01:10:33 +0000
Message-ID: <547607.patch.630853792e56@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607/commits/630853792e56319635bece296cf8abb86e03729e
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
Co-authored-by: Gaël James <gaeljames@gmail.com>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/romm.nix      | 480 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/romm.nix                          |  77 +++
 pkgs/by-name/ro/romm/package.nix              |   5 +
 6 files changed, 566 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/romm.nix
 create mode 100644 nixos/tests/romm.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0fe2a5b7287d..138eeeb76cc4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -28,6 +28,8 @@
 
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
 
+- [RomM](https://romm.app/), a self-hosted ROM manager and player. Available as [services.romm](#opt-services.romm.enable).
+
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
 
 - [tap](https://github.com/bluesky-social/indigo/tree/main/cmd/tap), an ATProtocol firehose synchronisation utility. Available as [services.tap](#opt-services.tap.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c33d7a1cbbb1..7cb990ced6bc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1800,6 +1800,7 @@
   ./services/web-apps/remark42.nix
   ./services/web-apps/reposilite.nix
   ./services/web-apps/rimgo.nix
+  ./services/web-apps/romm.nix
   ./services/web-apps/rss-bridge.nix
   ./services/web-apps/rsshub.nix
   ./services/web-apps/rustical.nix
diff --git a/nixos/modules/services/web-apps/romm.nix b/nixos/modules/services/web-apps/romm.nix
new file mode 100644
index 000000000000..bdb7bee8cad5
--- /dev/null
+++ b/nixos/modules/services/web-apps/romm.nix
@@ -0,0 +1,480 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.romm;
+
+  authSecretFile = "${cfg.dataDir}/.auth-secret.env";
+
+  isIPv6 = addr: lib.hasInfix ":" addr;
+  bracketed = addr: if isIPv6 addr then "[${addr}]" else addr;
+
+  # Wildcard binds are proxied via loopback; specific addresses as-is.
+  proxyHost =
+    if
+      lib.elem cfg.listenAddress [
+        "0.0.0.0"
+        "::"
+      ]
+    then
+      "127.0.0.1"
+    else
+      cfg.listenAddress;
+  proxyTarget = "http://${bracketed proxyHost}:${toString cfg.port}";
+
+  redisHost = if cfg.redis.createLocally then "127.0.0.1" else cfg.redis.host;
+
+  commonEnv = {
+    ROMM_BASE_PATH = cfg.dataDir;
+    ROMM_HOST = bracketed cfg.listenAddress;
+    ROMM_PORT = toString cfg.port;
+    # gunicorn trusts X-Forwarded-* only from nginx's side of the socket.
+    FORWARDED_ALLOW_IPS = proxyHost;
+    ROMM_DB_DRIVER = "postgresql";
+    DB_NAME = cfg.database.name;
+    DB_USER = cfg.database.user;
+    DB_PORT = toString cfg.database.port;
+    REDIS_HOST = redisHost;
+    REDIS_PORT = toString cfg.redis.port;
+    # The rq and rqscheduler CLIs do not read RomM's REDIS_* variables.
+    RQ_REDIS_HOST = redisHost;
+    RQ_REDIS_PORT = toString cfg.redis.port;
+    RQ_REDIS_URL = "redis://${redisHost}:${toString cfg.redis.port}/0";
+  }
+  // lib.optionalAttrs cfg.watcher.enable {
+    # Upstream defaults this to false, which turns the watcher into a no-op.
+    ENABLE_RESCAN_ON_FILESYSTEM_CHANGE = "true";
+  }
+  // lib.optionalAttrs cfg.database.createLocally {
+    # RomM refuses to start without a database password, but with peer
+    # authentication over the unix socket it is never actually used.
+    DB_PASSWD = "peer-auth-unused";
+    DB_QUERY_JSON = builtins.toJSON { host = "/run/postgresql"; };
+  }
+  // lib.optionalAttrs (!cfg.database.createLocally) {
+    DB_HOST = cfg.database.host;
+  }
+  // lib.optionalAttrs cfg.nginx.enable (
+    let
+      vhost = config.services.nginx.virtualHosts.${cfg.nginx.virtualHost};
+      ssl = vhost.forceSSL || vhost.onlySSL;
+    in
+    {
+      # Used to build user-facing absolute URLs (invite and password reset
+      # links); upstream's default is a broken http://0.0.0.0.
+      ROMM_BASE_URL = "http${lib.optionalString ssl "s"}://${cfg.nginx.virtualHost}";
+    }
+    // lib.optionalAttrs ssl {
+      # Upstream leaves this off because the container cannot know how it is
+      # served; here the virtual host tells us TLS is terminated in front.
+      ROMM_SESSION_SECURE_COOKIE = "true";
+    }
+  )
+  // cfg.extraEnvironment;
+
+  environmentFiles = [
+    "-${authSecretFile}"
+  ]
+  ++ lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+
+  commonServiceConfig = {
+    User = cfg.user;
+    Group = cfg.group;
+    WorkingDirectory = cfg.dataDir;
+    EnvironmentFile = environmentFiles;
+    Restart = "on-failure";
+    # Hardening
+    NoNewPrivileges = true;
+    PrivateTmp = true;
+    ProtectHome = true;
+    ProtectSystem = "strict";
+    ReadWritePaths = [ cfg.dataDir ];
+    Environment = [
+      "PATH=${lib.makeBinPath [ pkgs.rahasher ]}:/run/current-system/sw/bin"
+    ];
+  };
+in
+{
+  options.services.romm = {
+    enable = lib.mkEnableOption "RomM, a self-hosted ROM manager";
+
+    package = lib.mkPackageOption pkgs "romm" { };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        Address the RomM API binds to. The frontend and downloads are served
+        by the nginx virtual host, not by the API directly.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8080;
+      description = "Port the RomM API listens on.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "romm";
+      description = "User account under which RomM runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "romm";
+      description = "Group under which RomM runs.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/romm";
+      description = ''
+        Base path for the ROM library and runtime data
+        (`''${dataDir}/{library,resources,assets,config,cache}`).
+
+        The ROM library location is fixed to `''${dataDir}/library` by
+        upstream. To use an existing ROM collection stored elsewhere,
+        bind-mount it there and make sure it is readable and writable by
+        {option}`services.romm.user`.
+      '';
+    };
+
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to create the PostgreSQL database and user locally (peer
+          authentication over the unix socket).
+        '';
+      };
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "romm";
+        description = "Database name.";
+      };
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "romm";
+        description = ''
+          Database user. With {option}`services.romm.database.createLocally`
+          this must equal {option}`services.romm.user`.
+        '';
+      };
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = ''
+          PostgreSQL host. Ignored when
+          {option}`services.romm.database.createLocally` is set; the password
+          for a remote database is passed as `DB_PASSWD` via
+          {option}`services.romm.environmentFile`.
+        '';
+      };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 5432;
+        description = "PostgreSQL port.";
+      };
+    };
+
+    redis = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to create a dedicated local Redis instance
+          (`services.redis.servers.romm`).
+        '';
+      };
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = ''
+          Redis host. Ignored when
+          {option}`services.romm.redis.createLocally` is set; credentials for
+          a remote Redis are passed via
+          {option}`services.romm.environmentFile` (`REDIS_PASSWORD`, and
+          `RQ_REDIS_URL` for the job queue).
+        '';
+      };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 6379;
+        description = ''
+          Redis port. RomM does not support unix sockets for Redis.
+        '';
+      };
+    };
+
+    watcher.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether to run the filesystem watcher that rescans the library on changes.";
+    };
+
+    nginx = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to serve RomM through a local nginx virtual host, as
+          upstream's container image does. The backend only exposes the API;
+          nginx serves the frontend, ROM downloads (`X-Accel-Redirect`,
+          `mod_zip`) and the cross-origin isolation headers for the emulator.
+          Point external reverse proxies at this virtual host.
+        '';
+      };
+      virtualHost = lib.mkOption {
+        type = lib.types.str;
+        example = "romm.example.org";
+        description = "Server name of the RomM virtual host.";
+      };
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Environment file with secrets such as metadata provider credentials
+        (`IGDB_CLIENT_ID`, `IGDB_CLIENT_SECRET`, `SCREENSCRAPER_USER`, ...).
+        `ROMM_AUTH_SECRET_KEY` may also be set here; when absent, one is
+        generated and persisted under {option}`services.romm.dataDir`.
+      '';
+    };
+
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        WEB_CONCURRENCY = "4";
+      };
+      description = ''
+        Extra environment variables passed to all RomM services. See
+        <https://docs.romm.app/latest/Getting-Started/Environment-Variables/>.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.database.createLocally -> cfg.database.user == cfg.user;
+        message = "services.romm.database.user must equal services.romm.user when database.createLocally is enabled.";
+      }
+      {
+        assertion = cfg.database.createLocally -> cfg.database.name == cfg.database.user;
+        message = "services.romm.database.name must equal services.romm.database.user when database.createLocally is enabled.";
+      }
+    ];
+
+    users.users.${cfg.user} = lib.mkIf (cfg.user == "romm") {
+      isSystemUser = true;
+      group = cfg.group;
+      home = cfg.dataDir;
+    };
+    users.groups.${cfg.group} = lib.mkIf (cfg.group == "romm") { };
+
+    systemd.tmpfiles.settings."10-romm" =
+      lib.genAttrs
+        (
+          [ cfg.dataDir ]
+          ++ map (dir: "${cfg.dataDir}/${dir}") [
+            "assets"
+            "cache"
+            "config"
+            "library"
+            "resources"
+          ]
+        )
+        (_: {
+          d = {
+            mode = "0750";
+            user = cfg.user;
+            group = cfg.group;
+          };
+        });
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    services.redis.servers.romm = lib.mkIf cfg.redis.createLocally {
+      enable = true;
+      port = cfg.redis.port;
+      bind = "127.0.0.1";
+    };
+
+    systemd.services.romm = {
+      description = "RomM ROM manager";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+      ]
+      ++ lib.optional cfg.redis.createLocally "redis-romm.service"
+      ++ lib.optional cfg.database.createLocally "postgresql.target";
+      requires =
+        lib.optional cfg.redis.createLocally "redis-romm.service"
+        ++ lib.optional cfg.database.createLocally "postgresql.target";
+      environment = commonEnv;
+
+      # EnvironmentFile is already in effect during preStart, so this only
+      # generates a secret when none was configured.
+      preStart = ''
+        if [ -z "''${ROMM_AUTH_SECRET_KEY:-}" ]; then
+          umask 0077
+          echo "ROMM_AUTH_SECRET_KEY=$(${lib.getExe pkgs.openssl} rand -hex 32)" > ${lib.escapeShellArg authSecretFile}
+        fi
+      '';
+
+      serviceConfig = commonServiceConfig // {
+        ExecStartPre = [
+          "${cfg.package}/bin/romm-migrate"
+          "${cfg.package}/bin/romm-startup"
+        ];
+        ExecStart = "${cfg.package}/bin/romm";
+      };
+    };
+
+    systemd.services.romm-worker = {
+      description = "RomM RQ worker";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "romm.service" ];
+      requires = [ "romm.service" ];
+      environment = commonEnv;
+      serviceConfig = commonServiceConfig // {
+        ExecStart = "${cfg.package}/bin/romm-worker";
+      };
+    };
+
+    systemd.services.romm-scheduler = {
+      description = "RomM RQ scheduler";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "romm.service" ];
+      requires = [ "romm.service" ];
+      environment = commonEnv;
+      serviceConfig = commonServiceConfig // {
+        ExecStart = "${cfg.package}/bin/romm-scheduler";
+      };
+    };
+
+    systemd.services.romm-watcher = lib.mkIf cfg.watcher.enable {
+      description = "RomM library watcher";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "romm.service" ];
+      requires = [ "romm.service" ];
+      environment = commonEnv;
+      serviceConfig = commonServiceConfig // {
+        ExecStart = "${cfg.package}/bin/romm-watcher ${cfg.dataDir}/library";
+      };
+    };
+
+    services.nginx = lib.mkIf cfg.nginx.enable {
+      enable = true;
+      # mod_zip assembles the streamed multi-file ZIP downloads; njs provides
+      # the internal base64 /decode endpoint used in mod_zip manifests.
+      additionalModules = with pkgs.nginxModules; [
+        njs
+        zip
+      ];
+      appendHttpConfig = ''
+        js_import romm_decode from ${cfg.package}/share/romm/decode.js;
+
+        # Cross-origin isolation is required on the emulator player paths for
+        # SharedArrayBuffer, which multi-threaded EmulatorJS cores rely on.
+        map $request_uri $romm_coep_header {
+          default "";
+          "~^/rom/.*/ejs$" "require-corp";
+          "~^/console/rom/[0-9]+/play" "require-corp";
+        }
+        map $request_uri $romm_coop_header {
+          default "";
+          "~^/rom/.*/ejs$" "same-origin";
+          "~^/console/rom/[0-9]+/play" "same-origin";
+        }
+      '';
+      virtualHosts.${cfg.nginx.virtualHost} = {
+        root = "${cfg.package.frontend}";
+        extraConfig = ''
+          client_max_body_size 0;
+        '';
+        locations = {
+          "/" = {
+            tryFiles = "$uri $uri/ /index.html";
+            extraConfig = ''
+              # never cache index.html: store paths have epoch mtimes, and
+              # heuristic caching would keep serving it across upgrades
+              add_header Cache-Control "no-cache";
+              add_header Cross-Origin-Embedder-Policy $romm_coep_header;
+              add_header Cross-Origin-Opener-Policy $romm_coop_header;
+            '';
+          };
+          "/assets/romm/resources/" = {
+            alias = "${cfg.dataDir}/resources/";
+          };
+          "/openapi.json" = {
+            proxyPass = proxyTarget;
+            # Per-location instead of the global recommendedProxySettings so
+            # other virtual hosts on the same machine are left untouched.
+            recommendedProxySettings = true;
+          };
+          "/api" = {
+            proxyPass = proxyTarget;
+            recommendedProxySettings = true;
+            extraConfig = ''
+              # Chunked request bodies can only be relayed unbuffered over
+              # HTTP/1.1 (the global recommendedProxySettings used to set this).
+              proxy_http_version 1.1;
+              proxy_request_buffering off;
+              proxy_buffering off;
+              proxy_read_timeout 300s;
+            '';
+          };
+          "~ ^/(ws|netplay)" = {
+            proxyPass = proxyTarget;
+            proxyWebsockets = true;
+            recommendedProxySettings = true;
+          };
+          # X-Accel-Redirect targets used by the backend for ROM downloads.
+          "/library/" = {
+            alias = "${cfg.dataDir}/library/";
+            extraConfig = "internal;";
+          };
+          "/cache/" = {
+            alias = "${cfg.dataDir}/cache/";
+            extraConfig = "internal;";
+          };
+          "/decode" = {
+            extraConfig = ''
+              internal;
+              js_content romm_decode.decodeBase64;
+            '';
+          };
+        };
+      };
+    };
+
+    users.users.${config.services.nginx.user} = lib.mkIf cfg.nginx.enable {
+      extraGroups = [ cfg.group ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    denzonl
+    jk
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 44add4090727..73c5d3d2e427 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1509,6 +1509,7 @@ in
   rmfakecloud = runTest ./rmfakecloud.nix;
   rnsd = runTest ./networking/rnsd.nix;
   robustirc-bridge = runTest ./robustirc-bridge.nix;
+  romm = runTest ./romm.nix;
   rosenpass = runTest ./rosenpass.nix;
   roundcube = runTest ./roundcube.nix;
   routinator = handleTest ./routinator.nix { };
diff --git a/nixos/tests/romm.nix b/nixos/tests/romm.nix
new file mode 100644
index 000000000000..175fa6bf0b53
--- /dev/null
+++ b/nixos/tests/romm.nix
@@ -0,0 +1,77 @@
+{ lib, ... }:
+
+{
+  name = "romm";
+  meta.maintainers = with lib.maintainers; [ denzonl ];
+
+  nodes.machine = {
+    services.romm = {
+      enable = true;
+      nginx.virtualHost = "localhost";
+    };
+
+    virtualisation.memorySize = 2048;
+    virtualisation.cores = 2;
+  };
+
+  interactive.nodes.machine = {
+    virtualisation.forwardPorts = [
+      {
+        from = "host";
+        host.port = 8080;
+        guest.port = 80;
+      }
+    ];
+    networking.firewall.allowedTCPPorts = [ 80 ];
+  };
+
+  testScript = ''
+    machine.start()
+
+    with subtest("services come up"):
+        machine.wait_for_unit("postgresql.target")
+        machine.wait_for_unit("redis-romm.service")
+        machine.wait_for_unit("romm.service")
+        machine.wait_for_open_port(8080)
+        machine.wait_for_unit("romm-worker.service")
+        machine.wait_for_unit("romm-scheduler.service")
+        machine.wait_for_unit("romm-watcher.service")
+        machine.wait_for_unit("nginx.service")
+
+    with subtest("backend API answers"):
+        machine.succeed("curl -sf http://127.0.0.1:8080/api/heartbeat")
+
+    with subtest("nginx serves the frontend and proxies the API"):
+        machine.succeed("curl -sf http://localhost/ | grep -iq romm")
+        machine.succeed("curl -sf http://localhost/api/heartbeat")
+
+    with subtest("platform icons are served"):
+        machine.succeed(
+            "curl -sf -o /dev/null -w '%{content_type}' http://localhost/assets/platforms/default.ico | grep -qv text/html"
+        )
+
+    with subtest("uploads larger than nginx's 10M default are not rejected"):
+        machine.succeed("dd if=/dev/zero of=/tmp/upload bs=1M count=15")
+        code = machine.succeed(
+            "curl -s -o /dev/null -w '%{http_code}' -X POST --data-binary @/tmp/upload http://localhost/api/roms"
+        ).strip()
+        assert code != "413", code
+
+    with subtest("the internal /decode endpoint exists"):
+        # internal: 404 externally; the SPA fallback would give 200
+        code = machine.succeed(
+            "curl -s -o /dev/null -w '%{http_code}' 'http://localhost/decode?value=aGk='"
+        ).strip()
+        assert code == "404", code
+
+    with subtest("the watcher reacts to library changes"):
+        machine.succeed("install -d -o romm -g romm /var/lib/romm/library/roms/gba")
+        machine.succeed("touch '/var/lib/romm/library/roms/gba/test.gba'")
+        machine.wait_until_succeeds(
+            "journalctl -u romm-watcher | grep -iq rescan", timeout=60
+        )
+
+    with subtest("auth secret is generated and persisted"):
+        machine.succeed("test -s /var/lib/romm/.auth-secret.env")
+  '';
+}
diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
index a280d7d4cf33..9ab29fd80485 100644
--- a/pkgs/by-name/ro/romm/package.nix
+++ b/pkgs/by-name/ro/romm/package.nix
@@ -5,6 +5,7 @@
   buildNpmPackage,
   makeWrapper,
   nix-update-script,
+  nixosTests,
   p7zip,
   python3,
   runtimeShell,
@@ -162,6 +163,10 @@ stdenvNoCC.mkDerivation (
         '';
       };
 
+      tests = {
+        inherit (nixosTests) romm;
+      };
+
       updateScript = nix-update-script {
         extraArgs = [
           "--subpackage"
