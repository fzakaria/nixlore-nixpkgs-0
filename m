From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] nixos/funkwhale: init module
Date: Tue, 21 Apr 2026 10:18:00 +0000
Message-ID: <512046.patch.1b05e960a89e@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/1b05e960a89e0f83791908b991870f25abfcaa17
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: phanirithvij <phanirithvij2000@gmail.com>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/funkwhale.nix | 553 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/funkwhale/default.nix    |  79 +++
 pkgs/by-name/fu/funkwhale/package.nix         |   2 +
 6 files changed, 638 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/funkwhale.nix
 create mode 100644 nixos/tests/web-apps/funkwhale/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index f9ccb60143ba..f5c4a89aadb4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -155,6 +155,8 @@
 
 - [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
 
+- [Funkwhale](https://funkwhale.audio), a federated platform for all your audio, streaming, exploration, and publishing. Available as [services.funkwhale](#opt-services.funkwhale.enable).
+
 - [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
 
 - [Intel Low Power Mode Daemon](https://github.com/intel/intel-lpmd), a daemon that optimizes active idle power on supported Intel CPUs. Available as [services.intel-lpmd](#opt-services.intel-lpmd.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59dd740dd54c..bc62c59ea707 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1746,6 +1746,7 @@
   ./services/web-apps/freescout.nix
   ./services/web-apps/freshrss.nix
   ./services/web-apps/froide-govplan.nix
+  ./services/web-apps/funkwhale.nix
   ./services/web-apps/galene-stt.nix
   ./services/web-apps/galene.nix
   ./services/web-apps/gancio.nix
diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
new file mode 100644
index 000000000000..0975f0a395c9
--- /dev/null
+++ b/nixos/modules/services/web-apps/funkwhale.nix
@@ -0,0 +1,553 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.funkwhale;
+  user = "funkwhale";
+  group = "funkwhale";
+
+  pythonEnv = cfg.package.python.withPackages (
+    pyPkgs:
+    cfg.package.dependencies
+    ++ [
+      (pyPkgs.toPythonModule cfg.package)
+      pyPkgs.gunicorn
+    ]
+  );
+in
+{
+  options.services.funkwhale = {
+    enable = lib.mkEnableOption "Funkwhale, a federated audio platform";
+    package = lib.mkPackageOption pkgs "funkwhale" { };
+
+    createDatabaseLocally = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      example = false;
+      description = "Create a local PostgreSQL database for Funkwhale.";
+    };
+
+    createRedisLocally = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      example = false;
+      description = "Create a local Redis server for Funkwhale.";
+    };
+
+    configureNginx = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Configure nginx as a reverse proxy for Funkwhale.
+
+        You will still need to configure SSL/HTTPS.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (oneOf [
+            int
+            str
+            bool
+            path
+            (listOf (oneOf [
+              int
+              str
+              bool
+              path
+            ]))
+          ]);
+
+        options = {
+          FUNKWHALE_API_IP = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1";
+            example = "0.0.0.0";
+            description = "Host or address to bind the API socket to.";
+          };
+          FUNKWHALE_API_PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 5000;
+            example = 5678;
+            description = "Port to bind the API socket to.";
+          };
+
+          DATABASE_NAME = lib.mkOption {
+            type = lib.types.str;
+            default = "funkwhale";
+            example = "funkiestwhale";
+            description = "Name of the PostgreSQL database.";
+          };
+
+          FUNKWHALE_HOSTNAME = lib.mkOption {
+            type = lib.types.str;
+            example = "mypod.audio";
+            description = "Hostname of your Funkwhale pod.";
+          };
+          FUNKWHALE_PROTOCOL = lib.mkOption {
+            type = lib.types.enum [
+              "http"
+              "https"
+            ];
+            default = "http";
+            example = "https";
+            description = "Protocol end users will use to access your pod.";
+          };
+          DJANGO_ALLOWED_HOSTS = lib.mkOption {
+            type = with lib.types; listOf str;
+            default = [ ];
+            example = [
+              "localhost:5000"
+              "127.0.0.1:5000"
+            ];
+            description = ''
+              List of additional hostnames or origins (including port) that are allowed to access the instance.
+              This is used to populate Django's `ALLOWED_HOSTS` and `CSRF_TRUSTED_ORIGINS`.
+            '';
+          };
+        };
+      };
+      # The environment variables are parsed using <https://pypi.org/project/django-environ/>.
+      apply =
+        let
+          toStr =
+            value:
+            if lib.isPath value then
+              "${value}"
+            else if lib.isBool value then
+              lib.boolToString value
+            else
+              toString value;
+        in
+        attrs:
+        lib.mapAttrs (
+          _: value: if lib.isList value then lib.concatMapStringsSep "," toStr value else toStr value
+        ) attrs;
+      default = { };
+      example = {
+        FUNKWHALE_HOSTNAME = "localhost";
+      };
+      description = ''
+        See <https://docs.funkwhale.audio/administrator/configuration/env-file.html>.
+
+        Secret settings such as `DJANGO_SECRET_KEY` should go in `services.funkwhale.secretEnvironmentFile`.
+
+        You will need to manually create your first user account.
+        Example: `sudo -u funkwhale funkwhale-manage fw users create --superuser`.
+        See <https://docs.funkwhale.audio/administrator/manage-script/users.html> for
+        more information.
+      '';
+    };
+
+    secretEnvironmentFile = lib.mkOption {
+      type = with lib.types; nullOr path;
+      default = null;
+      example = "/run/secrets/funkwhale.env";
+      description = ''
+        Secret environment variable settings. These overwrite `services.funkwhale.settings`.
+        See <https://docs.funkwhale.audio/administrator/configuration/env-file.html>.
+
+        Example:
+
+        ```
+        DJANGO_SECRET_KEY="some-very-increadibly-secret-key"
+        TYPESENSE_API_KEY="some-other-very-increadibly-super-secret-key"
+        ```
+
+        `DJANGO_SECRET_KEY` will be auto-generated if not set here.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.settings ? DJANGO_SECRET_KEY);
+        message = ''
+          Setting `services.funkwhale.settings.DJANGO_SECRET_KEY` is not secure.
+          Instead, `DJANGO_SECRET_KEY` should be set in `services.funkwhale.secretEnvironmentFile`.
+        '';
+      }
+    ];
+
+    services.funkwhale.settings = lib.mkMerge [
+      {
+        MEDIA_ROOT = "/var/lib/funkwhale/data/media";
+        MUSIC_DIRECTORY_PATH = "/var/lib/funkwhale/data/music";
+        FUNKWHALE_SPA_HTML_ROOT = "${cfg.package.frontend}/index.html";
+      }
+      (lib.mkIf cfg.createDatabaseLocally {
+        DATABASE_HOST = "";
+        DATABASE_PORT = 5432;
+        DATABASE_USER = user;
+        # Peer authentication.
+        DATABASE_PASSWORD = "";
+      })
+      (lib.mkIf cfg.createRedisLocally {
+        CACHE_URL = "unix://${config.services.redis.servers.funkwhale.unixSocket}?db=0";
+        CELERY_BROKER_URL = "redis+socket://${config.services.redis.servers.funkwhale.unixSocket}?virtual_host=0";
+      })
+      (lib.mkIf cfg.configureNginx {
+        REVERSE_PROXY_TYPE = "nginx";
+        NGINX_MAX_BODY_SIZE = lib.mkDefault "100M";
+      })
+    ];
+
+    users = {
+      users.${user} = {
+        isSystemUser = true;
+        inherit group;
+      };
+      groups.${group} = { };
+    };
+
+    environment.systemPackages = [
+      (pkgs.writeShellScriptBin "funkwhale-manage" ''
+        if [[ ! "$USER" == "${user}" ]]; then
+          echo "This has to be run with the \`${user}\` user. Ex: \`sudo -u ${user} funkwhale-manage\`"
+          exit 1
+        fi
+
+        # `troi.utils.discover_patches()` will error, because it looks for patches
+        # in the current directory.
+        stat . &> /dev/null || echo -e \
+          "WARNING: funkwhale-manage should be run from a directory the ${user} user has read access to.\n"
+
+        # Set `cfg.settings` environment variables.
+        ${lib.concatMapAttrsStringSep "\n" (
+          name: value: "export ${name}=${lib.escapeShellArg value}"
+        ) cfg.settings}
+
+        # Set secret environment variables.
+        set -o allexport
+        if [ -f "/var/lib/funkwhale/config/django_secret_key.env" ]; then
+          source "/var/lib/funkwhale/config/django_secret_key.env"
+        fi
+        ${lib.optionalString (cfg.secretEnvironmentFile != null) ''
+          source ${cfg.secretEnvironmentFile}
+        ''}
+        set +o allexport
+
+        exec ${lib.getExe cfg.package} "$@"
+      '')
+    ];
+
+    systemd.tmpfiles.settings.funkwhale = {
+      # Where auto-generated secrets will be.
+      "/var/lib/funkwhale/config".d = {
+        inherit user group;
+        mode = "0700";
+      };
+
+      # Miscellaneous API state files.
+      "/var/lib/funkwhale/api".d = {
+        inherit user group;
+        mode = "0700";
+      };
+
+      # Files served by the API.
+      "/var/lib/funkwhale/data".d = {
+        inherit user group;
+        mode = "0755";
+      };
+      # Default `MEDIA_ROOT`.
+      "/var/lib/funkwhale/data/media".d = {
+        inherit user group;
+        mode = "0755";
+      };
+      # Default `MUSIC_DIRECTORY_PATH`.
+      "/var/lib/funkwhale/data/music".d = {
+        inherit user group;
+        mode = "0755";
+      };
+    };
+
+    systemd.targets = {
+      funkwhale = {
+        description = "Funkwhale";
+        wants = [
+          "funkwhale-server.service"
+          "funkwhale-worker.service"
+          "funkwhale-beat.service"
+        ];
+        wantedBy = [ "multi-user.target" ];
+      };
+    };
+
+    systemd.services =
+      lib.mapAttrs
+        (
+          _: unitAttrs:
+          lib.recursiveUpdate {
+            after = [
+              "typesense.service"
+            ]
+            ++ lib.optionals cfg.createDatabaseLocally [ "postgresql.service" ]
+            ++ lib.optionals cfg.createRedisLocally [ "redis-funkwhale.service" ];
+
+            partOf = [ "funkwhale.target" ];
+
+            environment = cfg.settings;
+
+            serviceConfig = {
+              User = user;
+              Group = group;
+
+              StateDirectory = "funkwhale";
+              RuntimeDirectory = "funkwhale";
+
+              EnvironmentFile = (lib.optional (cfg.secretEnvironmentFile != null) cfg.secretEnvironmentFile) ++ [
+                "-/var/lib/funkwhale/config/django_secret_key.env"
+              ];
+            };
+          } unitAttrs
+        )
+        {
+          funkwhale-setup = {
+            description = "Funkwhale setup";
+
+            before = [
+              "funkwhale-server.service"
+              "funkwhale-worker.service"
+              "funkwhale-beat.service"
+            ];
+            requiredBy = [ "funkwhale.target" ];
+
+            script = ''
+              if [[ ! -v DJANGO_SECRET_KEY ]]; then
+                echo "No \`DJANGO_SECRET_KEY\` found, auto-generating one."
+                ${pythonEnv.interpreter} -c \
+                  "from django.core.management.utils import get_random_secret_key; \
+                  print(f'DJANGO_SECRET_KEY=\"{get_random_secret_key()}\"')" \
+                  > $STATE_DIRECTORY/config/django_secret_key.env
+                export DJANGO_SECRET_KEY="$(cat $STATE_DIRECTORY/config/django_secret_key.env)"
+              fi
+
+              ${lib.getExe cfg.package} migrate
+            '';
+            serviceConfig = {
+              Type = "oneshot";
+            };
+          };
+
+          funkwhale-server = {
+            description = "Funkwhale application server";
+
+            serviceConfig = {
+              type = "notify";
+              KillMode = "mixed";
+              ExecStart = ''
+                ${lib.getExe' pythonEnv "gunicorn"} \
+                  config.asgi:application \
+                  --workers=${cfg.settings.FUNKWHALE_WEB_WORKERS or "4"} \
+                  --worker-class=uvicorn.workers.UvicornWorker \
+                  --bind=${cfg.settings.FUNKWHALE_API_IP}:${cfg.settings.FUNKWHALE_API_PORT}
+              '';
+              ExecReload = "${lib.getExe' pkgs.util-linux "kill"} -s HUP $MAINPID";
+            };
+          };
+
+          funkwhale-beat = {
+            description = "Funkwhale celery beat process";
+
+            serviceConfig = {
+              ExecStart = ''
+                ${lib.getExe' pythonEnv "celery"} \
+                  --app funkwhale_api.taskapp \
+                  beat \
+                  --loglevel INFO \
+                  --schedule "''${STATE_DIRECTORY}/api/celerybeat-schedule"
+              '';
+            };
+          };
+
+          funkwhale-worker = {
+            description = "Funkwhale celery worker";
+
+            serviceConfig = {
+              ExecStart = ''
+                ${lib.getExe' pythonEnv "celery"} \
+                  --app funkwhale_api.taskapp \
+                  worker \
+                  --loglevel INFO \
+                  --concurrency=${cfg.settings.CELERYD_CONCURRENCY or "0"}
+              '';
+            };
+          };
+        };
+
+    services.postgresql = lib.mkIf cfg.createDatabaseLocally {
+      enable = lib.mkDefault true;
+      ensureDatabases = [ cfg.settings.DATABASE_NAME ];
+      ensureUsers = [
+        {
+          name = user;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    services.redis.servers.funkwhale = lib.mkIf cfg.createRedisLocally {
+      enable = true;
+      inherit user group;
+    };
+
+    # Based on <https://dev.funkwhale.audio/funkwhale/funkwhale/-/blob/develop/deploy/nginx.template>.
+    services.nginx = lib.mkIf cfg.configureNginx {
+      enable = lib.mkDefault true;
+
+      # `gixy` doesn't like the nested `add-header` use.
+      # See <https://github.com/NixOS/nixpkgs/issues/128506>.
+      validateConfigFile = false;
+
+      recommendedGzipSettings = lib.mkDefault true;
+
+      upstreams.funkwhale-api.servers = {
+        "${cfg.settings.FUNKWHALE_API_IP}:${cfg.settings.FUNKWHALE_API_PORT}" = { };
+      };
+
+      virtualHosts."${lib.head (lib.splitString ":" cfg.settings.FUNKWHALE_HOSTNAME)}" = {
+        root = cfg.package.frontend;
+        extraConfig = ''
+          add_header Content-Security-Policy "default-src 'self'; connect-src https: wss: http: ws: 'self' 'unsafe-eval'; script-src 'self' 'wasm-unsafe-eval'; style-src https: http: 'self' 'unsafe-inline'; img-src https: http: 'self' data:; font-src https: http: 'self' data:; media-src https: http: 'self' data:; object-src 'none'";
+          add_header Referrer-Policy "strict-origin-when-cross-origin";
+          add_header X-Frame-Options "SAMEORIGIN" always;
+          add_header Service-Worker-Allowed "/";
+        '';
+
+        locations = {
+          "/api/" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            extraConfig = ''
+              client_max_body_size ${cfg.settings.NGINX_MAX_BODY_SIZE};
+            '';
+            proxyPass = "http://funkwhale-api";
+          };
+
+          "~ ^/library/(albums|tracks|artists|playlists)/" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            proxyPass = "http://funkwhale-api";
+          };
+
+          "/channels/" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            proxyPass = "http://funkwhale-api";
+          };
+
+          "~ ^/@(vite-plugin-pwa|vite|id)/" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            alias = "${cfg.package.frontend}/";
+            tryFiles = "$uri $uri/ /index.html";
+          };
+
+          "/@" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            proxyPass = "http://funkwhale-api";
+          };
+
+          "/" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            alias = "${cfg.package.frontend}/";
+            tryFiles = "$uri $uri/ /index.html";
+            extraConfig = ''
+              expires 1d;
+            '';
+          };
+
+          "~ \"/(front/)?embed.html\"" = {
+            alias = "${cfg.package.frontend}/embed.html";
+            extraConfig = ''
+              add_header Content-Security-Policy "connect-src https: http: 'self'; default-src 'self'; script-src 'self' unpkg.com 'unsafe-inline' 'unsafe-eval'; style-src https: http: 'self' 'unsafe-inline'; img-src https: http: 'self' data:; font-src https: http: 'self' data:; object-src 'none'; media-src https: http: 'self' data:";
+              add_header Referrer-Policy "strict-origin-when-cross-origin";
+
+              expires 1d;
+            '';
+          };
+
+          "/federation/" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            proxyPass = "http://funkwhale-api";
+          };
+
+          "/rest/" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            proxyPass = "http://funkwhale-api/api/subsonic/rest/";
+          };
+
+          "/.well-known/" = {
+            recommendedProxySettings = true;
+            proxyWebsockets = true;
+            proxyPass = "http://funkwhale-api";
+          };
+
+          # Allow direct access to only specific subdirectories in `/media`.
+          "/media/__sized__/" = {
+            alias = "${cfg.settings.MEDIA_ROOT}/__sized__/";
+            extraConfig = ''
+              add_header Access-Control-Allow-Origin '*';
+            '';
+          };
+          "/media/attachments/" = {
+            alias = "${cfg.settings.MEDIA_ROOT}/attachments/";
+            extraConfig = ''
+              add_header Access-Control-Allow-Origin '*';
+            '';
+          };
+          "/media/dynamic_preferences/" = {
+            alias = "${cfg.settings.MEDIA_ROOT}/dynamic_preferences/";
+            extraConfig = ''
+              add_header Access-Control-Allow-Origin '*';
+            '';
+          };
+
+          # This is an internal location that is used to serve media (uploaded) files
+          # once correct permission / authentication has been checked on API side.
+          "~ /_protected/media/(.+)" = {
+            alias = "${cfg.settings.MEDIA_ROOT}/$1";
+            extraConfig = ''
+              internal;
+              add_header Access-Control-Allow-Origin '*';
+            '';
+          };
+
+          # This is an internal location that is used to serve media (uploaded) files
+          # once correct permission / authentication has been checked on API side.
+          "/_protected/music/" = {
+            alias = "${cfg.settings.MUSIC_DIRECTORY_PATH}/";
+            extraConfig = ''
+              internal;
+              add_header Access-Control-Allow-Origin '*';
+            '';
+          };
+
+          "/manifest.json" = {
+            # If the reverse proxy is terminating SSL, nginx gets confused and redirects
+            # to http, hence the full URL.
+            return = "302 ${cfg.settings.FUNKWHALE_PROTOCOL}://${cfg.settings.FUNKWHALE_HOSTNAME}/api/v2/instance/spa-manifest.json";
+          };
+
+          "/staticfiles/" = {
+            alias = "${cfg.package.static}/";
+          };
+        };
+      };
+    };
+  };
+
+  meta.maintainers = lib.teams.ngi.members;
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2cd81532012f..523648be9884 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -736,6 +736,7 @@ in
   fsck = runTest ./fsck.nix;
   fscrypt = runTest ./fscrypt.nix;
   ft2-clone = runTest ./ft2-clone.nix;
+  funkwhale = runTest ./web-apps/funkwhale;
   galene = import ./galene.nix { inherit runTest; };
   gancio = runTest ./gancio.nix;
   garage_2 = import ./garage {
diff --git a/nixos/tests/web-apps/funkwhale/default.nix b/nixos/tests/web-apps/funkwhale/default.nix
new file mode 100644
index 000000000000..aff341818f3c
--- /dev/null
+++ b/nixos/tests/web-apps/funkwhale/default.nix
@@ -0,0 +1,79 @@
+{
+  sources,
+  ...
+}:
+{
+  name = "funkwhale";
+
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        services.funkwhale = {
+          enable = true;
+          configureNginx = true;
+          settings = {
+            FUNKWHALE_HOSTNAME = "localhost:5000";
+            DJANGO_ALLOWED_HOSTS = [
+              "127.0.0.1:5000"
+              "localhost:5000"
+            ];
+            TYPESENSE_URL = "http://localhost:8108";
+            TYPESENSE_API_KEY = "publicly-secret-key";
+          };
+        };
+
+        services.typesense = {
+          enable = true;
+          settings.server.api-address = "localhost";
+          apiKeyFile = pkgs.writeText "surely-not-in-store" "publicly-secret-key";
+        };
+
+        # Protection from the ruthless OOM Killer.
+        virtualisation.memorySize = 2049;
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("funkwhale.target")
+
+    # Website is served.
+    machine.wait_for_console_text("Listening at: http://127.0.0.1:5000")
+
+    # Can create supseruser and login.
+    machine.succeed("cd /var/lib/funkwhale && sudo -u funkwhale funkwhale-manage fw users create --superuser "
+                    "--username testinahat --email test@example.com --password teast1997")
+    machine.succeed('curl --fail http://localhost:5000/api/v2/users/login '
+                    '--form "username=testinahat" --form "password=teast1997" '
+                    '-H "X-CSRFToken: 00000000000000000000000000000000" '
+                    '--cookie "csrftoken=00000000000000000000000000000000"')
+
+    # Typesense integration works.
+    machine.succeed("sudo -u funkwhale funkwhale-manage generate_typesense_index")
+    machine.wait_for_console_text("typesense\\.build_canonical_index.*succeeded")
+  '';
+
+  # Debug interactively with:
+  # - nix build -f . nixosTests.funkwhale.driverInteractive
+  # - ./result/bin/nixos-test-driver
+  # - run_tests()
+  # - dump_machine_ssh()
+  interactive.sshBackdoor.enable = true;
+
+  interactive.nodes.machine =
+    { config, ... }:
+    {
+      virtualisation.forwardPorts = [
+        {
+          from = "host";
+          host.port = 5000;
+          guest.port = 80;
+        }
+      ];
+
+      # forwarded ports need to be accessible
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
+}
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index e0d205ba48fa..83a1479f3a64 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -12,6 +12,7 @@
   curl,
 
   nix-update-script,
+  nixosTests,
 }:
 let
   python = python3;
@@ -164,6 +165,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   passthru = {
     inherit python;
+    tests = { inherit (nixosTests) funkwhale; };
 
     static = runCommand "funkwhale-static" { } ''
       FUNKWHALE_URL="https://example.com" \
