From: =?utf-8?q?Dawid_Pa=C4=87kowski?= <dawid@packowski.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wavelog: init module
Date: Sat, 01 Aug 2026 21:50:59 +0000
Message-ID: <548232.patch.8f0ed758f2d6@nixpkgs.nixlore.dev>
In-Reply-To: <548232@nixpkgs.nixlore.dev>
References: <548232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548232/commits/8f0ed758f2d6bba682fb6718fc84815e99c2430c
X-GitHub-Login: DawPac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   4 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/wavelog.nix   | 438 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/wavelog.nix                       |  68 +++
 5 files changed, 512 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/wavelog.nix
 create mode 100644 nixos/tests/wavelog.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 034b4a9dfd62..d275b3b98902 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -68,6 +68,10 @@
 
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
+- [Wavelog](https://www.wavelog.org/), a web based amateur radio logging software for tracking QSOs, with LoTW, Clublog, eQSL and QRZ integration. Available as [services.wavelog](#opt-services.wavelog.enable).
+
+=======
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d02c711b11bd..4e001afc30ef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1831,6 +1831,7 @@
   ./services/web-apps/umami.nix
   ./services/web-apps/vikunja.nix
   ./services/web-apps/wakapi.nix
+  ./services/web-apps/wavelog.nix
   ./services/web-apps/wealthfolio.nix
   ./services/web-apps/weblate.nix
   ./services/web-apps/websurfx.nix
diff --git a/nixos/modules/services/web-apps/wavelog.nix b/nixos/modules/services/web-apps/wavelog.nix
new file mode 100644
index 000000000000..aef1582ac21a
--- /dev/null
+++ b/nixos/modules/services/web-apps/wavelog.nix
@@ -0,0 +1,438 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    types
+    toUpper
+    ;
+  cfg = config.services.wavelog;
+  webserver = config.services.${cfg.webserver};
+  dbFile = pkgs.writeText "database.php" ''
+    <?php
+    defined('BASEPATH') OR exit('No direct script access allowed');
+    $active_group = 'default';
+    $query_builder = TRUE;
+    $db['default'] = array(
+      'dsn' => "",
+      'hostname' => '${cfg.database.host}',
+      'username' => '${cfg.database.user}',
+      'password' => "",
+      'database' => '${cfg.database.name}',
+      'dbdriver' => 'mysqli',
+      'dbprefix' => "",
+      'pconnect' => TRUE,
+      'db_debug' => (ENVIRONMENT !== 'production'),
+      'cache_on' => FALSE,
+      'cachedir' => "",
+      'char_set' => 'utf8mb4',
+      'dbcollat' => 'utf8mb4_general_ci',
+      'swap_pre' => "",
+      'encrypt' => FALSE,
+      'compress' => FALSE,
+      'stricton' => FALSE,
+      'failover' => array(),
+      'save_queries' => TRUE
+    );
+  '';
+  configFile = pkgs.writeText "config.php" ''
+    <?php
+    include('${pkgs.wavelog}/application/config/config.sample.php');
+    $config['datadir'] = "${cfg.dataDir}/";
+    $config['base_url'] = "${cfg.baseUrl}";
+    ${cfg.extraConfig}
+  '';
+  package = pkgs.stdenv.mkDerivation rec {
+    pname = "wavelog";
+    version = src.version;
+    src = pkgs.wavelog;
+    installPhase = ''
+      mkdir -p $out
+      cp -r * $out/
+
+      touch $out/install/.lock
+
+      ln -s ${configFile} $out/application/config/config.php
+      ln -s ${dbFile} $out/application/config/database.php
+
+      # make a copy of the original assets/json to prime the datadir
+      cp -a "$out/assets/json/" "$out/assets/json.original/"
+
+      # link writable directories
+      for directory in updates uploads backup assets/qslcard images/eqsl_card_images assets/json userdata application/cache application/logs; do
+        rm -rf $out/$directory
+        ln -s ${cfg.dataDir}/$directory $out/$directory
+      done
+    '';
+  };
+in
+{
+  options.services.wavelog = with types; {
+    enable = mkEnableOption "Wavelog";
+    dataDir = mkOption {
+      type = str;
+      default = "/var/lib/wavelog";
+      description = "Wavelog data directory.";
+    };
+    baseUrl = mkOption {
+      type = str;
+      default = "http://localhost";
+      description = "Wavelog base URL";
+    };
+    user = mkOption {
+      type = str;
+      default = "wavelog";
+      description = "User account under which Wavelog runs.";
+    };
+    webserver = mkOption {
+      type = enum [
+        "httpd"
+        "nginx"
+      ];
+      default = "httpd";
+      description = ''
+        Which webserver to use for virtual host management.
+
+        Further nginx configuration can be done by adapting
+        {option}`services.nginx.virtualHosts.<name>`, and apache2
+        configuration by adapting {option}`services.httpd.virtualHosts.<name>`.
+      '';
+    };
+    database = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Create the database and database user locally.";
+      };
+      host = mkOption {
+        type = str;
+        description = "MySQL database host";
+        default = "/run/mysqld/mysqld.sock";
+      };
+      name = mkOption {
+        type = str;
+        description = "MySQL database name.";
+        default = "wavelog";
+      };
+      user = mkOption {
+        type = str;
+        description = "MySQL user name.";
+        default = "wavelog";
+      };
+    };
+    poolConfig = mkOption {
+      type = attrsOf (oneOf [
+        str
+        int
+        bool
+      ]);
+      default = {
+        "pm" = "dynamic";
+        "pm.max_children" = 32;
+        "pm.start_servers" = 2;
+        "pm.min_spare_servers" = 2;
+        "pm.max_spare_servers" = 4;
+        "pm.max_requests" = 500;
+      };
+      description = ''
+        Options for Wavelog's PHP-FPM pool.
+      '';
+    };
+    virtualHost = mkOption {
+      type = nullOr str;
+      default = "localhost";
+      description = ''
+        Name of the webserver virtualhost to use and setup. If null, do not setup
+         any virtualhost.
+      '';
+    };
+    extraConfig = mkOption {
+      description = ''
+        Any additional text to be appended to the config.php
+        configuration file. This is a PHP script.
+      '';
+      default = "";
+      type = str;
+      example = ''
+        $config['show_time'] = TRUE;
+      '';
+    };
+    initialUser = {
+      name = mkOption {
+        type = str;
+        default = "wavelog";
+        description = "Login name of the account created when the database is initialised.";
+      };
+      passwordFile = mkOption {
+        type = path;
+        description = ''
+          Path to a file containing the initial password in plaintext. It is
+          hashed with bcrypt before being stored and is only read when the
+          database is first initialised.
+        '';
+      };
+      email = mkOption {
+        type = str;
+        default = "wavelog@localhost";
+        description = "E-mail address of the initial account.";
+      };
+      callsign = mkOption {
+        type = str;
+        default = "N0CALL";
+        description = "Callsign of the initial station profile.";
+      };
+      locator = mkOption {
+        type = str;
+        default = "AA00AA";
+        description = "Maidenhead locator of the initial station profile.";
+      };
+      language = mkOption {
+        type = str;
+        default = "english";
+        description = ''
+          Interface language of the initial account. Must be one of the
+          identifiers listed in Wavelog's `application/config/gettext.php`,
+          for example `english`, `german` or `polish`.
+        '';
+      };
+    };
+    cron = {
+      enable = mkOption {
+        type = bool;
+        default = true;
+        description = ''
+          Whether to periodically run Wavelog's maintenance tasks: uploads to
+          LoTW, Clublog and QRZ, and refreshes of the callsign and reference
+          databases. The tasks are triggered over HTTP against
+          {option}`services.wavelog.baseUrl`.
+        '';
+      };
+      interval = mkOption {
+        type = str;
+        default = "minutely";
+        description = ''
+          Specification (in the format described by {manpage}`systemd.time(7)`)
+          of the time at which the maintenance tasks run. Wavelog rate-limits
+          the endpoint to one run per 30 seconds.
+        '';
+      };
+    };
+  };
+  config = mkIf cfg.enable (mkMerge [
+    {
+      assertions = [
+        {
+          assertion = cfg.database.createLocally -> cfg.database.user == cfg.user;
+          message = "services.wavelog.database.user must be set to services.wavelog.user if services.wavelog.database.createLocally is set to true.";
+        }
+      ];
+
+      services.phpfpm = {
+        pools.wavelog = {
+          inherit (cfg) user;
+          group = webserver.group;
+          settings = {
+            "listen.owner" = webserver.user;
+            "listen.group" = webserver.group;
+          }
+          // cfg.poolConfig;
+        };
+      };
+
+      services.mysql = mkIf cfg.database.createLocally {
+        enable = true;
+        ensureDatabases = [ cfg.database.name ];
+        ensureUsers = [
+          {
+            name = cfg.database.user;
+            ensurePermissions = {
+              "${cfg.database.name}.*" = "ALL PRIVILEGES";
+            };
+          }
+        ];
+      };
+
+      systemd = {
+        services = {
+          wavelog-setup-database = mkIf cfg.database.createLocally {
+            description = "Set up wavelog database";
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+            };
+            requiredBy = [ "phpfpm-wavelog.service" ];
+            before = [ "phpfpm-wavelog.service" ];
+            after = [
+              "mysql.service"
+              "systemd-tmpfiles-setup.service"
+            ];
+            script =
+              let
+                mysql = "${config.services.mysql.package}/bin/mysql";
+                u = cfg.initialUser;
+              in
+              ''
+                if [ ! -f ${cfg.dataDir}/.dbexists ]; then
+                  hash=$(${pkgs.php}/bin/php -r \
+                    'echo password_hash(trim(file_get_contents($argv[1])), PASSWORD_DEFAULT);' \
+                    ${u.passwordFile})
+
+                  ${pkgs.gnused}/bin/sed \
+                    -e "s|%%FIRSTUSER_NAME%%|${u.name}|g" \
+                    -e "s|%%FIRSTUSER_PASS%%|$hash|g" \
+                    -e "s|%%FIRSTUSER_MAIL%%|${u.email}|g" \
+                    -e "s|%%FIRSTUSER_CALL%%|${toUpper u.callsign}|g" \
+                    -e "s|%%FIRSTUSER_LOCATOR%%|${toUpper u.locator}|g" \
+                    -e "s|%%FIRSTUSER_USERLANGUAGE%%|${u.language}|g" \
+                    -e "s|%%FIRSTUSER_FIRSTNAME%%||g" \
+                    -e "s|%%FIRSTUSER_LASTNAME%%||g" \
+                    -e "s|%%FIRSTUSER_CITY%%||g" \
+                    -e "s|%%FIRSTUSER_TIMEZONE%%|0|g" \
+                    -e "s|%%FIRSTUSER_DXCC%%|0|g" \
+                    ${pkgs.wavelog}/install/assets/install.sql \
+                    | ${mysql} ${cfg.database.name}
+
+                  touch ${cfg.dataDir}/.dbexists
+                fi
+              '';
+          };
+          wavelog-cron = mkIf cfg.cron.enable {
+            description = "Wavelog maintenance tasks";
+            after = [ "${cfg.webserver}.service" ];
+            serviceConfig = {
+              Type = "oneshot";
+              User = cfg.user;
+            };
+            script = "${pkgs.curl}/bin/curl -sS --fail ${cfg.baseUrl}/index.php/cron/run";
+          };
+          wavelog-migrate = {
+            description = "Apply Wavelog database migrations";
+            wantedBy = [ "multi-user.target" ];
+            after = [
+              "mysql.service"
+              "phpfpm-wavelog.service"
+              "${cfg.webserver}.service"
+            ];
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+              User = cfg.user;
+            };
+            script = ''
+              response=$(${pkgs.curl}/bin/curl -sS --fail \
+                --retry 10 --retry-delay 2 --retry-connrefused \
+                ${cfg.baseUrl}/index.php/migrate)
+              echo "$response"
+              case "$response" in
+                *'"status":"success"'*) ;;
+                *) echo "wavelog migration did not report success" >&2; exit 1 ;;
+              esac
+            '';
+          };
+        };
+        timers.wavelog-cron = mkIf cfg.cron.enable {
+          description = "Wavelog maintenance tasks";
+          wantedBy = [ "timers.target" ];
+          timerConfig.OnCalendar = cfg.cron.interval;
+        };
+        tmpfiles.rules =
+          let
+            group = webserver.group;
+          in
+          [
+            "d ${cfg.dataDir}                         0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/updates                 0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/uploads                 0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/backup                  0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/assets                  0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/assets/json             0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/assets/qslcard          0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/images/eqsl_card_images 0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/userdata                0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/application/logs        0750 ${cfg.user} ${group} - -"
+            "d ${cfg.dataDir}/application/cache       0750 ${cfg.user} ${group} - -"
+            "C ${cfg.dataDir}/assets/json/US_counties.csv                      0640 ${cfg.user} ${group} - ${package}/assets/json.original/US_counties.csv"
+            "C+ ${cfg.dataDir}/assets/json/datatables_languages                0750 ${cfg.user} ${group} - ${package}/assets/json.original/datatables_languages"
+          ];
+      };
+      users.users."${cfg.user}" = {
+        isSystemUser = true;
+        group = webserver.group;
+      };
+    }
+    (mkIf (cfg.webserver == "nginx") {
+      services.nginx = mkIf (cfg.virtualHost != null) {
+        enable = true;
+        virtualHosts = {
+          "${cfg.virtualHost}" = {
+            root = "${package}";
+            locations = {
+              "/".tryFiles = "$uri /index.php$is_args$args";
+
+              "~ ^/(application|system|install)/".extraConfig = ''
+                deny all;
+              '';
+
+              "~ ^/index.php(/|$)".extraConfig = ''
+                include ${config.services.nginx.package}/conf/fastcgi.conf;
+                fastcgi_param PATH_INFO $fastcgi_path_info;
+                fastcgi_split_path_info ^(.+\.php)(.+)$;
+                fastcgi_pass unix:${config.services.phpfpm.pools.wavelog.socket};
+              '';
+            };
+          };
+        };
+      };
+    })
+    (mkIf (cfg.webserver == "httpd") {
+      services.httpd = mkIf (cfg.virtualHost != null) {
+        enable = true;
+        extraModules = [ "proxy_fcgi" ];
+        virtualHosts."${cfg.virtualHost}" = {
+          documentRoot = "${package}";
+          extraConfig = ''
+            <Directory "${package}">
+              <FilesMatch "\.php$">
+                <If "-f %{REQUEST_FILENAME}">
+                  SetHandler "proxy:unix:${config.services.phpfpm.pools.wavelog.socket}|fcgi://localhost/"
+                </If>
+              </FilesMatch>
+
+              DirectoryIndex index.php
+              Require all granted
+              Options +FollowSymLinks -Indexes
+
+              <IfModule mod_rewrite.c>
+                RewriteEngine On
+                RewriteCond %{REQUEST_FILENAME} !-f
+                RewriteCond %{REQUEST_FILENAME} !-d
+                RewriteRule ^(.*)$ /index.php?/$1 [L,QSA]
+              </IfModule>
+            </Directory>
+
+            <Directory "${package}/application">
+              Require all denied
+            </Directory>
+
+            <Directory "${package}/system">
+              Require all denied
+            </Directory>
+
+            <Directory "${package}/install">
+              Require all denied
+            </Directory>
+          '';
+        };
+      };
+    })
+  ]);
+  meta.maintainers = pkgs.wavelog.meta.maintainers;
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9eac63329dff..de1d3676c337 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1872,6 +1872,7 @@ in
   wastebin = runTest ./wastebin.nix;
   watchdogd = runTest ./watchdogd.nix;
   watt = runTest ./watt.nix;
+  wavelog = runTest ./wavelog.nix;
   webhook = runTest ./webhook.nix;
   weblate = runTest ./web-apps/weblate.nix;
   wg-access-server = runTest ./wg-access-server.nix;
diff --git a/nixos/tests/wavelog.nix b/nixos/tests/wavelog.nix
new file mode 100644
index 000000000000..a835e27d9178
--- /dev/null
+++ b/nixos/tests/wavelog.nix
@@ -0,0 +1,68 @@
+{ pkgs, ... }:
+let
+  common = {
+    services.wavelog.enable = true;
+    services.wavelog.initialUser.passwordFile = "/etc/wavelog-password";
+    environment.etc."wavelog-password".text = "hunter2";
+    networking.firewall.allowedTCPPorts = [ 80 ];
+  };
+  httpd = {
+    services.wavelog.webserver = "httpd";
+    services.httpd.adminAddr = "webmaster@localhost";
+  };
+  nginx = {
+    services.wavelog.webserver = "nginx";
+  };
+  mariadb = {
+    services.mysql.package = pkgs.mariadb;
+  };
+  mysql = {
+    services.mysql.package = pkgs.mysql84;
+  };
+in
+{
+  name = "wavelog";
+
+  nodes = {
+    nginx_mariadb.imports = [
+      common
+      nginx
+      mariadb
+    ];
+    nginx_mysql.imports = [
+      common
+      nginx
+      mysql
+    ];
+    httpd_mariadb.imports = [
+      common
+      httpd
+      mariadb
+    ];
+    httpd_mysql.imports = [
+      common
+      httpd
+      mysql
+    ];
+
+  };
+
+  testScript = ''
+    start_all()
+
+    for machine in [nginx_mariadb, nginx_mysql, httpd_mariadb, httpd_mysql]:
+        machine.wait_for_unit("wavelog-setup-database.service")
+        machine.wait_for_unit("phpfpm-wavelog.service")
+        machine.wait_for_open_port(80)
+        machine.wait_for_unit("wavelog-migrate.service")
+        machine.succeed("curl -sS -L --fail http://localhost/ -o /tmp/login.html")
+        machine.succeed("grep -F '<title>Login - Wavelog</title>' /tmp/login.html")
+
+        machine.succeed(
+            "test $(curl -sS -o /dev/null -w '%{http_code}' "
+            "http://localhost/application/config/database.php) = 403"
+        )
+
+        machine.succeed("systemctl start wavelog-cron.service")
+  '';
+}
