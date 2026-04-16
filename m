From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/mautrix-telegram: migrate to bridgev2
Date: Thu, 16 Apr 2026 17:37:58 +0000
Message-ID: <510662.patch.b616a3564b9a@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662/commits/b616a3564b9ab3b82724a47d7c87dec8ebbafdbe
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/matrix/mautrix-telegram.nix      | 358 +++++++++---------
 1 file changed, 177 insertions(+), 181 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
index efb966223136..a53f7d840041 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -4,151 +4,152 @@
   lib,
   ...
 }:
+
 let
+  inherit (lib)
+    mkOption
+    mkPackageOption
+    versionAtLeast
+    types
+    mkMerge
+    mkDefault
+    mkEnableOption
+    literalExpression
+    optional
+    optionalString
+    mkIf
+    getExe
+    maintainers
+    ;
+
   dataDir = "/var/lib/mautrix-telegram";
-  registrationFile = "${dataDir}/telegram-registration.yaml";
-  cfg = config.services.mautrix-telegram;
-  settingsFormat = pkgs.formats.json { };
-  settingsFileUnsubstituted = settingsFormat.generate "mautrix-telegram-config.json" cfg.settings;
-  settingsFile = "${dataDir}/config.json";
 
-in
-{
-  options = {
-    services.mautrix-telegram = {
-      enable = lib.mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
+  cfg = config.services.mautrix-telegram;
 
-      package = lib.mkPackageOption pkgs "mautrix-telegram" { };
+  settingsFormat = pkgs.formats.yaml { };
+  settingsFile = settingsFormat.generate "mautrix-telegram-config.yaml" cfg.settings;
+  runtimeSettingsFile = "${dataDir}/config.yaml";
 
-      settings = lib.mkOption rec {
-        apply = lib.recursiveUpdate default;
-        inherit (settingsFormat) type;
-        default = {
-          homeserver = {
-            software = "standard";
-          };
+  runtimeRegistrationFile = "${dataDir}/telegram-registration.yaml";
 
-          appservice = rec {
-            database = "sqlite:///${dataDir}/mautrix-telegram.db";
-            database_opts = { };
-            hostname = "0.0.0.0";
-            port = 8080;
-            address = "http://localhost:${toString port}";
-          };
+  isPythonVersion = cfg.package ? overridePythonAttrs;
+in
+{
+  options.services.mautrix-telegram = {
+    enable = mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
+
+    package = mkPackageOption pkgs "mautrix-telegram" { } // {
+      default =
+        if versionAtLeast config.system.stateVersion "26.05" then
+          pkgs.mautrix-telegram-go
+        else
+          pkgs.mautrix-telegram;
+      defaultText = lib.literalExpression ''
+        if lib.versionAtLeast config.system.stateVersion "26.05" then
+          pkgs.mautrix-telegram-go
+        else
+          pkgs.mautrix-telegram
+      '';
+    };
 
-          bridge = {
-            permissions."*" = "relaybot";
-            relaybot.whitelist = [ ];
-            double_puppet_server_map = { };
-            login_shared_secret_map = { };
-          };
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+      };
+      default = { };
+      description = ''
+        {file}`config.yaml` configuration as a Nix attribute set.
 
-          logging = {
-            version = 1;
+        For the Go version (`pkgs.mautrix-telegram-go`), see configuration options in
+        [example-config.yaml](https://docs.mau.fi/configs/mautrix-telegram/latest)
 
-            formatters.precise.format = "[%(levelname)s@%(name)s] %(message)s";
+        For the legacy Python version (`pkgs.mautrix-telegram`), see configuration options in
+        [example-config.yaml](https://github.com/mautrix/telegram/blob/python-final/mautrix_telegram/example-config.yaml).
 
-            handlers.console = {
-              class = "logging.StreamHandler";
-              formatter = "precise";
-            };
+        Secret tokens should be specified using {option}`environmentFile`
+        instead of this world-readable attribute set.
+      '';
+    };
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        File containing environment variables to be passed to the mautrix-telegram service.
+
+        For the Go version, the prefix for these environment variables defaults to `MAUTRIX_TELEGRAM_`.
+        All variables with this prefix must map to valid config fields. Nesting in variable names
+        is represented with a dot `.`. If there are no dots in the name, two underscores `__`
+        are replaced with a dot. E.g. `MAUTRIX_TELEGRAM_APPSERVICE__AS_TOKEN` will set
+        {option}`settings.appservice.as_token`. `MAUTRIX_TELEGRAM_appservice.as_token` would work as well.
+
+        For the legacy Python version, the prefix for these environment variables is also `MAUTRIX_TELEGRAM_`.
+        Nesting in variable names is represented with an underscore `_`.
+        E.g. `MAUTRIX_TELEGRAM_APPSERVICE_AS_TOKEN` will set {option}`settings.appservice.as_token`.
+        The environment variable values can be prefixed with `json::` to have them be parsed as JSON.
+        For example, `login_shared_secret_map` can be set as follows:
+        `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET_MAP=json::{"example.com":"secret"}`.
+      '';
+    };
+    serviceDependencies = mkOption {
+      type = types.listOf types.str;
+      default = optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit;
+      defaultText = literalExpression ''
+        lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
+      '';
+      description = ''
+        List of Systemd services to require and wait for when starting the application service.
+      '';
+    };
+    registerToSynapse = mkOption {
+      type = types.bool;
+      default = config.services.matrix-synapse.enable;
+      defaultText = literalExpression "config.services.matrix-synapse.enable";
+      description = ''
+        Whether to add the bridge's app service registration file to
+        {option}`services.matrix-synapse.settings.app_service_config_files`.
+      '';
+    };
+  };
 
-            loggers = {
-              mau.level = "INFO";
-              telethon.level = "INFO";
+  config = mkIf cfg.enable {
+    services.mautrix-telegram.settings = mkMerge [
+      (mkIf (!isPythonVersion) {
+        appservice = {
+          address = mkDefault "http://localhost:${toString cfg.settings.appservice.port}";
+          port = mkDefault 8080;
+        };
+        database = {
+          type = mkDefault "sqlite3-fk-wal";
+          uri = mkDefault "file:${dataDir}/mautrix-telegram.db?_txlock=immediate";
+        };
+        env_config_prefix = "MAUTRIX_TELEGRAM_";
+      })
+      (mkIf isPythonVersion {
+        appservice = {
+          database = mkDefault "sqlite:///${dataDir}/mautrix-telegram.db";
+          port = mkDefault 8080;
+          address = mkDefault "http://localhost:${toString cfg.settings.appservice.port}";
+        };
 
-              # prevent tokens from leaking in the logs:
-              # https://github.com/tulir/mautrix-telegram/issues/351
-              aiohttp.level = "WARNING";
-            };
+        bridge.permissions."*" = mkDefault "relaybot";
 
-            # log to console/systemd instead of file
-            root = {
-              level = "INFO";
-              handlers = [ "console" ];
-            };
+        logging = {
+          formatters.precise.format = mkDefault "[%(levelname)s@%(name)s] %(message)s";
+          handlers.console.formatter = mkDefault "precise";
+          loggers = {
+            mau.level = mkDefault "INFO";
+            # prevent tokens from leaking in the logs:
+            # https://github.com/tulir/mautrix-telegram/issues/351
+            aiohttp.level = mkDefault "WARNING";
+          };
+          # log to console/systemd instead of file
+          root = {
+            level = mkDefault "INFO";
+            handlers = mkDefault [ "console" ];
           };
         };
-        example = lib.literalExpression ''
-          {
-            homeserver = {
-              address = "http://localhost:8008";
-              domain = "public-domain.tld";
-            };
-
-            appservice.public = {
-              prefix = "/public";
-              external = "https://public-appservice-address/public";
-            };
-
-            bridge.permissions = {
-              "example.com" = "full";
-              "@admin:example.com" = "admin";
-            };
-            telegram = {
-              connection.use_ipv6 = true;
-            };
-          }
-        '';
-        description = ''
-          {file}`config.yaml` configuration as a Nix attribute set.
-          Configuration options should match those described in
-          [example-config.yaml](https://github.com/mautrix/telegram/blob/master/mautrix_telegram/example-config.yaml).
-
-          Secret tokens should be specified using {option}`environmentFile`
-          instead of this world-readable attribute set.
-        '';
-      };
-
-      environmentFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          File containing environment variables to be passed to the mautrix-telegram service,
-          in which secret tokens can be specified securely by defining values for e.g.
-          `MAUTRIX_TELEGRAM_APPSERVICE_AS_TOKEN`,
-          `MAUTRIX_TELEGRAM_APPSERVICE_HS_TOKEN`,
-          `MAUTRIX_TELEGRAM_TELEGRAM_API_ID`,
-          `MAUTRIX_TELEGRAM_TELEGRAM_API_HASH` and optionally
-          `MAUTRIX_TELEGRAM_TELEGRAM_BOT_TOKEN`.
-
-          These environment variables can also be used to set other options by
-          replacing hierarchy levels by `.`, converting the name to uppercase
-          and prepending `MAUTRIX_TELEGRAM_`.
-          For example, the first value above maps to
-          {option}`settings.appservice.as_token`.
-
-          The environment variable values can be prefixed with `json::` to have
-          them be parsed as JSON. For example, `login_shared_secret_map` can be
-          set as follows:
-          `MAUTRIX_TELEGRAM_BRIDGE_LOGIN_SHARED_SECRET_MAP=json::{"example.com":"secret"}`.
-        '';
-      };
-
-      serviceDependencies = lib.mkOption {
-        type = with lib.types; listOf str;
-        default = lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit;
-        defaultText = lib.literalExpression ''
-          lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
-        '';
-        description = ''
-          List of Systemd services to require and wait for when starting the application service.
-        '';
-      };
-
-      registerToSynapse = lib.mkOption {
-        type = lib.types.bool;
-        default = config.services.matrix-synapse.enable;
-        defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
-        description = ''
-          Whether to add the bridge's app service registration file to
-          `services.matrix-synapse.settings.app_service_config_files`.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
+      })
+    ];
 
     users.users.mautrix-telegram = {
       isSystemUser = true;
@@ -159,10 +160,10 @@ in
 
     users.groups.mautrix-telegram = { };
 
-    services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
-      settings.app_service_config_files = [ registrationFile ];
+    services.matrix-synapse = mkIf cfg.registerToSynapse {
+      settings.app_service_config_files = [ runtimeRegistrationFile ];
     };
-    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
+    systemd.services.matrix-synapse = mkIf cfg.registerToSynapse {
       serviceConfig.SupplementaryGroups = [ "mautrix-telegram" ];
     };
 
@@ -177,53 +178,41 @@ in
         pkgs.ffmpeg-headless
       ];
 
-      # mautrix-telegram tries to generate a dotfile in the home directory of
-      # the running user if using a postgresql database:
-      #
-      #  File "python3.10/site-packages/asyncpg/connect_utils.py", line 257, in _dot_postgre>
-      #    return (pathlib.Path.home() / '.postgresql' / filename).resolve()
-      #  File "python3.10/pathlib.py", line 1000, in home
-      #    return cls("~").expanduser()
-      #  File "python3.10/pathlib.py", line 1440, in expanduser
-      #    raise RuntimeError("Could not determine home directory.")
-      # RuntimeError: Could not determine home directory.
-      environment.HOME = dataDir;
-
+      # The settings file needs to be writable at runtime, otherwise the bridge will not start
       preStart = ''
-        # substitute the settings file by environment variables
-        # in this case read from EnvironmentFile
-        test -f '${settingsFile}' && rm -f '${settingsFile}'
         old_umask=$(umask)
         umask 0177
-        ${pkgs.envsubst}/bin/envsubst \
-          -o '${settingsFile}' \
-          -i '${settingsFileUnsubstituted}'
-        umask $old_umask
-
+      ''
+      +
+        # Only substitute environment variables directly if we are using the
+        # Python version, otherwise the Go version will load these itself
+        (optionalString isPythonVersion ''
+          # substitute the settings file by environment variables
+          # in this case read from EnvironmentFile
+          test -f '${settingsFile}' && rm -f '${settingsFile}'
+          ${getExe pkgs.envsubst} \
+            -o '${runtimeSettingsFile}' \
+            -i '${settingsFile}'
+        '')
+      + (optionalString (!isPythonVersion) "cp ${settingsFile} ${runtimeSettingsFile}")
+      + ''
         # generate the appservice's registration file if absent
-        if [ ! -f '${registrationFile}' ]; then
-          ${cfg.package}/bin/mautrix-telegram \
+        if [ ! -f '${runtimeRegistrationFile}' ]; then
+          ${lib.getExe cfg.package} \
             --generate-registration \
             --config='${settingsFile}' \
-            --registration='${registrationFile}'
+            --registration='${runtimeRegistrationFile}'
         fi
 
-        old_umask=$(umask)
-        umask 0177
         # 1. Overwrite registration tokens in config
         #    is set, set it as the login shared secret value for the configured
         #    homeserver domain.
-        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
+        ${getExe pkgs.yq} -s '.[0].appservice.as_token = .[1].as_token
           | .[0].appservice.hs_token = .[1].hs_token
           | .[0]' \
-          '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
-        mv '${settingsFile}.tmp' '${settingsFile}'
-
+          '${runtimeSettingsFile}' '${runtimeRegistrationFile}' > '${runtimeSettingsFile}.tmp'
+        mv '${runtimeSettingsFile}.tmp' '${runtimeSettingsFile}'
         umask $old_umask
-      ''
-      + lib.optionalString (cfg.package ? alembic) ''
-        # run automatic database init and migration scripts
-        ${cfg.package.alembic}/bin/alembic -x config='${settingsFile}' upgrade head
       '';
 
       serviceConfig = {
@@ -231,28 +220,35 @@ in
         Group = "mautrix-telegram";
         Type = "simple";
         Restart = "always";
-
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-
-        PrivateTmp = true;
-        WorkingDirectory = cfg.package; # necessary for the database migration scripts to be found
+        WorkingDirectory = dataDir;
         StateDirectory = baseNameOf dataDir;
         UMask = "0027";
         EnvironmentFile = cfg.environmentFile;
-
-        ExecStart = ''
-          ${cfg.package}/bin/mautrix-telegram \
-            --config='${settingsFile}'
-        '';
+        ExecStart = "${getExe cfg.package} --config='${runtimeSettingsFile}'";
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectSystem = "strict";
+        ProtectControlGroups = true;
+        RestrictSUIDSGID = true;
+        RestrictRealtime = true;
+        LockPersonality = true;
+        ProtectKernelLogs = true;
+        ProtectKernelTunables = true;
+        ProtectHostname = true;
+        ProtectKernelModules = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = "@system-service";
       };
     };
   };
 
-  meta.maintainers = with lib.maintainers; [
+  meta.maintainers = with maintainers; [
+    bartoostveen
     euxane
     vskilet
   ];
