From: "Jordy Alkema" <6128820+jordycoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/leantime: init module
Date: Fri, 06 Feb 2026 16:39:34 +0000
Message-ID: <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
In-Reply-To: <487681@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681/commits/31e4c04a97e5922a9989813b2e70d8cdbbb65838
X-GitHub-Login: jordycoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/leantime.nix  | 336 ++++++++++++++++++
 3 files changed, 339 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/leantime.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 6625d7876ed7..13d87d3a9ed9 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -30,6 +30,8 @@
 
 - [nohang](https://github.com/hakavlad/nohang), a daemon for Linux that prevents out of memory (OOM) situations from affecting system responsiveness. Available as [services.nohang](#opt-services.nohang.enable)
 
+- [Leantime](https://leantime.io), project management software. Availables as ``services.leantime``
+
 - [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as [programs.dms-shell](#opt-programs.dms-shell.enable).
 
 - [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as [services.displayManager.dms-greeter](#opt-services.displayManager.dms-greeter.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cdd258e5b176..d028f85ff963 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1668,6 +1668,7 @@
   ./services/web-apps/lanraragi.nix
   ./services/web-apps/lasuite-docs.nix
   ./services/web-apps/lasuite-meet.nix
+  ./services/web-apps/leantime.nix
   ./services/web-apps/lemmy.nix
   ./services/web-apps/librechat.nix
   ./services/web-apps/librespeed.nix
diff --git a/nixos/modules/services/web-apps/leantime.nix b/nixos/modules/services/web-apps/leantime.nix
new file mode 100644
index 000000000000..9add18b5c8ef
--- /dev/null
+++ b/nixos/modules/services/web-apps/leantime.nix
@@ -0,0 +1,336 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.leantime;
+  name = "leantime";
+  leantimePhp = pkgs.php.withExtensions (
+    { all, ... }:
+    with all;
+    [
+      bcmath
+      ctype
+      curl
+      dom
+      exif
+      fileinfo
+      filter
+      gd
+      ldap
+      mbstring
+      mysqli
+      opcache
+      openssl
+      pcntl
+      pdo
+      pdo_mysql
+      session
+      tokenizer
+      zip
+      simplexml
+    ]
+  );
+  filteredSettings = lib.attrsets.filterAttrs (n: v: v != null && v != "") cfg.settings;
+
+  inherit (lib)
+    types
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    mkIf
+    maintainers
+    attrsets
+    optionalAttrs
+    ;
+in
+{
+  meta.maintainers = with maintainers; [ jordycoding ];
+  options = {
+    services.leantime = {
+      enable = mkEnableOption "leantime";
+      user = mkOption {
+        type = types.str;
+        default = name;
+        description = ''
+          The user account to run leantime under
+        '';
+      };
+      group = mkOption {
+        type = types.str;
+        default = name;
+        description = ''
+          Group for the leantime user
+        '';
+      };
+      pool = {
+        name = mkOption {
+          type = types.str;
+          default = name;
+          description = ''
+            The name for the phpfpm pool used to run leantime.
+            If set to the default value the phpfpm pool is created automatically.
+            Otherwise it must be created manually.
+          '';
+        };
+        listenOwner = mkOption {
+          type = types.str;
+          default = "caddy";
+          description = ''
+            Owner of the listener user for the phpfpm pool.
+            Should usually be set tto the user of the reverse proxy.
+            Defaults to caddy
+          '';
+        };
+        listenGroup = mkOption {
+          type = types.str;
+          default = "caddy";
+          description = ''
+            Owner of the listener group for the phpfpm pool.
+            Should usually be set tto the user of the reverse proxy.
+            Defaults to caddy
+          '';
+        };
+      };
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/leantime";
+        description = ''
+          Path where leantime stores data.
+          By default the directory and its subdirectories are created automatically.
+          When changing it from the default you are responsible for creating it.
+          Note: The storage path should contain the following folder structure:
+            /storage
+            /bootstrap
+              /bootstrap/cache
+        '';
+      };
+      database = mkOption {
+        default = { };
+        description = ''
+          Database settings
+        '';
+        type = types.submodule {
+          options = {
+            createLocally = mkOption {
+              type = types.bool;
+              default = true;
+              description = ''
+                Whether a MySQL database should be created locally.
+              '';
+            };
+            host = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                The host for the MySQL database.
+              '';
+            };
+            socket = mkOption {
+              type = types.nullOr types.str;
+              description = ''
+                Socket to use for MySQL socket authentication
+              '';
+              default = "/run/mysqld/mysqld.sock";
+            };
+            user = mkOption {
+              type = types.str;
+              default = "leantime";
+              description = ''
+                User to use for MySQL
+              '';
+            };
+            name = mkOption {
+              type = types.str;
+              default = "leantime";
+              description = ''
+                The name of the MySQL database.
+              '';
+            };
+            port = mkOption {
+              type = types.nullOr types.port;
+              default = null;
+              description = ''
+                The port used by MySQL.
+              '';
+            };
+          };
+        };
+      };
+      settings = mkOption {
+        description = ''
+          Settings for Leantime. Set by environment variables.
+          Possible environment variables can be found in the projects [sample.env](https://github.com/Leantime/leantime/blob/b03f713be1c94fd081dcc0aeb11a95ffb7766522/config/sample.env),
+          and in the [laravelconfig](https://github.com/Leantime/leantime/blob/b03f713be1c94fd081dcc0aeb11a95ffb7766522/app/Core/Configuration/laravelConfig.php#L4)
+
+        '';
+        default = { };
+        type = types.submodule {
+          freeformType = types.attrsOf (
+            types.oneOf [
+              types.str
+              types.int
+              types.bool
+            ]
+          );
+          options = {
+            LEAN_OIDC_ENABLE = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Enable OIDC support
+              '';
+            };
+            LEAN_OIDC_PROVIDER_URL = mkOption {
+              type = types.str;
+              default = "";
+              description = ''
+                Url of OIDC server
+              '';
+            };
+            LEAN_OIDC_CLIENT_ID = mkOption {
+              type = types.str;
+              description = ''
+                OIDC Client id
+              '';
+              default = "";
+            };
+            LEAN_OIDC_CREATE_USER = mkOption {
+              type = types.bool;
+              description = ''
+                Automatically create user if it doesn't exist.
+                If user doesn't exist and this is set to false, logging in will fail
+              '';
+              default = false;
+            };
+            LEAN_OIDC_DEFAULT_ROLE = mkOption {
+              type = types.int;
+              description = ''
+                Default role for users created by OIDC. Default is editor.
+              '';
+              default = 20;
+            };
+            LEAN_ALLOW_TELEMETRY = mkOption {
+              type = types.bool;
+              description = ''
+                Allow telemetry
+              '';
+              default = false;
+            };
+          };
+        };
+      };
+      environmentFile = mkOption {
+        type = types.nullOr types.path;
+        description = ''
+          Environmentfile to use for phpfpm. Can be used for secrets;
+        '';
+        default = null;
+      };
+      caddyVirtualHost = mkOption {
+        type = types.nullOr types.str;
+        description = ''
+          Virtualhost to set up for caddy.
+          When set to null caddy will not be set up.
+        '';
+      };
+      package = mkPackageOption pkgs "leantime" { };
+    };
+  };
+  config = mkIf cfg.enable {
+    services.phpfpm.pools.${name} = mkIf (cfg.pool.name == name) {
+      user = cfg.user;
+      group = cfg.group;
+      phpPackage = leantimePhp;
+      settings = {
+        "listen.owner" = cfg.pool.listenOwner;
+        "listen.group" = cfg.pool.listenGroup;
+        "listen.mode" = "0600";
+        "pm" = "dynamic";
+        "pm.max_children" = 32;
+        "pm.max_requests" = 500;
+        "pm.min_spare_servers" = 2;
+        "pm.max_spare_servers" = 5;
+        "php_admin_value[error_log]" = "stderr";
+        "php_admin_flag[log_errors]" = true;
+        "php_flag[display_errors]" = true;
+        "catch_workers_output" = true;
+      }
+      // optionalAttrs (cfg.environmentFile != null) {
+        "clear_env" = false;
+      };
+      phpEnv = {
+        LEAN_DB_DATABASE = cfg.database.name;
+        LEAN_DB_USER = cfg.database.user;
+        LEAN_DB_PORT = mkIf (cfg.database.port != null) cfg.database.port;
+        LEAN_DB_HOST = mkIf (cfg.database.host != null) cfg.database.host;
+        LEAN_DB_SOCKET = mkIf (cfg.database.socket != null) cfg.database.socket;
+        LOG_LEVEL = "info";
+        APP_DATA_PATH = cfg.dataDir;
+      }
+      // attrsets.mapAttrs (
+        name: value:
+        if builtins.isBool value then (if value then "'true'" else "'false'") else toString value
+      ) filteredSettings;
+      phpOptions = ''
+        variables_order = "EGPCS"
+      '';
+    };
+
+    systemd.services."phpfpm-${cfg.pool.name}".serviceConfig.EnvironmentFile = mkIf (
+      cfg.pool.name == name && cfg.environmentFile != null
+    ) cfg.environmentFile;
+
+    systemd.tmpfiles.rules = mkIf (cfg.dataDir == "/var/lib/leantime") [
+      "d /var/lib/leantime 0770 ${cfg.user} ${cfg.group} - -"
+      "d /var/lib/leantime/storage 0770 ${cfg.user} ${cfg.group} - -"
+      "d /var/lib/leantime/bootstrap 0770 ${cfg.user} ${cfg.group} - -"
+      "d /var/lib/leantime/bootstrap/cache 0770 ${cfg.user} ${cfg.group} - -"
+      "d /var/lib/leantime/userfiles 0770 ${cfg.user} ${cfg.group} - -"
+      "d /var/lib/leantime/publicfiles 0770 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    services.mysql = mkIf (cfg.database.createLocally) {
+      enable = true;
+      package = pkgs.mariadb;
+      ensureUsers = [
+        {
+          name = "leantime";
+          ensurePermissions = {
+            "leantime.*" = "ALL PRIVILEGES";
+          };
+        }
+      ];
+      ensureDatabases = [ "leantime" ];
+    };
+
+    services.caddy = mkIf (cfg.caddyVirtualHost != null) {
+      enable = true;
+      virtualHosts.${cfg.caddyVirtualHost}.extraConfig = ''
+        header {
+           X-Frame-Options "DENY"
+           X-XSS-Protection "1; mode=block; report=/xss-report"
+           X-Content-Type-Options "nosniff"
+           Referrer-Policy "no-referrer-when-downgrade"
+           Content-Security-Policy "default-src 'self' http: https: data: blob: 'unsafe-inline'"
+           Strict-Transport-Security "max-age=31536000; includeSubDomains"
+        }
+        root * ${cfg.package}/share/php/leantime/public
+        try_files {path} {path}/ /index.php?{query}
+        php_fastcgi unix//run/phpfpm/${cfg.pool.name}.sock
+        encode gzip
+        file_server
+      '';
+    };
+
+    users.users.leantime = mkIf (cfg.user == name) {
+      description = "leantime service user";
+      isSystemUser = true;
+      inherit (cfg) group;
+    };
+    users.groups.leantime = mkIf (cfg.group == name) { };
+  };
+}
