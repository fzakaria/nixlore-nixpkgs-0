From: "Oskar Manhart" <52569953+oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/pelican-panel: init
Date: Tue, 26 May 2026 11:46:27 +0000
Message-ID: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420/commits/4808a47370c917e9272531aad2b89aa26c9ee8d0
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: NullCube <nullcub3@gmail.com>
Co-authored-by: Svenum <s.ziegler@holypenguin.net>
Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 nixos/doc/manual/redirects.json               |  12 +
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/pelican-panel.md  | 109 ++++++
 nixos/modules/services/misc/pelican-panel.nix | 347 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/pelican-panel.nix                 |  44 +++
 7 files changed, 516 insertions(+)
 create mode 100644 nixos/modules/services/misc/pelican-panel.md
 create mode 100644 nixos/modules/services/misc/pelican-panel.nix
 create mode 100644 nixos/tests/pelican-panel.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index efa004681596..ecf942ae1b89 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -999,6 +999,18 @@
   "module-pelican-wings-traefik": [
     "index.html#module-pelican-wings-traefik"
   ],
+  "module-pelican-panel": [
+    "index.html#module-pelican-panel"
+  ],
+  "module-pelican-panel-basic-usage": [
+    "index.html#module-pelican-panel-basic-usage"
+  ],
+  "module-pelican-panel-environment": [
+    "index.html#module-pelican-panel-environment"
+  ],
+  "module-pelican-panel-reverse-proxy": [
+    "index.html#module-pelican-panel-reverse-proxy"
+  ],
   "module-services-pict-rs": [
     "index.html#module-services-pict-rs"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..30c4b68a9588 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -137,6 +137,8 @@
 
 - [Koito](https://koito.io/), a modern, themeable scrobbler that you can use with any program that scrobbles to a custom ListenBrainz URL. Available as [services.koito](#opt-services.koito.enable).
 
+- [Pelican Panel](https://pelican.dev), a game server management panel. Available as [services.pelican-panel](#opt-services.pelican-panel.enable) and [services.pelican-wings](#opt-services.pelican-wings.enable) (for the control plane).
+
 - [Zapret2](https://github.com/bol-van/zapret2), an extensible DPI bypass program. Available as [services.zapret2](#opt-services.zapret2.enable).
 
 - [Solaar](https://github.com/pwr-Solaar/Solaar), a program to control logitech devices.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b8440531ce82..0e4893cced03 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -980,6 +980,7 @@
   ./services/misc/packagekit.nix
   ./services/misc/paisa.nix
   ./services/misc/paperless.nix
+  ./services/misc/pelican-panel.nix
   ./services/misc/pelican-wings.nix
   ./services/misc/persistent-evdev.nix
   ./services/misc/pinchflat.nix
diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
new file mode 100644
index 000000000000..e9cf714fa02b
--- /dev/null
+++ b/nixos/modules/services/misc/pelican-panel.md
@@ -0,0 +1,109 @@
+# Pelican Panel {#module-pelican-panel}
+
+[Pelican Panel](https://pelican.dev/) is a game server panel forked from [Pterodactyl](https://pterodactyl.io/) which manages Docker containers on multiple machines, using their control plane Wings.
+Wings is required to use it and vice versa. To set up Wings, see the docs for [](#opt-services.pelican-wings.enable).
+
+Read the [official docs](https://pelican.dev/docs/panel/getting-started) before continuing.
+
+::: {.note}
+Pelican Panel plugins are currently not supported on NixOS.
+:::
+
+## Basic Usage {#module-pelican-panel-basic-usage}
+
+```nix
+# configuration.nix
+{ pkgs, ... }:
+{
+  services.pelican-panel = {
+    enable = true;
+    openFirewall = true;
+
+    # Secrets saved like this will be world-readable in the store:
+    secretEnvironmentFile = pkgs.writeText "secrets.env" ''
+      APP_KEY="my-super-secret-app-key"
+    '';
+  };
+}
+```
+
+The web installer is disabled by default. This means that you have to create the first admin user yourself. Run
+
+```sh
+pelican-artisan p:user:make --admin
+```
+
+The `secretEnvironmentFile` option has to be set to the absolute path of a file that exists. Please use a [proper secret management scheme](https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes) to provide it.
+
+By default, the panel runs using Caddy on an insecure port ([](#opt-services.pelican-panel.port)). Caddy will not listen on ports 80 and 443.
+You can configure Caddy to serve via https by setting [](#opt-services.pelican-panel.domain) to a valid domain and the port to 443.
+
+## Environment {#module-pelican-panel-environment}
+
+All changes to `.env` will be stored in `/var/lib/pelican`, but it is recommended to configure everything through Nix where possible;
+make changes with [](#opt-services.pelican-panel.environment) or [](#opt-services.pelican-panel.secretEnvironmentFile).
+
+
+## Reverse proxying {#module-pelican-panel-reverse-proxy}
+
+Currently, only Caddy is supported as the webserver.
+By default, it doesn't listen on :80 or :443, but can be configured to serve the panel via HTTPS:
+
+```nix
+# configuration.nix
+{ pkgs, ... }:
+{
+  services.pelican-panel = {
+    enable = true;
+
+    webserver = "caddy";
+    domain = "https://panel.domain.com";
+    port = 443;
+
+    secretEnvironmentFile = pkgs.writeText "secrets.env" ''
+      APP_KEY="my-super-secret-app-key"
+    '';
+  };
+}
+```
+
+You may also set `webserver` to `"none"` to serve `/var/lib/pelican/www` using your own webserver.
+Alternatively, you can set `caddy.domain` to `null` and `port` to something else than 80 or 443 (8080 by default).
+For example, to serve the panel using Caddy, with Traefik as the reverse proxy, use:
+
+```nix
+# configuration.nix
+{ pkgs, config, ... }:
+let
+  domain = "panel.domain.com";
+in
+{
+  services = {
+    pelican-panel = {
+      enable = true;
+
+      webserver = "caddy";
+      domain = "https://${domain}";
+      caddy.domain = null;
+
+      secretEnvironmentFile = pkgs.writeText "secrets.env" ''
+        APP_KEY="my-super-secret-app-key"
+      '';
+    };
+
+    traefik.dynamicConfigOptions.http = {
+      routers.pelican = {
+        entryPoints = [ "websecure" ];
+        rule = "Host(`${domain}`)";
+        service = "pelican";
+        tls.certResolver = "letsencrypt";
+      };
+
+      services.pelican.loadBalancer = {
+        passHostHeader = true;
+        servers = [ { url = "http://127.0.0.1:${toString config.services.pelican-panel.port}"; } ];
+      };
+    };
+  };
+}
+```
diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
new file mode 100644
index 000000000000..57805036516e
--- /dev/null
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -0,0 +1,347 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.pelican-panel;
+
+  inherit (cfg) package;
+  inherit (package.passthru) php;
+
+  inherit (lib)
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    types
+    maintainers
+    generators
+    mkIf
+    mkMerge
+    optional
+    optionalString
+    pipe
+    isString
+    match
+    ;
+
+  artisan = pkgs.writeShellScriptBin "pelican-artisan" ''
+    cd /var/lib/pelican/www
+    exec ${pkgs.sudo}/bin/sudo -u pelican ${php}/bin/php artisan "$@"
+  '';
+
+  autoConfig = {
+    APP_DEBUG = false;
+    APP_ENV = "production";
+    APP_INSTALLED = true;
+    APP_URL = cfg.domain;
+
+    DB_DATABASE = "pelican";
+    DB_USERNAME = "pelican";
+    DB_CONNECTION = "mariadb";
+    DB_HOST = "localhost";
+    DB_SOCKET = "/run/mysqld/mysqld.sock";
+
+    REDIS_SCHEME = "unix";
+    REDIS_PATH = config.services.redis.servers.pelican.unixSocket;
+    CACHE_STORE = "redis";
+    QUEUE_DRIVER = "redis";
+    SESSION_DRIVER = "redis";
+
+    MAIL_DRIVER = "log";
+  };
+
+  mergedConfig = autoConfig // cfg.environment;
+
+  storeEnv =
+    let
+      mkValueString =
+        v:
+        if isString v then
+          ''"${v}"''
+        else if v == false then
+          "false"
+        else if v == true then
+          "true"
+        else
+          toString v;
+      mkKeyValue = generators.mkKeyValueDefault { inherit mkValueString; } "=";
+    in
+    pipe mergedConfig [
+      (generators.toKeyValue { inherit mkKeyValue; })
+      (pkgs.writeText "pelican-base.env")
+    ];
+
+  setupScript = pkgs.writeShellScript "pelican-setup" ''
+    set -euo pipefail
+
+    STATE="/var/lib/pelican"
+    WWW="$STATE/www"
+    STORE="${package}"
+
+    # Create persistent state directories
+    mkdir -p \
+      $STATE/storage/{app/public,framework/{cache/data,sessions,views},logs/install} \
+      $STATE/plugins \
+      $STATE/bootstrap-cache
+
+    # Rebuild the working webroot when the panel package changes
+    if [ "$(cat $WWW/.nix-store-path 2>/dev/null || true)" != "$STORE" ]; then
+      rm -rf "$WWW"
+      cp -r "$STORE" "$WWW"
+      chmod -R u+w "$WWW"
+      echo "$STORE" > "$WWW/.nix-store-path"
+    fi
+
+    sort -u -t '=' -k 1,1 ${cfg.secretEnvironmentFile} ${storeEnv} > "$STATE/.env"
+    chmod 640 "$STATE/.env"
+
+    # Writable overlay symlinks
+    ln -sfn "$STATE/storage" "$WWW/storage"
+    ln -sfn "$STATE/bootstrap-cache" "$WWW/bootstrap/cache"
+    ln -sfn "$STATE/plugins" "$WWW/plugins"
+    ln -sfn "$STATE/storage/app/public" "$WWW/public/storage"
+    ln -sfn "$STATE/.env" "$WWW/.env"
+
+    chmod -R o+rX "$WWW/public"
+    chown -R pelican:pelican "$STATE"
+
+    ${artisan}/bin/pelican-artisan migrate --force
+    ${artisan}/bin/pelican-artisan filament:optimize
+  '';
+in
+{
+  options.services.pelican-panel = {
+    enable = mkEnableOption "Pelican Panel";
+
+    webserver = mkOption {
+      type = types.enum [
+        "caddy"
+        "none"
+      ];
+      default = "caddy";
+      example = "none";
+      description = "Webserver to serve Pelican Panel with. Set to `none` to configure it yourself.";
+    };
+
+    package = mkPackageOption pkgs "pelican-panel" { };
+
+    openFirewall = mkEnableOption "firewall rules for Pelican";
+
+    port = mkOption {
+      type = types.port;
+      default = 8081;
+      description = "The port the webserver listens on";
+    };
+
+    domain = mkOption {
+      type = with types; nullOr str;
+      description = "The URL where the users access the panel. This must be reachable from the wings nodes.";
+      example = "https://panel.example.com";
+    };
+
+    caddy.domain = mkOption {
+      type = types.str;
+      description = "URL that caddy serves the panel on";
+      default =
+        if (cfg.domain != null) then "${cfg.domain}:${toString cfg.port}" else ":${toString cfg.port}";
+      defaultText = lib.literalExpression ''
+        if (config.services.pelican-panel.domain != null) then
+          "''${config.services.pelican-panel.domain}:''${toString config.services.pelican-panel.port}"
+        else
+          ":''${toString config.services.pelican-panel.port}"
+      '';
+      example = lib.literalExpression ":\${toString config.pelican-panel.port}";
+    };
+
+    environment = mkOption {
+      type = types.attrsOf (
+        types.oneOf [
+          types.str
+          types.int
+          types.bool
+        ]
+      );
+      default = { };
+      description = "Base Pelican Panel configuration written to the Nix store at eval time as a .env file. Merged with secretEnvironmentFile at runtime, with secrets taking precedence.";
+    };
+
+    secretEnvironmentFile = mkOption {
+      type = types.path;
+      description = "Path to a .env file containing secret configuration values. Merged before configuration at runtime so its values take precedence.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = (cfg.domain == null || match "https?://.*" cfg.domain != null);
+        message = "`services.pelican-panel.domain` must be `null` or a valid URL";
+      }
+    ];
+
+    users = {
+      users.pelican = {
+        isSystemUser = true;
+        group = "pelican";
+        home = "/var/lib/pelican";
+      };
+      groups.pelican = { };
+    };
+
+    services = {
+      mysql = {
+        enable = true;
+        package = pkgs.mariadb;
+        ensureDatabases = [ mergedConfig.DB_DATABASE ];
+        ensureUsers = [
+          {
+            name = mergedConfig.DB_USERNAME;
+            ensurePermissions."${mergedConfig.DB_DATABASE}.*" = "ALL PRIVILEGES";
+          }
+        ];
+      };
+
+      redis.servers.pelican = {
+        enable = true;
+        group = "pelican";
+      };
+
+      phpfpm.pools.pelican = {
+        phpPackage = php;
+        user = "pelican";
+        group = "pelican";
+
+        settings = mkMerge [
+          {
+            "pm" = "dynamic";
+            "pm.max_children" = 10;
+            "pm.start_servers" = 2;
+            "pm.min_spare_servers" = 2;
+            "pm.max_spare_servers" = 5;
+            "chdir" = "/var/lib/pelican/www";
+            "catch_workers_output" = "yes";
+            "decorate_workers_output" = "no";
+            "env[LOG_CHANNEL]" = "stderr";
+          }
+
+          (mkIf (cfg.webserver == "caddy") {
+            "listen.owner" = config.services.caddy.user;
+            "listen.group" = config.services.caddy.group;
+          })
+        ];
+
+        phpOptions = {
+          "opcache.enable" = 1;
+          "opcache.memory_consumption" = 128;
+          "opcache.interned_strings_buffer" = 8;
+          "opcache.max_accelerated_files" = 10000;
+          "opcache.validate_timestamps" = 0;
+        };
+      };
+
+      caddy = mkIf (cfg.webserver == "caddy") {
+        enable = true;
+
+        virtualHosts."${cfg.caddy.domain}".extraConfig = ''
+          root * /var/lib/pelican/www/public
+          encode gzip
+          file_server
+          php_fastcgi unix//run/phpfpm/pelican.sock
+        '';
+      };
+    };
+
+    systemd = {
+      services = {
+        phpfpm-pelican = {
+          after = [ "pelican-setup.service" ];
+          requires = [ "pelican-setup.service" ];
+        };
+
+        caddy = mkIf (cfg.webserver == "caddy") {
+          after = [ "pelican-setup.service" ];
+          requires = [ "pelican-setup.service" ];
+        };
+
+        pelican-setup = {
+          description = "Pelican Panel Setup";
+          wantedBy = [ "multi-user.target" ];
+          after = [
+            "mysql.service"
+            "redis-pelican.service"
+          ];
+          requires = [
+            "mysql.service"
+            "redis-pelican.service"
+          ];
+          before = [
+            "phpfpm-pelican.service"
+            "pelican-queue.service"
+          ]
+          ++ optional (cfg.webserver == "caddy") "caddy.service";
+
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            ExecStart = setupScript;
+          };
+        };
+
+        pelican-queue = {
+          description = "Pelican Panel Queue Worker";
+          after = [ "pelican-setup.service" ];
+          requires = [ "pelican-setup.service" ];
+          wantedBy = [ "multi-user.target" ];
+
+          serviceConfig = {
+            User = "pelican";
+            Group = "pelican";
+            WorkingDirectory = "/var/lib/pelican/www";
+            ExecStart = "${php}/bin/php artisan queue:work --tries=3";
+            Restart = "on-failure";
+            RestartSec = "5s";
+          };
+        };
+
+        pelican-scheduler = {
+          description = "Pelican Panel Scheduler";
+          after = [ "pelican-setup.service" ];
+
+          serviceConfig = {
+            Type = "oneshot";
+            User = "pelican";
+            Group = "pelican";
+            WorkingDirectory = "/var/lib/pelican/www";
+            ExecStart = "${php}/bin/php artisan schedule:run";
+          };
+        };
+      };
+
+      timers.pelican-scheduler = {
+        wantedBy = [ "timers.target" ];
+        timerConfig = {
+          OnCalendar = "*-*-* *:*:12";
+          Persistent = true;
+        };
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    environment.systemPackages = [ artisan ];
+  };
+
+  meta = {
+    maintainers = with maintainers; [
+      oskardotglobal
+      nullcube
+      Svenum
+      keenanweaver
+    ];
+    doc = ./pelican-panel.md;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..dca5e17736e4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1439,6 +1439,7 @@ in
   peerflix = runTest ./peerflix.nix;
   peering-manager = runTest ./web-apps/peering-manager.nix;
   peertube = handleTestOn [ "x86_64-linux" ] ./web-apps/peertube.nix { };
+  pelican-panel = runTest ./pelican-panel.nix;
   perses = runTest ./perses.nix;
   pgadmin4 = runTest ./pgadmin4.nix;
   pgbackrest = import ./pgbackrest { inherit runTest; };
diff --git a/nixos/tests/pelican-panel.nix b/nixos/tests/pelican-panel.nix
new file mode 100644
index 000000000000..228e13ab5d4c
--- /dev/null
+++ b/nixos/tests/pelican-panel.nix
@@ -0,0 +1,44 @@
+{ lib, ... }:
+{
+  name = "pelican-panel";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      virtualisation.diskSize = 1024 * 10;
+
+      services.pelican-panel = {
+        enable = true;
+        port = 8080;
+        secretEnvironmentFile = pkgs.writeText "pelican-test-secrets.env" ''
+          APP_KEY="base64:QUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUE="
+        '';
+      };
+    };
+
+  testScript = ''
+    with subtest("all required services reach active state"):
+      machine.start()
+      machine.wait_for_unit("mysql.service")
+      machine.wait_for_unit("redis-pelican.service")
+      machine.wait_for_unit("pelican-setup.service")
+      machine.wait_for_unit("phpfpm-pelican.service")
+      machine.wait_for_unit("caddy.service")
+      machine.wait_for_unit("pelican-queue.service")
+
+    with subtest("web server is reachable on configured port"):
+      machine.wait_for_open_port(8080)
+
+    with subtest("login page is served by PHP-FPM"):
+      machine.succeed(
+        "curl http://localhost:8080/login | grep 'Pelican'"
+      )
+  '';
+
+  meta.maintainers = with lib.maintainers; [
+    oskardotglobal
+    nullcube
+    Svenum
+    keenanweaver
+  ];
+}
