From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/dolibarr: stylistic, remove a mkMerge layer
Date: Mon, 06 Oct 2025 15:39:17 +0000
Message-ID: <449173.patch.9427b8aeda42@nixpkgs.nixlore.dev>
In-Reply-To: <449173@nixpkgs.nixlore.dev>
References: <449173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449173/commits/9427b8aeda4276cc36aad2e2b9b9076f912eb042
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removes a level of indentation & might even evaluate faster
---
 nixos/modules/services/web-apps/dolibarr.nix | 426 +++++++++----------
 1 file changed, 212 insertions(+), 214 deletions(-)

diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 8bdd277117a6..0a669ccad2a7 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -300,242 +300,240 @@ in
   };
 
   # implementation
-  config = mkIf cfg.enable (mkMerge [
-    {
+  config = mkIf cfg.enable {
 
-      assertions = [
+    assertions = [
+      {
+        assertion = cfg.database.createLocally -> cfg.database.user == cfg.user;
+        message = "services.dolibarr.database.user must match services.dolibarr.user if the database is to be automatically provisioned";
+      }
+      (
+        let
+          webServers = [
+            "h2o"
+            "nginx"
+          ];
+          checkConfigs = lib.concatMapStringsSep ", " (ws: "services.dolibarr.${ws}") webServers;
+        in
         {
-          assertion = cfg.database.createLocally -> cfg.database.user == cfg.user;
-          message = "services.dolibarr.database.user must match services.dolibarr.user if the database is to be automatically provisioned";
+          assertion = builtins.length (lib.lists.filter (ws: cfg.${ws} != null) webServers) <= 1;
+          message = ''
+            At most 1 web server virtual host configuration should be enabled
+            for Dolibarr at a time. Check ${checkConfigs}.
+          '';
         }
-        (
-          let
-            webServers = [
-              "h2o"
-              "nginx"
-            ];
-            checkConfigs = lib.concatMapStringsSep ", " (ws: "services.dolibarr.${ws}") webServers;
-          in
-          {
-            assertion = builtins.length (lib.lists.filter (ws: cfg.${ws} != null) webServers) <= 1;
-            message = ''
-              At most 1 web server virtual host configuration should be enabled
-              for Dolibarr at a time. Check ${checkConfigs}.
-            '';
-          }
-        )
-      ];
+      )
+    ];
+
+    services.dolibarr.settings = {
+      dolibarr_main_url_root = "https://${cfg.domain}";
+      dolibarr_main_document_root = "${package}/htdocs";
+      dolibarr_main_url_root_alt = "/custom";
+      dolibarr_main_data_root = "${cfg.stateDir}/documents";
+
+      dolibarr_main_db_host = cfg.database.host;
+      dolibarr_main_db_port = toString dbPort;
+      dolibarr_main_db_name = cfg.database.name;
+      dolibarr_main_db_prefix = "llx_";
+      dolibarr_main_db_user = cfg.database.user;
+      dolibarr_main_db_pass = mkIf (cfg.database.passwordFile != null) ''
+        file_get_contents("${cfg.database.passwordFile}")
+      '';
+      dolibarr_main_db_type =
+        {
+          "mysql" = "mysqli";
+          "postgresql" = "pgsql";
+        }
+        .${cfg.database.type};
+      dolibarr_main_db_character_set = mkDefault "utf8";
+      dolibarr_main_db_collation = mkDefault "utf8_unicode_ci";
 
-      services.dolibarr.settings = {
-        dolibarr_main_url_root = "https://${cfg.domain}";
-        dolibarr_main_document_root = "${package}/htdocs";
-        dolibarr_main_url_root_alt = "/custom";
-        dolibarr_main_data_root = "${cfg.stateDir}/documents";
-
-        dolibarr_main_db_host = cfg.database.host;
-        dolibarr_main_db_port = toString dbPort;
-        dolibarr_main_db_name = cfg.database.name;
-        dolibarr_main_db_prefix = "llx_";
-        dolibarr_main_db_user = cfg.database.user;
-        dolibarr_main_db_pass = mkIf (cfg.database.passwordFile != null) ''
-          file_get_contents("${cfg.database.passwordFile}")
-        '';
-        dolibarr_main_db_type =
-          {
-            "mysql" = "mysqli";
-            "postgresql" = "pgsql";
-          }
-          .${cfg.database.type};
-        dolibarr_main_db_character_set = mkDefault "utf8";
-        dolibarr_main_db_collation = mkDefault "utf8_unicode_ci";
-
-        # Authentication settings
-        dolibarr_main_authentication = mkDefault "dolibarr";
-
-        # Security settings
-        dolibarr_main_prod = true;
-        dolibarr_main_force_https = forcedTLS;
-        dolibarr_main_restrict_os_commands =
-          {
-            "mysql" = "${pkgs.mariadb}/bin/mysqldump, ${pkgs.mariadb}/bin/mysql";
-            "postgresql" =
-              let
-                pkg = config.services.postgresql.package;
-              in
-              "${pkg}/bin/pg_dump, ${pkg}/bin/psql";
-          }
-          .${cfg.database.type};
-        dolibarr_nocsrfcheck = false;
-        dolibarr_main_instance_unique_id = ''
-          file_get_contents("${cfg.stateDir}/dolibarr_main_instance_unique_id")
-        '';
-        dolibarr_mailing_limit_sendbyweb = false;
-      };
+      # Authentication settings
+      dolibarr_main_authentication = mkDefault "dolibarr";
 
-      systemd.tmpfiles.rules = [
-        "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group}"
-        "d '${cfg.stateDir}/documents' 0750 ${cfg.user} ${cfg.group}"
-        "f '${cfg.stateDir}/conf.php' 0660 ${cfg.user} ${cfg.group}"
-        "L '${cfg.stateDir}/install.forced.php' - ${cfg.user} ${cfg.group} - ${mkConfigFile "install.forced.php" install}"
-      ];
+      # Security settings
+      dolibarr_main_prod = true;
+      dolibarr_main_force_https = forcedTLS;
+      dolibarr_main_restrict_os_commands =
+        {
+          "mysql" = "${pkgs.mariadb}/bin/mysqldump, ${pkgs.mariadb}/bin/mysql";
+          "postgresql" =
+            let
+              pkg = config.services.postgresql.package;
+            in
+            "${pkg}/bin/pg_dump, ${pkg}/bin/psql";
+        }
+        .${cfg.database.type};
+      dolibarr_nocsrfcheck = false;
+      dolibarr_main_instance_unique_id = ''
+        file_get_contents("${cfg.stateDir}/dolibarr_main_instance_unique_id")
+      '';
+      dolibarr_mailing_limit_sendbyweb = false;
+    };
 
-      services.mysql = mkIf (cfg.database.createLocally && cfg.database.type == "mysql") {
-        enable = mkDefault true;
-        package = mkDefault pkgs.mariadb;
-        ensureDatabases = [ cfg.database.name ];
-        ensureUsers = [
-          {
-            name = cfg.database.user;
-            ensurePermissions = {
-              "${cfg.database.name}.*" = "ALL PRIVILEGES";
-            };
-          }
-        ];
-      };
+    systemd.tmpfiles.rules = [
+      "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group}"
+      "d '${cfg.stateDir}/documents' 0750 ${cfg.user} ${cfg.group}"
+      "f '${cfg.stateDir}/conf.php' 0660 ${cfg.user} ${cfg.group}"
+      "L '${cfg.stateDir}/install.forced.php' - ${cfg.user} ${cfg.group} - ${mkConfigFile "install.forced.php" install}"
+    ];
+
+    services.mysql = mkIf (cfg.database.createLocally && cfg.database.type == "mysql") {
+      enable = mkDefault true;
+      package = mkDefault pkgs.mariadb;
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensurePermissions = {
+            "${cfg.database.name}.*" = "ALL PRIVILEGES";
+          };
+        }
+      ];
+    };
 
-      services.postgresql = mkIf (cfg.database.createLocally && cfg.database.type == "postgresql") {
-        enable = mkDefault true;
-        ensureDatabases = [ cfg.database.name ];
-        ensureUsers = [
-          {
-            name = cfg.database.user;
-            ensureDBOwnership = true;
-          }
-        ];
-        authentication = ''
-          host ${cfg.database.name} ${cfg.database.user} localhost trust
-        '';
-      };
+    services.postgresql = mkIf (cfg.database.createLocally && cfg.database.type == "postgresql") {
+      enable = mkDefault true;
+      ensureDatabases = [ cfg.database.name ];
+      ensureUsers = [
+        {
+          name = cfg.database.user;
+          ensureDBOwnership = true;
+        }
+      ];
+      authentication = ''
+        host ${cfg.database.name} ${cfg.database.user} localhost trust
+      '';
+    };
 
-      services.h2o = mkIf (cfg.h2o != null) {
-        enable = true;
-        hosts."${cfg.domain}" = mkMerge [
-          {
-            settings = {
-              paths = {
-                "/" = {
-                  "file.dir" = "${package}/htdocs";
-                  "file.index" = [
-                    "index.php"
-                    "index.html"
-                  ];
-                  redirect = {
-                    url = "/index.php/";
-                    internal = "YES";
-                    status = 307;
-                  };
-                };
-              };
-              "file.custom-handler" = {
-                extension = [ ".php" ];
-                "fastcgi.document_root" = "${package}/htdocs";
-                "fastcgi.connect" = {
-                  port = config.services.phpfpm.pools.dolibarr.socket;
-                  type = "unix";
+    services.h2o = mkIf (cfg.h2o != null) {
+      enable = true;
+      hosts."${cfg.domain}" = mkMerge [
+        {
+          settings = {
+            paths = {
+              "/" = {
+                "file.dir" = "${package}/htdocs";
+                "file.index" = [
+                  "index.php"
+                  "index.html"
+                ];
+                redirect = {
+                  url = "/index.php/";
+                  internal = "YES";
+                  status = 307;
                 };
               };
             };
-          }
-          cfg.h2o
-        ];
-      };
-
-      services.nginx.enable = mkIf (cfg.nginx != null) true;
-      services.nginx.virtualHosts."${cfg.domain}" = mkIf (cfg.nginx != null) (
-        lib.mkMerge [
-          cfg.nginx
-          {
-            root = lib.mkForce "${package}/htdocs";
-            locations."/".index = "index.php";
-            locations."~ [^/]\\.php(/|$)" = {
-              extraConfig = ''
-                fastcgi_split_path_info ^(.+?\.php)(/.*)$;
-                fastcgi_pass unix:${config.services.phpfpm.pools.dolibarr.socket};
-              '';
+            "file.custom-handler" = {
+              extension = [ ".php" ];
+              "fastcgi.document_root" = "${package}/htdocs";
+              "fastcgi.connect" = {
+                port = config.services.phpfpm.pools.dolibarr.socket;
+                type = "unix";
+              };
             };
-          }
-        ]
-      );
-
-      systemd.services."phpfpm-dolibarr" = {
-        wantedBy = lib.optional (webServerService != null) webServerService;
-        before = lib.optional (webServerService != null) webServerService;
-        after = lib.optional cfg.database.createLocally dbUnit;
-        requires = lib.optional cfg.database.createLocally dbUnit;
-      };
-
-      services.phpfpm.pools.dolibarr = {
-        inherit (cfg) user group;
-        phpPackage = pkgs.php83.buildEnv {
-          extensions = { enabled, all }: enabled ++ [ all.calendar ];
-          # recommended by Dolibarr web application
-          extraConfig = ''
-            session.use_strict_mode = 1
-            session.cookie_samesite = "Lax"
-            ; open_basedir = "${package}/htdocs, ${cfg.stateDir}"
-            allow_url_fopen = 0
-            disable_functions = "pcntl_alarm, pcntl_fork, pcntl_waitpid, pcntl_wait, pcntl_wifexited, pcntl_wifstopped, pcntl_wifsignaled, pcntl_wifcontinued, pcntl_wexitstatus, pcntl_wtermsig, pcntl_wstopsig, pcntl_signal, pcntl_signal_get_handler, pcntl_signal_dispatch, pcntl_get_last_error, pcntl_strerror, pcntl_sigprocmask, pcntl_sigwaitinfo, pcntl_sigtimedwait, pcntl_exec, pcntl_getpriority, pcntl_setpriority, pcntl_async_signals"
-          '';
-        };
+          };
+        }
+        cfg.h2o
+      ];
+    };
 
-        settings = {
-          "listen.mode" = "0660";
-          "listen.owner" = socketOwner;
-          "listen.group" = cfg.group;
+    services.nginx.enable = mkIf (cfg.nginx != null) true;
+    services.nginx.virtualHosts."${cfg.domain}" = mkIf (cfg.nginx != null) (
+      lib.mkMerge [
+        cfg.nginx
+        {
+          root = lib.mkForce "${package}/htdocs";
+          locations."/".index = "index.php";
+          locations."~ [^/]\\.php(/|$)" = {
+            extraConfig = ''
+              fastcgi_split_path_info ^(.+?\.php)(/.*)$;
+              fastcgi_pass unix:${config.services.phpfpm.pools.dolibarr.socket};
+            '';
+          };
         }
-        // cfg.poolConfig;
+      ]
+    );
+
+    systemd.services."phpfpm-dolibarr" = {
+      wantedBy = lib.optional (webServerService != null) webServerService;
+      before = lib.optional (webServerService != null) webServerService;
+      after = lib.optional cfg.database.createLocally dbUnit;
+      requires = lib.optional cfg.database.createLocally dbUnit;
+    };
+
+    services.phpfpm.pools.dolibarr = {
+      inherit (cfg) user group;
+      phpPackage = pkgs.php83.buildEnv {
+        extensions = { enabled, all }: enabled ++ [ all.calendar ];
+        # recommended by Dolibarr web application
+        extraConfig = ''
+          session.use_strict_mode = 1
+          session.cookie_samesite = "Lax"
+          ; open_basedir = "${package}/htdocs, ${cfg.stateDir}"
+          allow_url_fopen = 0
+          disable_functions = "pcntl_alarm, pcntl_fork, pcntl_waitpid, pcntl_wait, pcntl_wifexited, pcntl_wifstopped, pcntl_wifsignaled, pcntl_wifcontinued, pcntl_wexitstatus, pcntl_wtermsig, pcntl_wstopsig, pcntl_signal, pcntl_signal_get_handler, pcntl_signal_dispatch, pcntl_get_last_error, pcntl_strerror, pcntl_sigprocmask, pcntl_sigwaitinfo, pcntl_sigtimedwait, pcntl_exec, pcntl_getpriority, pcntl_setpriority, pcntl_async_signals"
+        '';
       };
 
-      # There are several challenges with Dolibarr and NixOS which we can address here
-      # - the Dolibarr installer cannot be entirely automated, though it can partially be by including a file called install.forced.php
-      # - the Dolibarr installer requires write access to its config file during installation, though not afterwards
-      # - the Dolibarr config file generally holds secrets generated by the installer, though the config file is a PHP file so we can read and write these secrets from an external file
-      systemd.services.dolibarr-config = {
-        description = "dolibarr configuration file management via NixOS";
-        wantedBy = [ "multi-user.target" ];
-        after = lib.optional cfg.database.createLocally dbUnit;
-
-        script =
-          let
-            php = lib.getExe config.services.phpfpm.pools.dolibarr.phpPackage;
-          in
-          ''
-            # extract the 'main instance unique id' secret that the dolibarr installer generated for us, store it in a file for use by our own NixOS generated configuration file
-            ${php} -r "include '${cfg.stateDir}/conf.php'; file_put_contents('${cfg.stateDir}/dolibarr_main_instance_unique_id', \$dolibarr_main_instance_unique_id);"
+      settings = {
+        "listen.mode" = "0660";
+        "listen.owner" = socketOwner;
+        "listen.group" = cfg.group;
+      }
+      // cfg.poolConfig;
+    };
 
-            # replace configuration file generated by installer with the NixOS generated configuration file
-            install -m 440 ${mkConfigFile "conf.php" cfg.settings} '${cfg.stateDir}/conf.php'
-          '';
+    # There are several challenges with Dolibarr and NixOS which we can address here
+    # - the Dolibarr installer cannot be entirely automated, though it can partially be by including a file called install.forced.php
+    # - the Dolibarr installer requires write access to its config file during installation, though not afterwards
+    # - the Dolibarr config file generally holds secrets generated by the installer, though the config file is a PHP file so we can read and write these secrets from an external file
+    systemd.services.dolibarr-config = {
+      description = "dolibarr configuration file management via NixOS";
+      wantedBy = [ "multi-user.target" ];
+      after = lib.optional cfg.database.createLocally dbUnit;
+
+      script =
+        let
+          php = lib.getExe config.services.phpfpm.pools.dolibarr.phpPackage;
+        in
+        ''
+          # extract the 'main instance unique id' secret that the dolibarr installer generated for us, store it in a file for use by our own NixOS generated configuration file
+          ${php} -r "include '${cfg.stateDir}/conf.php'; file_put_contents('${cfg.stateDir}/dolibarr_main_instance_unique_id', \$dolibarr_main_instance_unique_id);"
+
+          # replace configuration file generated by installer with the NixOS generated configuration file
+          install -m 440 ${mkConfigFile "conf.php" cfg.settings} '${cfg.stateDir}/conf.php'
+        '';
 
-        serviceConfig = {
-          Type = "oneshot";
-          User = cfg.user;
-          Group = cfg.group;
-          RemainAfterExit = "yes";
-        };
+      serviceConfig = {
+        Type = "oneshot";
+        User = cfg.user;
+        Group = cfg.group;
+        RemainAfterExit = "yes";
+      };
 
-        unitConfig = {
-          ConditionFileNotEmpty = "${cfg.stateDir}/conf.php";
-        };
+      unitConfig = {
+        ConditionFileNotEmpty = "${cfg.stateDir}/conf.php";
       };
+    };
 
+    users = {
       users = {
-        users = {
-          dolibarr = mkIf (cfg.user == "dolibarr") {
-            isSystemUser = true;
-            group = cfg.group;
-          };
-        }
-        // lib.optionalAttrs (cfg.h2o != null) {
-          "${config.services.h2o.user}".extraGroups = [ cfg.group ];
-        }
-        // lib.optionalAttrs (cfg.nginx != null) {
-          "${config.services.nginx.user}".extraGroups = [ cfg.group ];
-        };
-        groups = optionalAttrs (cfg.group == "dolibarr") {
-          dolibarr = { };
+        dolibarr = mkIf (cfg.user == "dolibarr") {
+          isSystemUser = true;
+          group = cfg.group;
         };
+      }
+      // lib.optionalAttrs (cfg.h2o != null) {
+        "${config.services.h2o.user}".extraGroups = [ cfg.group ];
+      }
+      // lib.optionalAttrs (cfg.nginx != null) {
+        "${config.services.nginx.user}".extraGroups = [ cfg.group ];
       };
-    }
-  ]);
+      groups = optionalAttrs (cfg.group == "dolibarr") {
+        dolibarr = { };
+      };
+    };
+  };
 }
