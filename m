From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/mautrix: centralize bridge defaults and clean up documentation
Date: Sun, 01 Nov 2026 14:10:13 +0000
Message-ID: <581772.patch.ea5bb9df31b9@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/ea5bb9df31b9953476a0e34655ced0b11f599a03
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101141013.cRHMD8QmzNY-GKuQJ8c_XDfBP8-Cvg-cHfCJM0wSYOM@z>

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../services/matrix/mautrix/common.nix        | 160 ++++++++----------
 .../services/matrix/mautrix/discord.md        |  14 +-
 .../matrix/mautrix/generate-registration.sh   |  13 +-
 3 files changed, 84 insertions(+), 103 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix/common.nix b/nixos/modules/services/matrix/mautrix/common.nix
index dc287a6a408f..e5504bf8be46 100644
--- a/nixos/modules/services/matrix/mautrix/common.nix
+++ b/nixos/modules/services/matrix/mautrix/common.nix
@@ -138,26 +138,67 @@ let
         }:${toString nixosConfig.services.matrix-conduit.settings.global.port}";
       };
 
-  mkBridgeOptions =
-    {
-      nixosConfig,
-      bridgeCfg,
+  bridgeDefaults =
+    args@{
       name,
       serviceName ? "mautrix-${name}",
       registrationName ? name,
       secretPrefix ? lib.toUpper registrationName,
       schema ? "bridgev2",
-      description,
+      executable ? "mautrix-${name}",
+      optionPath ? "services.${serviceName}",
       packageOption ? lib.mkPackageOption pkgs "mautrix-${name}" { },
       defaultDataDir ? "/var/lib/${serviceName}",
       defaultDataDirText ? lib.literalExpression ''"${defaultDataDir}"'',
       allowRelativeDataDir ? false,
       defaultSettings ? { },
-      settingsDescription,
       settingsExample ? null,
       settingsDefaultText ? null,
+      extraPackages ? [ ],
+      extraAssertions ? [ ],
+      ...
     }:
+    args
+    // {
+      inherit
+        serviceName
+        registrationName
+        secretPrefix
+        schema
+        executable
+        optionPath
+        packageOption
+        defaultDataDir
+        defaultDataDirText
+        allowRelativeDataDir
+        defaultSettings
+        settingsExample
+        settingsDefaultText
+        extraPackages
+        extraAssertions
+        ;
+    };
+
+  mkBridgeOptions =
+    args:
     let
+      inherit (bridgeDefaults args)
+        nixosConfig
+        bridgeCfg
+        serviceName
+        registrationName
+        secretPrefix
+        schema
+        description
+        packageOption
+        defaultDataDir
+        defaultDataDirText
+        allowRelativeDataDir
+        defaultSettings
+        settingsDescription
+        settingsExample
+        settingsDefaultText
+        ;
       dataDir = resolveDataDir bridgeCfg.dataDir;
       database = {
         type = "sqlite3-fk-wal";
@@ -330,8 +371,9 @@ let
         type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
-          Deprecated: use `environmentFiles` instead.
-          File containing systemd environment assignments for secret substitution.
+          Deprecated compatibility option. Migrate to `environmentFiles` by
+          putting this file first in the list and removing `environmentFile`.
+          No removal release has been scheduled.
         '';
       };
 
@@ -361,22 +403,21 @@ let
     };
 
   mkInstanceData =
-    {
-      nixosConfig,
-      bridgeCfg,
-      name,
-      serviceName ? "mautrix-${name}",
-      registrationName ? name,
-      secretPrefix ? lib.toUpper registrationName,
-      schema ? "bridgev2",
-      executable ? "mautrix-${name}",
-      description,
-      optionPath ? "services.${serviceName}",
-      extraPackages ? [ ],
-      extraAssertions ? [ ],
-      extraWarnings ? [ ],
-    }:
+    args:
     let
+      inherit (bridgeDefaults args)
+        nixosConfig
+        bridgeCfg
+        serviceName
+        registrationName
+        secretPrefix
+        schema
+        executable
+        description
+        optionPath
+        extraPackages
+        extraAssertions
+        ;
       unit = serviceName;
       registrationUnit = "${unit}-registration.service";
       registrar = "mxreg-${lib.removePrefix "mautrix-" unit}";
@@ -502,8 +543,7 @@ let
         ) "${optionPath}.environmentFile is deprecated; use ${optionPath}.environmentFiles instead."
         ++
           lib.optional (!lib.hasPrefix "/" bridgeCfg.dataDir)
-            "${optionPath}.dataDir should be an absolute path (e.g. \"/var/lib/${bridgeCfg.dataDir}\"); relative paths are deprecated."
-        ++ extraWarnings;
+            "${optionPath}.dataDir should be an absolute path (e.g. \"/var/lib/${bridgeCfg.dataDir}\"); relative paths are deprecated.";
 
       user = {
         ${registrar} = {
@@ -677,76 +717,23 @@ let
     };
 
   mkBridge =
-    {
-      nixosConfig,
-      name,
-      serviceName ? "mautrix-${name}",
-      registrationName ? name,
-      secretPrefix ? lib.toUpper registrationName,
-      schema ? "bridgev2",
-      executable ? "mautrix-${name}",
-      description,
-      packageOption ? lib.mkPackageOption pkgs "mautrix-${name}" { },
-      defaultDataDir ? "/var/lib/${serviceName}",
-      defaultDataDirText ? lib.literalExpression ''"${defaultDataDir}"'',
-      allowRelativeDataDir ? false,
-      defaultSettings ? { },
-      settingsDescription,
-      settingsExample ? null,
-      settingsDefaultText ? null,
-      extraPackages ? [ ],
-      extraAssertions ? [ ],
-      extraWarnings ? [ ],
-      meta,
-    }:
+    args:
     let
+      inherit (bridgeDefaults args) nixosConfig serviceName meta;
       bridgeCfg = nixosConfig.services.${serviceName};
+      bridge = args // {
+        inherit bridgeCfg;
+      };
     in
     {
-      options.services.${serviceName} = mkBridgeOptions {
-        inherit
-          nixosConfig
-          bridgeCfg
-          name
-          serviceName
-          registrationName
-          secretPrefix
-          schema
-          description
-          packageOption
-          defaultDataDir
-          defaultDataDirText
-          allowRelativeDataDir
-          defaultSettings
-          settingsDescription
-          settingsExample
-          settingsDefaultText
-          ;
-      };
+      options.services.${serviceName} = mkBridgeOptions bridge;
 
       config = lib.mkIf bridgeCfg.enable (
         lib.mkMerge [
           {
             services.${serviceName}.settings.homeserver = defaultHomeserverSettings nixosConfig;
           }
-          (mkBridgesConfig [
-            {
-              inherit
-                nixosConfig
-                bridgeCfg
-                name
-                serviceName
-                registrationName
-                secretPrefix
-                schema
-                executable
-                description
-                extraPackages
-                extraAssertions
-                extraWarnings
-                ;
-            }
-          ])
+          (mkBridgesConfig [ bridge ])
         ]
       );
 
@@ -755,10 +742,7 @@ let
 in
 {
   inherit
-    defaultDependencies
     defaultHomeserverSettings
-    format
-    logging
     mkBridge
     mkBridgesConfig
     mkBridgeOptions
diff --git a/nixos/modules/services/matrix/mautrix/discord.md b/nixos/modules/services/matrix/mautrix/discord.md
index ac91aeae9e88..82def47d8349 100644
--- a/nixos/modules/services/matrix/mautrix/discord.md
+++ b/nixos/modules/services/matrix/mautrix/discord.md
@@ -8,21 +8,12 @@
 
 ## Basic Usage {#module-services-mautrix-discord-basic-usage}
 
-The common setup is to enable the bridge, point it at your homeserver, and set the permissions you want to allow:
-
-1. Set `services.mautrix-discord.enable` to `true`.
-2. Set `services.mautrix-discord.settings.homeserver.address` to the client API URL and `services.mautrix-discord.settings.homeserver.domain` to the Matrix server name. Both are detected for a default local Synapse or Conduit installation.
-3. Override `services.mautrix-discord.settings.bridge.permissions` if the default relay permissions do not fit your deployment.
-
-The module provides sensible defaults for the appservice listener, registration tokens, and relay permissions.
-
 ### Basic Example {#module-services-mautrix-discord-basic-example}
 
 ```nix
 {
   services.mautrix-discord = {
     enable = true;
-    registerToSynapse = true;
     settings = {
       homeserver = {
         address = "http://localhost:8008";
@@ -37,6 +28,11 @@ The module provides sensible defaults for the appservice listener, registration
 }
 ```
 
+For a default local Synapse or Conduit installation, the module detects the
+client API URL and Matrix server name. Otherwise, set `homeserver.address` and
+`homeserver.domain` explicitly. The permissions in the example replace the
+default wildcard relay permission.
+
 ### Server Defaults {#module-services-mautrix-discord-server-defaults}
 
 By default, the bridge listens on `127.0.0.1:29334` and generates its appservice tokens automatically. If Synapse runs on another host, set `settings.appservice.hostname` to the bridge interface it can reach and `settings.appservice.address` to the URL Synapse should use.
diff --git a/nixos/modules/services/matrix/mautrix/generate-registration.sh b/nixos/modules/services/matrix/mautrix/generate-registration.sh
index 2420fcde83ce..b5cf647d3188 100644
--- a/nixos/modules/services/matrix/mautrix/generate-registration.sh
+++ b/nixos/modules/services/matrix/mautrix/generate-registration.sh
@@ -8,6 +8,11 @@ legacy_registration="$7"
 registration_group="$8"
 legacy_sender="$9"
 
+configured_filter='
+  def configured: . != null and . != "" and . != "generate"
+    and . != "This value is generated when generating the registration";
+'
+
 umask 0077
 state_dir=$PWD
 stage=$(mktemp -d "$state_dir/.stage.XXXXXXXX")
@@ -47,9 +52,7 @@ if [ -f "$previous_registration" ]; then
     keep_sender=true
   fi
   # shellcheck disable=SC2016
-  yq -sY '
-    def configured: . != null and . != "" and . != "generate"
-      and . != "This value is generated when generating the registration";
+  yq -sY "$configured_filter"'
     .[1] as $registration | .[0]
     | if (.appservice.as_token | configured) then . else .appservice.as_token = $registration.as_token end
     | if (.appservice.hs_token | configured) then . else .appservice.hs_token = $registration.hs_token end
@@ -66,9 +69,7 @@ cp config.yaml config-registration.yaml
 # shellcheck disable=SC2016
 yq -sY \
   --argjson keep_sender "$keep_sender" \
-  --argjson rate_limited "$rate_limited" '
-  def configured: . != null and . != "" and . != "generate"
-    and . != "This value is generated when generating the registration";
+  --argjson rate_limited "$rate_limited" "$configured_filter"'
   .[0] as $config | .[1] as $new_reg | .[2] as $old_reg | $new_reg
   | if ($config.appservice.as_token | configured) then .as_token = $config.appservice.as_token else . end
   | if ($config.appservice.hs_token | configured) then .hs_token = $config.appservice.hs_token else . end
