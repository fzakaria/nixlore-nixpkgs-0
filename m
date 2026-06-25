From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/crowdsec: refactor
Date: Thu, 25 Jun 2026 16:02:30 +0000
Message-ID: <535319.patch.00a417135df1@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319/commits/00a417135df1e380ccb21b1ce57db791eb6bf6e0
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the whole module has been rewritten due to several bug reports in the module
which weren't easy to fix nicely.
---
 .../security/crowdsec-firewall-bouncer.nix    |  297 ++--
 nixos/modules/services/security/crowdsec.nix  | 1369 +++++++++--------
 2 files changed, 857 insertions(+), 809 deletions(-)

diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
index ef18582a86e9..5223fc39df38 100644
--- a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
+++ b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
@@ -7,6 +7,8 @@
 let
   cfg = config.services.crowdsec-firewall-bouncer;
   format = pkgs.formats.yaml { };
+
+  cfg-crowdsec = config.services.crowdsec;
 in
 {
   options.services.crowdsec-firewall-bouncer =
@@ -90,8 +92,8 @@ in
               type = types.str;
               description = "URL of the local API.";
               example = "http://127.0.0.1:8080";
-              default = "http://${config.services.crowdsec.settings.general.api.server.listen_uri}";
-              defaultText = lib.literalExpression ''http://$\{config.services.crowdsec.settings.general.api.server.listen_uri}'';
+              default = "http://${config.services.crowdsec.settings.config.api.server.listen_uri}";
+              defaultText = lib.literalExpression ''http://$\{config.services.crowdsec.settings.config.api.server.listen_uri}'';
             };
             api_key = mkOption {
               type = types.nullOr types.str;
@@ -155,6 +157,7 @@ in
       update_frequency = lib.mkDefault "10s";
       log_mode = lib.mkDefault "stdout";
       log_level = lib.mkDefault "info";
+      log_dir = lib.mkDefault "/var/log/crowdsec-firewall-bouncer";
 
       # iptables-specific config
       blacklists_ipv4 = lib.mkDefault "crowdsec-blacklists";
@@ -220,135 +223,70 @@ in
           };
     };
 
-    systemd.services =
-      let
-        apiKeyFile = "/var/lib/crowdsec-firewall-bouncer-register/api-key.cred";
-      in
-      {
-        crowdsec-firewall-bouncer-register = lib.mkIf cfg.registerBouncer.enable rec {
-          description = "Register the CrowdSec Firewall Bouncer to the local CrowdSec service";
-          wantedBy = [ "multi-user.target" ];
-          after = [ "crowdsec.service" ];
-          wants = after;
-          script = ''
-            cscli=${lib.getExe' config.services.crowdsec.package "cscli"}
-            if $cscli bouncers list --output json | ${lib.getExe pkgs.jq} -e -- ${lib.escapeShellArg "any(.[]; .name == \"${cfg.registerBouncer.bouncerName}\")"} >/dev/null; then
-              # Bouncer already registered. Verify the API key is still present
-              if [ ! -f ${apiKeyFile} ]; then
-                echo "Bouncer registered but API key is not present"
-                exit 1
+    systemd = {
+
+      tmpfiles.settings."10-crowdsec-firewall-bouncer" = {
+        "/var/lib/crowdsec-firewall-bouncer-register".d = {
+          user = cfg-crowdsec.user;
+          group = cfg-crowdsec.user;
+        };
+      };
+
+      services =
+        let
+          apiKeyFile = "/var/lib/crowdsec-firewall-bouncer-register/api-key.cred";
+        in
+        {
+          crowdsec-firewall-bouncer-register = lib.mkIf cfg.registerBouncer.enable rec {
+            description = "Register the CrowdSec Firewall Bouncer to the local CrowdSec service";
+            wantedBy = [ "multi-user.target" ];
+            after = [ "crowdsec.service" ];
+            wants = after;
+            path = [ config.services.crowdsec.package ];
+            script = ''
+              echo "Checking bouncer registration..."
+              if cscli bouncers list --output json | ${lib.getExe pkgs.jq} -e -- ${lib.escapeShellArg "any(.[]; .name == \"${cfg.registerBouncer.bouncerName}\")"} >/dev/null; then
+                echo "Bouncer already registered. Verify the API key is still present"
+                if [ ! -f ${apiKeyFile} ]; then
+                  echo "Bouncer registered but API key is not present"
+                  echo "Unregistering bouncer..."
+                  cscli bouncers delete ${cfg.registerBouncer.bouncerName} || true
+                else
+                  echo "API key file exists, nothing to do"
+                  exit 0
+                fi
+              else
+                echo "Bouncer not registered"
+                echo "Remove any previously saved API key"
+                rm -f '${apiKeyFile}'
               fi
-            else
-              # Bouncer not registered
-              # Remove any previously saved API key
-              rm -f '${apiKeyFile}'
-              # Register the bouncer and save the new API key
-              if ! $cscli bouncers add --output raw -- ${lib.escapeShellArg cfg.registerBouncer.bouncerName} >${apiKeyFile}; then
-                # Failed to register the bouncer
-                rm ${apiKeyFile}
+
+              echo "Register the bouncer and save the new API key"
+              if ! cscli bouncers add --output raw -- ${lib.escapeShellArg cfg.registerBouncer.bouncerName} > ${apiKeyFile} 2>&1; then
+                echo "Failed to register the bouncer"
+                cat ${apiKeyFile} || true  # Show error message
+                rm -f ${apiKeyFile}
                 exit 1
               fi
-            fi
-          '';
-          serviceConfig = {
-            Type = "oneshot";
-
-            # Run as crowdsec user to be able to use cscli
-            User = config.services.crowdsec.user;
-            Group = config.services.crowdsec.group;
-
-            StateDirectory = "crowdsec-firewall-bouncer-register crowdsec";
-
-            DynamicUser = true;
-            LockPersonality = true;
-            PrivateDevices = true;
-            ProcSubset = "pid";
-            ProtectClock = true;
-            ProtectControlGroups = true;
-            ProtectHome = true;
-            ProtectHostname = true;
-            ProtectKernelLogs = true;
-            ProtectKernelModules = true;
-            ProtectKernelTunables = true;
-            ProtectProc = "invisible";
-            RestrictNamespaces = true;
-            RestrictRealtime = true;
-            SystemCallArchitectures = "native";
-
-            RestrictAddressFamilies = "none";
-            CapabilityBoundingSet = [ "" ];
-            SystemCallFilter = [
-              "@system-service"
-              "~@privileged"
-              "~@resources"
-            ];
-            UMask = "0077";
-          };
-        };
 
-        crowdsec-firewall-bouncer =
-          let
-            runtime-dir-name = "crowdsec-firewall-bouncer";
-            final-config-file = "/run/${runtime-dir-name}/config.yaml";
-            generateConfig = pkgs.writeShellScript "crowdsec-firewall-bouncer-config" ''
-              set -euo pipefail
-              umask 077
+              chmod 0440 ${apiKeyFile} || true
+              echo "Successfully registered bouncer and saved API key"
 
-              # Copy the template to the final location
-              cp ${format.generate "crowdsec-firewall-bouncer-config-template.yml" cfg.settings} ${final-config-file}
-              chmod 0600 ${final-config-file}
-
-              # Replace the api_key placeholder with the secret
-              ${lib.getExe pkgs.replace-secret} '@API_KEY_FILE@' "$CREDENTIALS_DIRECTORY/API_KEY_FILE" ${final-config-file}
+              cscli bouncers list
             '';
+            serviceConfig = {
+              Type = "oneshot";
 
-            isIptables = (cfg.settings.mode == "iptables") || (cfg.settings.mode == "ipset");
-            isNftables = cfg.settings.mode == "nftables";
-          in
-          rec {
-            description = "CrowdSec Firewall Bouncer";
-            wantedBy = [ "multi-user.target" ];
-            partOf = lib.optional isNftables "nftables.service" ++ lib.optional isIptables "firewall.service";
-            after =
-              lib.optional isNftables "nftables.service"
-              ++ lib.optional isIptables "firewall.service"
-              ++ lib.optional config.services.crowdsec.enable "crowdsec.service";
-            wants = after;
-            requires = lib.optional cfg.registerBouncer.enable "crowdsec-firewall-bouncer-register.service";
-
-            # When using iptables/ipset modes, the bouncer calls external binaries so they must be added to the path.
-            # For nftables mode, it does not depend on external binaries.
-            path = lib.optionals isIptables [
-              pkgs.iptables
-              pkgs.ipset
-            ];
-
-            serviceConfig = rec {
-              Type = "notify";
-              ExecStartPre = [
-                generateConfig
-                "${lib.getExe cfg.package} -c ${final-config-file} -t"
-              ];
-              ExecStart = [
-                "${lib.getExe cfg.package} -c ${final-config-file}"
-              ];
-
-              # Same as upstream
-              LimitNOFILE = 65536;
-              KillMode = "mixed";
+              # Run as crowdsec user to be able to use cscli
+              User = config.services.crowdsec.user;
+              Group = config.services.crowdsec.group;
 
-              # Load the api_key secret to be able to use it when generating the final config
-              LoadCredential =
-                if (cfg.registerBouncer.enable) then
-                  "API_KEY_FILE:${apiKeyFile}"
-                else if (cfg.secrets.apiKeyPath != null) then
-                  "API_KEY_FILE:${cfg.secrets.apiKeyPath}"
-                else
-                  null;
+              ReadWritePaths = [
+                "/var/lib/crowdsec"
+                "/var/lib/crowdsec-firewall-bouncer-register"
+              ];
 
               DynamicUser = true;
-              RuntimeDirectory = runtime-dir-name;
-
               LockPersonality = true;
               PrivateDevices = true;
               ProcSubset = "pid";
@@ -364,18 +302,8 @@ in
               RestrictRealtime = true;
               SystemCallArchitectures = "native";
 
-              RestrictAddressFamilies = [
-                "AF_NETLINK"
-                "AF_UNIX"
-                "AF_INET"
-                "AF_INET6"
-              ];
-              AmbientCapabilities = [
-                # Needed to be able to manipulate the rulesets
-                "CAP_NET_ADMIN"
-              ]
-              ++ lib.optional ((cfg.settings.mode == "iptables") || (cfg.settings.mode == "ipset")) "CAP_NET_RAW";
-              CapabilityBoundingSet = AmbientCapabilities;
+              RestrictAddressFamilies = "none";
+              CapabilityBoundingSet = [ "" ];
               SystemCallFilter = [
                 "@system-service"
                 "~@privileged"
@@ -384,7 +312,108 @@ in
               UMask = "0077";
             };
           };
-      };
+
+          crowdsec-firewall-bouncer =
+            let
+              runtime-dir-name = "crowdsec-firewall-bouncer";
+              final-config-file = "/run/${runtime-dir-name}/config.yaml";
+              generateConfig = pkgs.writeShellScript "crowdsec-firewall-bouncer-config" ''
+                set -euo pipefail
+                umask 077
+
+                # Copy the template to the final location
+                cp ${format.generate "crowdsec-firewall-bouncer-config-template.yml" cfg.settings} ${final-config-file}
+                chmod 0600 ${final-config-file}
+
+                # Replace the api_key placeholder with the secret
+                ${lib.getExe pkgs.replace-secret} '@API_KEY_FILE@' "$CREDENTIALS_DIRECTORY/API_KEY_FILE" ${final-config-file}
+              '';
+
+              isIptables = (cfg.settings.mode == "iptables") || (cfg.settings.mode == "ipset");
+              isNftables = cfg.settings.mode == "nftables";
+            in
+            rec {
+              description = "CrowdSec Firewall Bouncer";
+              wantedBy = [ "multi-user.target" ];
+              partOf = lib.optional isNftables "nftables.service" ++ lib.optional isIptables "firewall.service";
+              after =
+                lib.optional isNftables "nftables.service"
+                ++ lib.optional isIptables "firewall.service"
+                ++ lib.optional config.services.crowdsec.enable "crowdsec.service"
+                ++ lib.optional cfg.registerBouncer.enable "crowdsec-firewall-bouncer-register.service";
+              wants = after;
+              requires = lib.optional cfg.registerBouncer.enable "crowdsec-firewall-bouncer-register.service";
+
+              # When using iptables/ipset modes, the bouncer calls external binaries so they must be added to the path.
+              # For nftables mode, it does not depend on external binaries.
+              path = lib.optionals isIptables [
+                pkgs.iptables
+                pkgs.ipset
+              ];
+
+              serviceConfig = rec {
+                Type = "notify";
+                ExecStartPre = [
+                  generateConfig
+                  "${lib.getExe cfg.package} -c ${final-config-file} -t"
+                ];
+                ExecStart = [
+                  "${lib.getExe cfg.package} -c ${final-config-file}"
+                ];
+
+                # Same as upstream
+                LimitNOFILE = 65536;
+                KillMode = "mixed";
+
+                # Load the api_key secret to be able to use it when generating the final config
+                LoadCredential =
+                  if (cfg.registerBouncer.enable) then
+                    "API_KEY_FILE:${apiKeyFile}"
+                  else if (cfg.secrets.apiKeyPath != null) then
+                    "API_KEY_FILE:${cfg.secrets.apiKeyPath}"
+                  else
+                    null;
+
+                DynamicUser = true;
+                RuntimeDirectory = runtime-dir-name;
+
+                LockPersonality = true;
+                PrivateDevices = true;
+                ProcSubset = "pid";
+                ProtectClock = true;
+                ProtectControlGroups = true;
+                ProtectHome = true;
+                ProtectHostname = true;
+                ProtectKernelLogs = true;
+                ProtectKernelModules = true;
+                ProtectKernelTunables = true;
+                ProtectProc = "invisible";
+                RestrictNamespaces = true;
+                RestrictRealtime = true;
+                SystemCallArchitectures = "native";
+
+                RestrictAddressFamilies = [
+                  "AF_NETLINK"
+                  "AF_UNIX"
+                  "AF_INET"
+                  "AF_INET6"
+                ];
+                AmbientCapabilities = [
+                  # Needed to be able to manipulate the rulesets
+                  "CAP_NET_ADMIN"
+                ]
+                ++ lib.optional ((cfg.settings.mode == "iptables") || (cfg.settings.mode == "ipset")) "CAP_NET_RAW";
+                CapabilityBoundingSet = AmbientCapabilities;
+                SystemCallFilter = [
+                  "@system-service"
+                  "~@privileged"
+                  "~@resources"
+                ];
+                UMask = "0077";
+              };
+            };
+        };
+    };
   };
 
   meta = {
diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 28550c464863..ca91e49880f7 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -5,26 +5,56 @@
   ...
 }:
 let
+  cfg = config.services.crowdsec;
+  yaml = pkgs.formats.yaml { };
+  config_paths = cfg.settings.config.config_paths;
 
-  format = pkgs.formats.yaml { };
-
-  rootDir = "/var/lib/crowdsec";
-  stateDir = "${rootDir}/state";
-  confDir = "/etc/crowdsec/";
-  hubDir = "${stateDir}/hub/";
-  notificationsDir = "${confDir}/notifications/";
-  pluginDir = "${confDir}/plugins/";
-  parsersDir = "${confDir}/parsers/";
-  localPostOverflowsDir = "${confDir}/postoverflows/";
-  localPostOverflowsS01WhitelistDir = "${localPostOverflowsDir}/s01-whitelist/";
-  localScenariosDir = "${confDir}/scenarios/";
-  localParsersS00RawDir = "${parsersDir}/s00-raw/";
-  localParsersS01ParseDir = "${parsersDir}/s01-parse/";
-  localParsersS02EnrichDir = "${parsersDir}/s02-enrich/";
-  localContextsDir = "${confDir}/contexts/";
-
+  # Reason:
+  # https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3955091336
+  secret_path = lib.types.either lib.types.path lib.types.nonEmptyStr;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "crowdsec"
+      "localConfig"
+    ] "Please move options to `services.crowdsec.settings`.")
+
+    (lib.mkChangedOptionModule
+      [ "services" "crowdsec" "enrollKeyFile" ]
+      [ "services" "crowdsec" "settings" "console" "enrollKeyFile" ]
+      (config: config.services.crowdsec.enrollKeyFile)
+    )
+
+    (lib.mkChangedOptionModule
+      [ "services" "crowdsec" "settings" "capi" "credentialsFile" ]
+      [
+        "services"
+        "crowdsec"
+        "settings"
+        "config"
+        "api"
+        "server"
+        "online_client"
+        "credentials_path"
+      ]
+      (config: config.services.crowdsec.settings.capi.credentialsFile)
+    )
+    (lib.mkChangedOptionModule
+      [ "services" "crowdsec" "settings" "lapi" "credentialsFile" ]
+      [
+        "services"
+        "crowdsec"
+        "settings"
+        "config"
+        "api"
+        "client"
+        "credentials_path"
+      ]
+      (config: config.services.crowdsec.settings.lapi.credentialsFile)
+    )
+  ];
 
   options.services.crowdsec = {
     enable = lib.mkEnableOption "CrowdSec Security Engine";
@@ -33,15 +63,6 @@ in
 
     autoUpdateService = lib.mkEnableOption "if `true` `cscli hub update` will be executed daily. See `https://docs.crowdsec.net/docs/cscli/cscli_hub_update/` for more information";
 
-    openFirewall = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      example = true;
-      description = ''
-        Whether to automatically open firewall ports for `crowdsec`.
-      '';
-    };
-
     user = lib.mkOption {
       type = lib.types.str;
       description = "The user to run crowdsec as";
@@ -54,6 +75,16 @@ in
       default = "crowdsec";
     };
 
+    extraGroups = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      description = ''
+        List of additional groups that are assigned to the crowdsec user.
+
+        The main usecase for this is to allow reading group readable log files.
+      '';
+      defaultText = lib.literalExpression ''[ "systemd-journal" ]'';
+    };
+
     name = lib.mkOption {
       type = lib.types.str;
       description = ''
@@ -63,18 +94,287 @@ in
       defaultText = lib.literalExpression "config.networking.hostName";
     };
 
-    localConfig = lib.mkOption {
+    readOnlyPaths = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      description = ''
+        Additional read-only paths from the host which the crowdsec service can access.
+
+        The main usecase for this is to allow crowdsec to read additional log files.
+      '';
+      default = [ ];
+      example = [
+        "/var/log/vaultwarden"
+        "/var/log/nginx"
+      ];
+    };
+
+    hub = lib.mkOption {
+      description = ''
+        Hub collections, parsers, AppSec rules, etc.
+      '';
       type = lib.types.submodule {
         options = {
-          acquisitions = lib.mkOption {
-            type = lib.types.listOf format.type;
+          collections = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = [ ];
+            description = "List of hub collections to install";
+            example = [ "crowdsecurity/linux" ];
+          };
+
+          scenarios = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = [ ];
+            description = "List of hub scenarios to install";
+            example = [ "crowdsecurity/ssh-bf" ];
+          };
+
+          parsers = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = [ ];
+            description = "List of hub parsers to install";
+            example = [ "crowdsecurity/sshd-logs" ];
+          };
+
+          postoverflows = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = [ ];
+            description = "List of hub postoverflows to install";
+            example = [ "crowdsecurity/auditd-nix-wrappers-whitelist-process" ];
+          };
+
+          appsec-configs = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
             default = [ ];
+            description = "List of hub appsec configurations to install";
+            example = [ "crowdsecurity/appsec-default" ];
+          };
+
+          appsec-rules = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = [ ];
+            description = "List of hub appsec rules to install";
+            example = [ "crowdsecurity/base-config" ];
+          };
+        };
+      };
+      default = { };
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        options = {
+          config = lib.mkOption {
             description = ''
-              A list of acquisition specifications, which define the data sources you want to be parsed.
+              Settings for the main CrowdSec configuration file.
+
+              Defaults are _mostly_ equal to the default linux config file: <https://github.com/crowdsecurity/crowdsec/blob/master/config/config.yaml>.
 
-              See <https://docs.crowdsec.net/docs/data_sources/intro> for details.
+              See the upstream documenation for possible values: <https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#configuration-directives>.
             '';
-            example = [
+            type = lib.types.submodule {
+              freeformType = yaml.type;
+              options = {
+                common = {
+                  log_media = lib.mkOption {
+                    type = lib.types.enum [
+                      "stdout"
+                      "file"
+                    ];
+                    default = "stdout";
+                    description = "Log media";
+                  };
+                };
+
+                config_paths = {
+                  config_dir = lib.mkOption {
+                    type = lib.types.path;
+                    default = "/etc/crowdsec";
+                    description = "Main configuration directory of crowdsec.";
+                  };
+
+                  data_dir = lib.mkOption {
+                    type = lib.types.path;
+                    default = "/var/lib/crowdsec/data";
+                    description = "This is where crowdsec is going to store data, such as files downloaded by scenarios, geolocalisation database, metabase configuration database, or even SQLite database.";
+                  };
+
+                  simulation_path = lib.mkOption {
+                    type = lib.types.path;
+                    default = "${config_paths.config_dir}/simulation.yaml";
+                    defaultText = lib.literalExpression "\${config_paths.config_dir}/simulation.yaml";
+                    description = ''
+                      This file is generated from `config.services.crowdsec.settings.simulation`.
+                    '';
+                  };
+
+                  hub_dir = lib.mkOption {
+                    type = lib.types.path;
+                    default = "${config_paths.data_dir}/hub";
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.data_dir}/hub";
+                    description = "Directory where `cscli` will store parsers, scenarios, collections and such.";
+                  };
+
+                  index_path = lib.mkOption {
+                    type = lib.types.path;
+                    default = "${config_paths.hub_dir}/.index.json";
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.hub_dir}/.index.json";
+                    description = "Path to the `.index.json` file downloaded by `cscli` to know the list of available configurations.";
+                  };
+
+                  notification_dir = lib.mkOption {
+                    type = lib.types.path;
+                    default = "${config_paths.config_dir}/notifications";
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.config_dir}/notifications";
+                    description = "Path to directory where configuration files for notification plugins are kept.";
+                  };
+
+                  plugin_dir = lib.mkOption {
+                    type = lib.types.path;
+                    default = "${config_paths.config_dir}/plugins";
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.config_dir}/plugins";
+                    description = "Path to directory where the plugin binaries/scripts are located.";
+                  };
+
+                  pattern_dir = lib.mkOption {
+                    type = lib.types.path;
+                    default = pkgs.symlinkJoin {
+                      name = "crowdsec-patterns";
+                      paths = [
+                        cfg.settings.patterns
+                        "${cfg.package.out}/share/crowdsec/config/patterns/"
+                      ];
+                    };
+                    defaultText = ''
+                      A directory which contains the patterns of `config.services.crowdsec.settings.patterns` and the patterns
+                      from this directory: <https://github.com/crowdsecurity/crowdsec/tree/master/config/patterns>.
+                    '';
+                    description = "Path to directory where pattern files are located.";
+                  };
+                };
+
+                crowdsec_service = {
+                  acquisition_dir = lib.mkOption {
+                    type = lib.types.path;
+                    default = "${config_paths.config_dir}/acquis.d";
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.config_dir}/acquis.d";
+                    description = ''
+                      Path to a directory where each yaml is considered as a acquisition configuration file containing logs that needs to be read.
+                      If both acquisition_dir and acquisition_path are specified, the entries are merged altogether.
+                    '';
+                  };
+                };
+
+                cscli = {
+                  hub_branch = lib.mkOption {
+                    type = lib.types.nullOr lib.types.nonEmptyStr;
+                    default = null;
+                    description = ''
+                      The git branch on which cscli is going to fetch configurations.
+
+                      See <https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#hub_branch> for more information.
+                    '';
+                  };
+                };
+
+                plugin_config = {
+                  user = lib.mkOption {
+                    type = lib.types.str;
+                    description = "The user to run crowdsec plugins as";
+                    default = cfg.user;
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.user}";
+                  };
+
+                  group = lib.mkOption {
+                    type = lib.types.str;
+                    description = "The group to run crowdsec plugins as";
+                    default = cfg.group;
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.group}";
+                  };
+                };
+
+                db_config = {
+                  db_path = lib.mkOption {
+                    type = lib.types.path;
+                    default = "${config_paths.data_dir}/crowdsec.db";
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.data_dir}/crowdsec.db";
+                    description = "The path to the database file (only if the type of database is `sqlite`) or path to socket file (only if the type of database is `mysql|pgx`)";
+                  };
+                  type = lib.mkOption {
+                    type = lib.types.enum [
+                      "sqlite"
+                      "mysql"
+                      "pgx"
+                      "postgresql"
+                    ];
+                    default = "sqlite";
+                    description = "The database type";
+                  };
+                };
+
+                api = {
+                  client.credentials_path = lib.mkOption {
+                    type = secret_path;
+                    default = "${config_paths.data_dir}/local_api_credentials.yaml";
+                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.data_dir}/local_api_credentials.yaml";
+                    description = "Path to the credential file that contains the API URL and login/password.";
+                  };
+
+                  server = {
+                    enable = lib.mkOption {
+                      type = lib.types.bool;
+                      default = true;
+                      description = "Whether to enable the CrowdSec Local API.";
+                    };
+
+                    listen_uri = lib.mkOption {
+                      type = lib.types.nonEmptyStr;
+                      default = "127.0.0.1:8080";
+                      description = "The address and port on which the API will listen on in the form of `host:port`.";
+                    };
+
+                    profiles_path = lib.mkOption {
+                      type = lib.types.path;
+                      default = "${config_paths.config_dir}/profiles.yaml";
+                      defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.config_dir}/profiles.yaml";
+                      description = "Path to the profiles file.";
+                    };
+
+                    console_path = lib.mkOption {
+                      type = lib.types.path;
+                      default = "${config_paths.data_dir}/console.yaml";
+                      defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.data_dir}/console.yaml";
+                      description = "The path to the console configuration.";
+                    };
+
+                    online_client.credentials_path = lib.mkOption {
+                      type = lib.types.nullOr secret_path;
+                      default = null;
+                      example = "\${config.services.crowdsec.settings.config.config_paths.data_dir}/online_api_credentials.yaml";
+                      description = ''
+                        Path to a file containing credentials for the Central API.
+                        To automatically register with `crowdsec-setup`, set this option (typically to `/var/lib/crowdsec/online_api_credentials.yaml`).
+                        The file will be automatically created, unless it already exists.
+                      '';
+                    };
+                  };
+                };
+              };
+            };
+          };
+
+          simulation = lib.mkOption {
+            type = yaml.type;
+            default = {
+              simulation = false;
+            };
+            description = ''
+              Attributes inside the simulation.yaml file.
+            '';
+          };
+
+          acquisitions = lib.mkOption {
+            type = lib.types.listOf yaml.type;
+            default = [
               {
                 source = "journalctl";
                 journalctl_filter = [ "_SYSTEMD_UNIT=sshd.service" ];
@@ -83,14 +383,20 @@ in
                 };
               }
             ];
+            description = ''
+              A list of acquisition specifications, which define the data sources you want to be parsed.
+
+              See <https://docs.crowdsec.net/u/getting_started/post_installation/acquisition/> for details.
+            '';
           };
+
           scenarios = lib.mkOption {
-            type = lib.types.listOf format.type;
+            type = lib.types.listOf yaml.type;
             default = [ ];
             description = ''
               A list of scenarios specifications.
 
-              See <https://docs.crowdsec.net/docs/scenarios/intro> for details.
+              See <https://docs.crowdsec.net/docs/next/log_processor/scenarios/create/> for details.
             '';
             example = [
               {
@@ -104,25 +410,26 @@ in
               }
             ];
           };
+
           parsers = lib.mkOption {
             type = lib.types.submodule {
               options = {
                 s00Raw = lib.mkOption {
-                  type = lib.types.listOf format.type;
+                  type = lib.types.listOf yaml.type;
                   default = [ ];
                   description = ''
                     A list of stage s00-raw specifications. Most of the time, those are already included in the hub, but are presented here anyway.
 
-                    See <https://docs.crowdsec.net/docs/parsers/intro> for details.
+                    See <https://docs.crowdsec.net/docs/next/log_processor/parsers/intro/#s00-raw> for details.
                   '';
                 };
                 s01Parse = lib.mkOption {
-                  type = lib.types.listOf format.type;
+                  type = lib.types.listOf yaml.type;
                   default = [ ];
                   description = ''
                     A list of stage s01-parse specifications.
 
-                    See <https://docs.crowdsec.net/docs/parsers/intro> for details.
+                    See <https://docs.crowdsec.net/docs/next/log_processor/parsers/intro/#s01-parse> for details.
                   '';
                   example = [
                     {
@@ -145,12 +452,12 @@ in
                   ];
                 };
                 s02Enrich = lib.mkOption {
-                  type = lib.types.listOf format.type;
+                  type = lib.types.listOf yaml.type;
                   default = [ ];
                   description = ''
                     A list of stage s02-enrich specifications. Inside this list, you can specify Parser Whitelists.
 
-                    See <https://docs.crowdsec.net/docs/whitelist/intro> for details.
+                    See <https://docs.crowdsec.net/docs/next/log_processor/parsers/intro/#s01-parse> for details.
                   '';
                   example = [
                     {
@@ -173,20 +480,21 @@ in
             description = ''
               The set of parser specifications.
 
-              See <https://docs.crowdsec.net/docs/parsers/intro> for details.
+              See <https://docs.crowdsec.net/docs/next/log_processor/parsers/intro/> for details.
             '';
             default = { };
           };
+
           postOverflows = lib.mkOption {
             type = lib.types.submodule {
               options = {
                 s01Whitelist = lib.mkOption {
-                  type = lib.types.listOf format.type;
+                  type = lib.types.listOf yaml.type;
                   default = [ ];
                   description = ''
                     A list of stage s01-whitelist specifications. Inside this list, you can specify Postoverflows Whitelists.
 
-                    See <https://docs.crowdsec.net/docs/whitelist/intro> for details.
+                    See <https://docs.crowdsec.net/docs/next/log_processor/parsers/intro/#postoverflows> for details.
                   '';
                   example = [
                     {
@@ -210,8 +518,9 @@ in
             '';
             default = { };
           };
+
           contexts = lib.mkOption {
-            type = lib.types.listOf format.type;
+            type = lib.types.listOf yaml.type;
             description = ''
               A list of additional contexts to specify.
 
@@ -229,19 +538,21 @@ in
             ];
             default = [ ];
           };
+
           notifications = lib.mkOption {
-            type = lib.types.listOf format.type;
+            type = lib.types.listOf yaml.type;
             description = ''
-              A list of notifications to enable and use in your profiles. Note that for now, only the plugins shipped by default with CrowdSec are supported.
+              A list of notifications to enable and use in your profiles.
+              Note that for now, only the plugins shipped by default with CrowdSec are supported.
 
-              See <https://docs.crowdsec.net/docs/notification_plugins/intro> for details.
+              See <https://docs.crowdsec.net/docs/next/local_api/notification_plugins/intro> for details.
             '';
             example = [
               {
                 type = "http";
                 name = "default_http_notification";
                 log_level = "info";
-                format = ''
+                yaml = ''
                   {{.|toJson}}
                 '';
                 url = "https://example.com/hook";
@@ -250,41 +561,14 @@ in
             ];
             default = [ ];
           };
+
           profiles = lib.mkOption {
-            type = lib.types.listOf format.type;
+            type = lib.types.listOf yaml.type;
             description = ''
               A list of profiles to enable.
 
-              See <https://docs.crowdsec.net/docs/profiles/intro> for more details.
+              See <https://docs.crowdsec.net/u/getting_started/post_installation/profiles> for more details.
             '';
-            example = [
-              {
-                name = "default_ip_remediation";
-                filters = [
-                  "Alert.Remediation == true && Alert.GetScope() == 'Ip'"
-                ];
-                decisions = [
-                  {
-                    type = "ban";
-                    duration = "4h";
-                  }
-                ];
-                on_success = "break";
-              }
-              {
-                name = "default_range_remediation";
-                filters = [
-                  "Alert.Remediation == true && Alert.GetScope() == 'Range'"
-                ];
-                decisions = [
-                  {
-                    type = "ban";
-                    duration = "4h";
-                  }
-                ];
-                on_success = "break";
-              }
-            ];
             default = [
               {
                 name = "default_ip_remediation";
@@ -314,171 +598,52 @@ in
               }
             ];
           };
+
           patterns = lib.mkOption {
             type = lib.types.listOf lib.types.package;
             description = ''
               A list of files containing custom grok patterns.
+
+              See <https://docs.crowdsec.net/docs/next/log_processor/parsers/yaml/#patterns-documentation> for more details.
             '';
             default = [ ];
             example = lib.literalExpression ''
               [ (pkgs.writeTextDir "custom_service_logs" (builtins.readFile ./custom_service_logs)) ]
             '';
           };
-        };
-      };
-      description = ''
-        The configuration for a crowdsec security engine.
-      '';
-      default = { };
-    };
-
-    hub = lib.mkOption {
-      type = lib.types.submodule {
-        options = {
-          collections = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            description = "List of hub collections to install";
-            example = [ "crowdsecurity/linux" ];
-          };
-
-          scenarios = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            description = "List of hub scenarios to install";
-            example = [ "crowdsecurity/ssh-bf" ];
-          };
 
-          parsers = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            description = "List of hub parsers to install";
-            example = [ "crowdsecurity/sshd-logs" ];
-          };
-
-          postOverflows = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            description = "List of hub postoverflows to install";
-            example = [ "crowdsecurity/auditd-nix-wrappers-whitelist-process" ];
-          };
-
-          appSecConfigs = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            description = "List of hub appsec configurations to install";
-            example = [ "crowdsecurity/appsec-default" ];
-          };
-
-          appSecRules = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            description = "List of hub appsec rules to install";
-            example = [ "crowdsecurity/base-config" ];
-          };
-
-          branch = lib.mkOption {
-            type = lib.types.str;
-            default = "master";
-            description = ''
-              The git branch on which cscli is going to fetch configurations.
-
-              See `https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#hub_branch` for more information.
-            '';
-            example = [
-              "master"
-              "v1.4.3"
-              "v1.4.2"
-            ];
-          };
-        };
-      };
-      default = { };
-      description = ''
-        Hub collections, parsers, AppSec rules, etc.
-      '';
-    };
-
-    settings = lib.mkOption {
-      type = lib.types.submodule {
-        options = {
-          general = lib.mkOption {
-            description = ''
-              Settings for the main CrowdSec configuration file.
-
-              Refer to the defaults at <https://github.com/crowdsecurity/crowdsec/blob/master/config/config.yaml>.
-            '';
-            type = format.type;
-            default = { };
-          };
-          simulation = lib.mkOption {
-            type = format.type;
-            default = {
-              simulation = false;
-            };
-            description = ''
-              Attributes inside the simulation.yaml file.
-            '';
-          };
-
-          lapi = lib.mkOption {
-            type = lib.types.submodule {
-              options = {
-                credentialsFile = lib.mkOption {
-                  type = lib.types.nullOr lib.types.path;
-                  example = "/run/crowdsec/lapi.yaml";
-                  description = ''
-                    The LAPI credential file to use.
-                  '';
-                  default = null;
-                };
-              };
-            };
-            description = ''
-              LAPI Configuration attributes
-            '';
-            default = { };
-          };
-          capi = lib.mkOption {
-            type = lib.types.submodule {
-              options = {
-                credentialsFile = lib.mkOption {
-                  type = lib.types.nullOr lib.types.path;
-                  example = "/run/crowdsec/capi.yaml";
-                  description = ''
-                    The CAPI credential file to use.
-                  '';
-                  default = null;
-                };
-              };
-            };
-            description = ''
-              CAPI Configuration attributes
-            '';
-            default = { };
-          };
           console = lib.mkOption {
             type = lib.types.submodule {
               options = {
-                tokenFile = lib.mkOption {
+                enrollKeyFile = lib.mkOption {
                   type = lib.types.nullOr lib.types.path;
-                  example = "/run/crowdsec/console_token.yaml";
+                  example = "/run/crowdsec/console_token.txt";
                   description = ''
-                    The Console Token file to use.
+                    The Console Token file to use. The file should just contain the token in the first line of the file like this:
+
+                    ```
+                    hiIamAToken
+                    ```
+
+                    Normally you would do `cscli enroll <token>`,
+                    but you can put the token in a file instead and pass the path of that file to this option.
+
+                    The token is available by clicking the "Enroll command" button at <https://app.crowdsec.net/security-engines?distribution=linux>
                   '';
                   default = null;
                 };
+
                 configuration = lib.mkOption {
-                  type = format.type;
+                  type = yaml.type;
+                  description = ''
+                    Attributes inside the console.yaml file.
+                  '';
                   default = {
                     share_manual_decisions = false;
                     share_custom = false;
                     share_tainted = false;
                     share_context = false;
                   };
-                  description = ''
-                    Attributes inside the console.yaml file.
-                  '';
                 };
               };
             };
@@ -496,490 +661,344 @@ in
   };
   config =
     let
-      cfg = config.services.crowdsec;
-      configFile = format.generate "crowdsec.yaml" cfg.settings.general;
-      simulationFile = format.generate "simulation.yaml" cfg.settings.simulation;
-      consoleFile = format.generate "console.yaml" cfg.settings.console.configuration;
-      patternsDir = pkgs.buildPackages.symlinkJoin {
-        name = "crowdsec-patterns";
-        paths = [
-          cfg.localConfig.patterns
-          "${lib.attrsets.getOutput "out" cfg.package}/share/crowdsec/config/patterns/"
-        ];
-      };
-
-      cscli = pkgs.writeShellScriptBin "cscli" ''
-        set -euo pipefail
-        # cscli needs crowdsec on it's path in order to be able to run `cscli explain`
-        export PATH="$PATH:${lib.makeBinPath [ cfg.package ]}"
-                sudo=exec
-        if [ "$USER" != "${cfg.user}" ]; then
-          ${
-            if config.security.sudo.enable then
-              "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user}'"
-            else
-              ">&2 echo 'Aborting, cscli must be run as user `${cfg.user}`!'; exit 2"
-          }
-        fi
-        $sudo ${lib.getExe' cfg.package "cscli"} -c=${configFile} "$@"
-      '';
-
-      localScenariosMap = (map (format.generate "scenario.yaml") cfg.localConfig.scenarios);
-      localParsersS00RawMap = (
-        map (format.generate "parsers-s00-raw.yaml") cfg.localConfig.parsers.s00Raw
-      );
-      localParsersS01ParseMap = (
-        map (format.generate "parsers-s01-parse.yaml") cfg.localConfig.parsers.s01Parse
-      );
-      localParsersS02EnrichMap = (
-        map (format.generate "parsers-s02-enrich.yaml") cfg.localConfig.parsers.s02Enrich
-      );
-      localPostOverflowsS01WhitelistMap = (
-        map (format.generate "postoverflows-s01-whitelist.yaml") cfg.localConfig.postOverflows.s01Whitelist
-      );
-      localContextsMap = (map (format.generate "context.yaml") cfg.localConfig.contexts);
-      localNotificationsMap = (map (format.generate "notification.yaml") cfg.localConfig.notifications);
-      localProfilesFile = pkgs.writeText "local_profiles.yaml" ''
-        ---
-        ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.localConfig.profiles}
-        ---
-      '';
-      localAcquisisionFile = pkgs.writeText "local_acquisisions.yaml" ''
-        ---
-        ${lib.strings.concatMapStringsSep "\n---\n" builtins.toJSON cfg.localConfig.acquisitions}
-        ---
-      '';
-
-      scriptArray = [
-        "set -euo pipefail"
-        "${lib.getExe' pkgs.coreutils "mkdir"} -p '${hubDir}'"
-        "${lib.getExe cscli} hub update"
-      ]
-      ++ lib.optionals (cfg.hub.collections != [ ]) [
-        "${lib.getExe cscli} collections install ${
-          lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.collections
-        }"
-      ]
-      ++ lib.optionals (cfg.hub.scenarios != [ ]) [
-        "${lib.getExe cscli} scenarios install ${
-          lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.scenarios
-        }"
-      ]
-      ++ lib.optionals (cfg.hub.parsers != [ ]) [
-        "${lib.getExe cscli} parsers install ${
-          lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.parsers
-        }"
-      ]
-      ++ lib.optionals (cfg.hub.postOverflows != [ ]) [
-        "${lib.getExe cscli} postoverflows install ${
-          lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.postOverflows
-        }"
-      ]
-      ++ lib.optionals (cfg.hub.appSecConfigs != [ ]) [
-        "${lib.getExe cscli} appsec-configs install ${
-          lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.appSecConfigs
-        }"
-      ]
-      ++ lib.optionals (cfg.hub.appSecRules != [ ]) [
-        "${lib.getExe cscli} appsec-rules install ${
-          lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.appSecRules
-        }"
-      ]
-      ++ lib.optionals (cfg.settings.general.api.server.enable) [
-        ''
-          if [ ! -s "${cfg.settings.general.api.client.credentials_path}" ]; then
-            ${lib.getExe cscli} machine add "${cfg.name}" --auto
-          fi
-        ''
-      ]
-      ++ lib.optionals (cfg.settings.capi.credentialsFile != null) [
-        ''
-          if ! ${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.capi.credentialsFile}" ]; then
-            ${lib.getExe cscli} capi register
-          fi
-        ''
-      ]
-      ++ lib.optionals (cfg.settings.console.tokenFile != null) [
-        ''
-          if [ ! -e "${cfg.settings.console.tokenFile}" ]; then
-            ${lib.getExe cscli} console enroll "$(${lib.getExe' pkgs.coreutils "cat"} ${cfg.settings.console.tokenFile})" --name ${cfg.name}
-          fi
-        ''
+      dirs = [
+        config_paths.config_dir
+        config_paths.data_dir
+        config_paths.hub_dir
+        config_paths.notification_dir
+        config_paths.plugin_dir
+        cfg.settings.config.crowdsec_service.acquisition_dir
+        "${config_paths.config_dir}/console"
+        "${config_paths.config_dir}/scenarios"
+        "${config_paths.config_dir}/parsers"
+        "${config_paths.config_dir}/parsers/s00-raw"
+        "${config_paths.config_dir}/parsers/s01-parse"
+        "${config_paths.config_dir}/parsers/s02-enrich"
+        "${config_paths.config_dir}/postoverflows"
+        "${config_paths.config_dir}/postoverflows/s00-enrich"
+        "${config_paths.config_dir}/postoverflows/s01-whitelist"
+        "${config_paths.config_dir}/contexts"
       ];
 
-      setupScript = pkgs.writeShellScriptBin "crowdsec-setup" (
-        lib.strings.concatStringsSep "\n" scriptArray
-      );
-
+      setupScript = pkgs.writeShellApplication {
+        name = "crowdsec-setup";
+        runtimeInputs = [
+          cfg.package
+          pkgs.coreutils
+        ];
+        text =
+          let
+            argString = arg: lib.concatMapStringsSep " " lib.escapeShellArg arg;
+            maybeInstall =
+              x:
+              lib.optionalString (
+                builtins.isList cfg.hub.${x} && cfg.hub.${x} != [ ]
+              ) "cscli ${lib.toLower x} install ${argString cfg.hub.${x}}";
+          in
+          ''
+            echo "Updating hub..."
+
+            cscli hub update
+
+            echo "Installing resources..."
+
+            ${maybeInstall "collections"}
+            ${maybeInstall "scenarios"}
+            ${maybeInstall "parsers"}
+            ${maybeInstall "postoverflows"}
+            ${maybeInstall "appsec-configs"}
+            ${maybeInstall "appsec-rules"}
+
+            ${lib.optionalString (cfg.settings.config.api.server.online_client.credentials_path != null) ''
+              if [ ! -s "${cfg.settings.config.api.server.online_client.credentials_path}" ]; then
+                echo "No local online API credentials created. Registering..."
+                cscli capi register
+              fi
+            ''}
+
+            ${lib.optionalString cfg.settings.config.api.server.enable ''
+              if [ ! -s ${cfg.settings.config.api.client.credentials_path} ]; then
+                echo "No local API credentials currently created. Generating local API credentials..."
+                cscli machines add "${cfg.name}" --auto --file ${cfg.settings.config.api.client.credentials_path}
+              fi
+            ''}
+
+            ${lib.optionalString (cfg.settings.console.enrollKeyFile != null) ''
+              if [ -e "$CREDENTIALS_DIRECTORY/enrollKeyFile" ]; then
+                echo "Enrolling to the online console..."
+                cscli console enroll "$(<"$CREDENTIALS_DIRECTORY/enrollKeyFile")" --name ${cfg.name}
+              fi
+            ''}
+            echo "Completed crowdsec setup"
+          '';
+      };
     in
     lib.mkIf (cfg.enable) {
 
       warnings =
         [ ]
-        ++ lib.optionals (cfg.localConfig.profiles == [ ]) [
-          "By not specifying profiles in services.crowdsec.localConfig.profiles, CrowdSec will not react to any alert by default."
+        ++ lib.optionals (cfg.settings.profiles == [ ]) [
+          "By not specifying profiles in services.crowdsec.settings.profiles, CrowdSec will not react to any alert by default."
         ]
-        ++ lib.optionals (cfg.localConfig.acquisitions == [ ]) [
-          "By not specifying acquisitions in services.crowdsec.localConfig.acquisitions, CrowdSec will not look for any data source."
+        ++ lib.optionals (cfg.settings.acquisitions == [ ]) [
+          "By not specifying acquisitions in services.crowdsec.settings.acquisitions, CrowdSec will not look for any data source."
         ];
 
-      services.crowdsec.settings.general = {
-        common = {
-          log_media = "stdout";
-        };
-        config_paths = {
-          config_dir = confDir;
-          data_dir = stateDir;
-          simulation_path = simulationFile;
-          hub_dir = hubDir;
-          index_path = lib.strings.normalizePath "${stateDir}/hub/.index.json";
-          notification_dir = notificationsDir;
-          plugin_dir = pluginDir;
-          pattern_dir = patternsDir;
-        };
-        db_config = {
-          type = lib.mkDefault "sqlite";
-          db_path = lib.mkDefault (lib.strings.normalizePath "${stateDir}/crowdsec.db");
-          use_wal = lib.mkDefault true;
-        };
-        crowdsec_service = {
-          enable = lib.mkDefault true;
-          acquisition_path = lib.mkDefault localAcquisisionFile;
-        };
-        api = {
-          client = {
-            credentials_path = cfg.settings.lapi.credentialsFile;
-          };
-          server = {
-            enable = lib.mkDefault false;
-            listen_uri = lib.mkDefault "127.0.0.1:8080";
-
-            console_path = lib.mkDefault consoleFile;
-            profiles_path = lib.mkDefault localProfilesFile;
-
-            online_client = lib.mkDefault {
-              sharing = lib.mkDefault true;
-              pull = lib.mkDefault {
-                community = lib.mkDefault true;
-                blocklists = lib.mkDefault true;
-              };
-              credentials_path = cfg.settings.capi.credentialsFile;
-            };
-          };
-        };
-        prometheus = {
-          enabled = lib.mkDefault true;
-          level = lib.mkDefault "full";
-          listen_addr = lib.mkDefault "127.0.0.1";
-          listen_port = lib.mkDefault 6060;
-        };
-        cscli = {
-          hub_branch = cfg.hub.branch;
-        };
-      };
-
-      environment = {
-        systemPackages = [ cscli ];
-      };
+      assertions =
+        [ ]
+        ++
+          lib.optionals
+            (
+              (builtins.hasAttr "console.enrollKeyFile" cfg.settings)
+              && (!builtins.hasAttr "config.api.server.online_client.credentials_path" cfg.settings)
+            )
+            [
+              "You need to set `services.crowdsec.settings.config.api.server.online_client.credentials_path` (like to `/var/lib/crowdsec/online_api_credentials.yaml`)"
+            ];
 
-      systemd.packages = [ cfg.package ];
+      environment.systemPackages = [ cfg.package ];
 
-      systemd.timers.crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {
-        description = "Update the crowdsec hub index";
-        wantedBy = [ "timers.target" ];
-        timerConfig = {
-          OnCalendar = "daily";
-          RandomizedDelaySec = 300;
-          Persistent = "yes";
-          Unit = "crowdsec-update-hub.service";
-        };
-      };
-      systemd.services = {
-        crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {
+      systemd = {
+        timers.crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {
           description = "Update the crowdsec hub index";
-          serviceConfig = {
-            Type = "oneshot";
-            User = cfg.user;
-            Group = cfg.group;
-            LimitNOFILE = 65536;
-            NoNewPrivileges = true;
-            LockPersonality = true;
-            RemoveIPC = true;
-            ReadWritePaths = [
-              rootDir
-              confDir
-            ];
-            ProtectSystem = "strict";
-            PrivateUsers = true;
-            ProtectHome = true;
-            PrivateTmp = true;
-            PrivateDevices = true;
-            ProtectHostname = true;
-            UMask = "0077";
-            ProtectKernelTunables = true;
-            ProtectKernelModules = true;
-            ProtectControlGroups = true;
-            ProtectProc = "invisible";
-            SystemCallFilter = [
-              " " # This is needed to clear the SystemCallFilter existing definitions
-              "~@reboot"
-              "~@swap"
-              "~@obsolete"
-              "~@mount"
-              "~@module"
-              "~@debug"
-              "~@cpu-emulation"
-              "~@clock"
-              "~@raw-io"
-              "~@privileged"
-              "~@resources"
-            ];
-            CapabilityBoundingSet = [
-              " " # Reset all capabilities to an empty set
-            ];
-            RestrictAddressFamilies = [
-              " " # This is needed to clear the RestrictAddressFamilies existing definitions
-              "none" # Remove all addresses families
-              "AF_UNIX"
-              "AF_INET"
-              "AF_INET6"
-            ];
-            DevicePolicy = "closed";
-            ProtectKernelLogs = true;
-            SystemCallArchitectures = "native";
-            RestrictNamespaces = true;
-            RestrictRealtime = true;
-            RestrictSUIDSGID = true;
-            ExecStart = "${lib.getExe cscli} --error hub update";
-            ExecStartPost = "systemctl reload crowdsec.service";
-            DynamicUser = true;
+          wantedBy = [ "timers.target" ];
+          timerConfig = {
+            OnCalendar = "daily";
+            RandomizedDelaySec = 300;
+            Persistent = "yes";
+            Unit = "crowdsec-update-hub.service";
           };
         };
 
-        crowdsec = {
-          description = "CrowdSec agent";
-          wantedBy = [ "multi-user.target" ];
-          after = [ "network-online.target" ];
-          wants = [ "network-online.target" ];
-          path = lib.mkForce [ ];
-          environment = {
-            LC_ALL = "C";
-            LANG = "C";
-          };
-          serviceConfig = {
-            User = cfg.user;
-            Group = cfg.group;
-            Type = "notify";
-            RestartSec = 60;
-            LimitNOFILE = 65536;
-            NoNewPrivileges = true;
-            LockPersonality = true;
-            RemoveIPC = true;
-            ReadWritePaths = [
-              rootDir
-              confDir
-            ];
-            ProtectSystem = "strict";
-            PrivateUsers = true;
-            ProtectHome = true;
-            PrivateTmp = true;
-            PrivateDevices = true;
-            ProtectHostname = true;
-            ProtectClock = true;
-            UMask = "0077";
-            ProtectKernelTunables = true;
-            ProtectKernelModules = true;
-            ProtectControlGroups = true;
-            ProtectProc = "invisible";
-            SystemCallFilter = [
-              " " # This is needed to clear the SystemCallFilter existing definitions
-              "~@reboot"
-              "~@swap"
-              "~@obsolete"
-              "~@mount"
-              "~@module"
-              "~@debug"
-              "~@cpu-emulation"
-              "~@clock"
-              "~@raw-io"
-              "~@privileged"
-              "~@resources"
-            ];
-            CapabilityBoundingSet = [
-              " " # Reset all capabilities to an empty set
-              "CAP_SYSLOG" # Add capability to read syslog
-            ];
-            RestrictAddressFamilies = [
-              " " # This is needed to clear the RestrictAddressFamilies existing definitions
-              "none" # Remove all addresses families
-              "AF_UNIX"
-              "AF_INET"
-              "AF_INET6"
-            ];
-            DevicePolicy = "closed";
-            ProtectKernelLogs = true;
-            SystemCallArchitectures = "native";
-            DynamicUser = true;
-            RestrictNamespaces = true;
-            RestrictRealtime = true;
-            RestrictSUIDSGID = true;
-            ExecReload = [
-              " " # This is needed to clear the ExecReload definitions from upstream
-              "${lib.getExe' pkgs.util-linux "kill"} -HUP $MAINPID"
-            ];
-            ExecStart = [
-              " " # This is needed to clear the ExecStart definitions from upstream
-              "${lib.getExe' cfg.package "crowdsec"} -c ${configFile} -info"
-            ];
-            ExecStartPre = [
-              " " # This is needed to clear the ExecStartPre definitions from upstream
-              "${lib.getExe setupScript}"
-              "${lib.getExe' cfg.package "crowdsec"} -c ${configFile} -t -error"
-            ];
-          };
-        };
-      };
+        services =
+          let
+            createServiceConfig =
+              attrs:
+              lib.recursiveUpdate {
+                User = cfg.user;
+                Group = cfg.group;
+                UMask = "0077";
+                DynamicUser = true;
+                ReadWritePaths = dirs;
+                PrivateDevices = true;
+                LockPersonality = true;
+
+                ProtectHome = true;
+                ProtectHostname = "true:${cfg.name}";
+                ProtectClock = true;
+                ProtectKernelTunables = true;
+                ProtectKernelModules = true;
+                ProtectKernelLogs = true;
+                ProtectControlGroups = "strict";
+                ProtectProc = "invisible";
+
+                RestrictRealtime = true;
+                RestrictNamespaces = true;
+                RestrictAddressFamilies = [
+                  "AF_UNIX"
+                  "AF_INET"
+                  "AF_INET6"
+                ];
 
-      systemd.tmpfiles.settings = {
-        "10-crowdsec" =
-
-          builtins.listToAttrs (
-            map
-              (dirName: {
-                inherit cfg;
-                name = lib.strings.normalizePath dirName;
-                value = {
-                  d = {
-                    user = cfg.user;
-                    group = cfg.group;
-                    mode = "0750";
-                  };
-                };
-              })
-              [
-                stateDir
-                hubDir
-                confDir
-                localScenariosDir
-                localPostOverflowsDir
-                localPostOverflowsS01WhitelistDir
-                parsersDir
-                localParsersS00RawDir
-                localParsersS01ParseDir
-                localParsersS02EnrichDir
-                localContextsDir
-                notificationsDir
-                pluginDir
-              ]
-          )
-          // builtins.listToAttrs (
-            map (scenarioFile: {
-              inherit cfg;
-              name = lib.strings.normalizePath "${localScenariosDir}/${builtins.unsafeDiscardStringContext (baseNameOf scenarioFile)}";
-              value = {
-                link = {
-                  type = "L+";
-                  argument = "${scenarioFile}";
-                };
-              };
-            }) localScenariosMap
-          )
-          // builtins.listToAttrs (
-            map (parser: {
-              inherit cfg;
-              name = lib.strings.normalizePath "${localParsersS00RawDir}/${builtins.unsafeDiscardStringContext (baseNameOf parser)}";
-              value = {
-                link = {
-                  type = "L+";
-                  argument = "${parser}";
-                };
-              };
-            }) localParsersS00RawMap
-          )
-          // builtins.listToAttrs (
-            map (parser: {
-              inherit cfg;
-              name = lib.strings.normalizePath "${localParsersS01ParseDir}/${builtins.unsafeDiscardStringContext (baseNameOf parser)}";
-              value = {
-                link = {
-                  type = "L+";
-                  argument = "${parser}";
-                };
+                LoadCredential = lib.optional (
+                  cfg.settings.console.enrollKeyFile != null
+                ) "enrollKeyFile:${cfg.settings.console.enrollKeyFile}";
+
+                SystemCallFilter = [ "@system-service" ];
+                SystemCallErrorNumber = "EPERM";
+                SystemCallArchitectures = "native";
+              } attrs;
+          in
+          {
+            crowdsec-update-hub = lib.mkIf (cfg.autoUpdateService) {
+              description = "Update the crowdsec hub index";
+              # for dns resolving
+              wants = [ "network-online.target" ];
+              after = [
+                "network-online.target"
+                "crowdsec-setup.service"
+              ];
+
+              serviceConfig = createServiceConfig {
+                Type = "oneshot";
+                ExecStart = [
+                  "${lib.getExe' cfg.package "cscli"} --warning hub update"
+                  "${lib.getExe' cfg.package "cscli"} --warning hub upgrade"
+                ];
+                ExecStartPost = "+systemctl reload crowdsec.service";
               };
-            }) localParsersS01ParseMap
-          )
-          // builtins.listToAttrs (
-            map (parser: {
-              inherit cfg;
-              name = lib.strings.normalizePath "${localParsersS02EnrichDir}/${builtins.unsafeDiscardStringContext (baseNameOf parser)}";
-              value = {
-                link = {
-                  type = "L+";
-                  argument = "${parser}";
-                };
+            };
+
+            crowdsec-setup = {
+              description = "CrowdSec setup service";
+              wantedBy = [ "multi-user.target" ];
+              wants = [ "network-online.target" ];
+              # for dns resolving
+              after = [ "network-online.target" ];
+              serviceConfig = createServiceConfig {
+                Type = "oneshot";
+                # the notification plugins are owned by root after copying them with tmpfiles.
+                # It's not possible to copy files and change the mode of the files at the same time
+                ExecStartPre = "+${lib.getExe' pkgs.coreutils "chown"} -R ${cfg.user}:${cfg.group} ${config_paths.plugin_dir}";
+                ExecStart = lib.getExe setupScript;
               };
-            }) localParsersS02EnrichMap
-          )
-          // builtins.listToAttrs (
-            map (postoverflow: {
-              inherit cfg;
-              name = lib.strings.normalizePath "${localPostOverflowsS01WhitelistDir}/${builtins.unsafeDiscardStringContext (baseNameOf postoverflow)}";
-              value = {
-                link = {
-                  type = "L+";
-                  argument = "${postoverflow}";
-                };
+            };
+
+            crowdsec = {
+              description = "CrowdSec Security Engine";
+              wantedBy = [ "multi-user.target" ];
+              wants = [
+                "network-online.target"
+                "crowdsec-setup.service"
+              ];
+              after = [
+                "network-online.target"
+                "crowdsec-setup.service"
+              ];
+
+              environment = {
+                LANG = "C";
+                LC_ALL = "C";
               };
-            }) localPostOverflowsS01WhitelistMap
-          )
-          // builtins.listToAttrs (
-            map (context: {
-              inherit cfg;
-              name = lib.strings.normalizePath "${localContextsDir}/${builtins.unsafeDiscardStringContext (baseNameOf context)}";
-              value = {
-                link = {
-                  type = "L+";
-                  argument = "${context}";
+
+              serviceConfig =
+                let
+                  crowdsec = "${lib.getExe' cfg.package "crowdsec"}";
+                in
+                createServiceConfig {
+                  Type = "notify";
+                  RestartSec = 60;
+
+                  ProtectKernelLogs = false;
+
+                  ReadOnlyPaths = cfg.readOnlyPaths;
+                  SupplementaryGroups = cfg.extraGroups;
+
+                  ExecStartPre = "${crowdsec} -t -error";
+                  ExecStart = crowdsec;
+                  ExecReload = [
+                    "${crowdsec} -t -error"
+                    "${lib.getExe' pkgs.coreutils "kill"} -HUP $MAINPID"
+                  ];
+
+                  ExecPaths = [ cfg.settings.config.config_paths.plugin_dir ];
+
+                  Restart = "always";
                 };
+            };
+          };
+
+        tmpfiles.settings."10-crowdsec" =
+          let
+            toYaml = lib.generators.toYAML { };
+
+            createDirectory = dirPath: {
+              name = dirPath;
+              value.d = {
+                user = cfg.user;
+                group = cfg.group;
               };
-            }) localContextsMap
-          )
-          // builtins.listToAttrs (
-            map (notification: {
-              inherit cfg;
-              name = lib.strings.normalizePath "${notificationsDir}/${builtins.unsafeDiscardStringContext (baseNameOf notification)}";
-              value = {
-                link = {
-                  type = "L+";
-                  argument = "${notification}";
-                };
+            };
+
+            createFile = dstPath: content: {
+              name = dstPath;
+              value."f+" = {
+                user = cfg.user;
+                group = cfg.group;
+                argument = content;
               };
-            }) localNotificationsMap
-          );
-      };
+            };
+
+            createSymlink = src: dst: {
+              name = dst;
+              value."L+".argument = src;
+            };
+
+            createEnumeratedSymlinks =
+              targetDir: attrList:
+              let
+                converter =
+                  idx: attrList:
+                  if attrList == [ ] then
+                    [ ]
+                  else
+                    let
+                      dst_path = "${targetDir}/${toString idx}-nixos-generated.yaml";
+
+                      next_attr = builtins.head attrList;
+                      rest = builtins.tail attrList;
+
+                      entry = {
+                        name = dst_path;
+                        value."L+".argument = toString (yaml.generate "${toString idx}-nixos-generated.yaml" next_attr);
+                      };
+                    in
+                    [ entry ] ++ (converter (idx + 1) rest);
+
+              in
+              converter 0 attrList;
+
+            linkNotificationPlugin = name: {
+              name = "${config_paths.plugin_dir}/notification-${name}";
+              value."C+".argument = "${cfg.package}/bin/notification-${name}";
+            };
+
+            directories = map createDirectory dirs;
+
+            files = [
+              (createFile cfg.settings.config.api.server.console_path (toYaml cfg.settings.console.configuration))
+              (createFile cfg.settings.config.api.server.profiles_path (
+                lib.strings.concatMapStringsSep "\n---\n" toYaml cfg.settings.profiles
+              ))
+              (createFile config_paths.simulation_path (toYaml cfg.settings.simulation))
+              (createFile "${cfg.settings.config.crowdsec_service.acquisition_dir}/0-nixos-generated.yaml" (
+                lib.strings.concatMapStringsSep "\n---\n" toYaml cfg.settings.acquisitions
+              ))
+            ];
+
+            notificationFiles = map linkNotificationPlugin [
+              "dummy"
+              "email"
+              "file"
+              "http"
+              "sentinel"
+              "slack"
+              "splunk"
+            ];
+
+            enumeratedFiles = lib.lists.flatten [
+              (createEnumeratedSymlinks "${config_paths.config_dir}/scenarios" cfg.settings.scenarios)
+              (createEnumeratedSymlinks "${config_paths.config_dir}/parsers/s00-raw" cfg.settings.parsers.s00Raw)
+              (createEnumeratedSymlinks "${config_paths.config_dir}/parsers/s01-parse" cfg.settings.parsers.s01Parse)
+              (createEnumeratedSymlinks "${config_paths.config_dir}/parsers/s02-enrich" cfg.settings.parsers.s02Enrich)
+              (createEnumeratedSymlinks "${config_paths.config_dir}/postoverflows/s01-whitelist" cfg.settings.postOverflows.s01Whitelist)
+              (createEnumeratedSymlinks "${config_paths.config_dir}/contexts" cfg.settings.contexts)
+              (createEnumeratedSymlinks config_paths.notification_dir cfg.settings.notifications)
+            ];
+
+            symlinks = [
+              (createSymlink "${cfg.package}/share/crowdsec/config/detect.yaml" "${config_paths.data_dir}/detect.yaml")
+              (createSymlink "${cfg.package}/share/crowdsec/config/config.yaml" "${config_paths.config_dir}/config.yaml")
 
-      users.users.${cfg.user} = {
-        name = cfg.user;
-        description = lib.mkDefault "CrowdSec service user";
-        isSystemUser = true;
-        group = cfg.group;
-        extraGroups = [ "systemd-journal" ];
+              (createSymlink (toString (yaml.generate "config.yaml" cfg.settings.config)) "${config_paths.config_dir}/config.yaml.local")
+            ];
+
+            entries = directories ++ files ++ symlinks ++ enumeratedFiles ++ notificationFiles;
+          in
+          builtins.listToAttrs entries;
       };
 
-      users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) { };
-
-      networking.firewall.allowedTCPPorts =
-        let
-          parsePortFromURLOption =
-            url: option:
-            builtins.addErrorContext "extracting a port from URL: `${option}` requires a port to be specified, but we failed to parse a port from '${url}'" (
-              lib.strings.toInt (lib.last (lib.strings.splitString ":" url))
-            );
-        in
-        lib.mkIf cfg.openFirewall [
-          cfg.settings.general.prometheus.listen_port
-          (parsePortFromURLOption cfg.settings.general.api.server.listen_uri "config.services.crowdsec.settings.general.api.server.listen_uri")
-        ];
+      users = {
+        users.${cfg.user} = {
+          name = cfg.user;
+          group = cfg.group;
+          description = lib.mkDefault "CrowdSec service user";
+          isSystemUser = true;
+          extraGroups = [ "systemd-journal" ] ++ cfg.extraGroups;
+        };
+
+        groups.${cfg.group} = { };
+      };
     };
 
   meta = {
