From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/wasabibackend: drop
Date: Fri, 16 Oct 2026 10:49:31 +0000
Message-ID: <574796.patch.3a244bbb5415@nixpkgs.nixlore.dev>
In-Reply-To: <574796@nixpkgs.nixlore.dev>
References: <574796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574796/commits/3a244bbb54150920408fa7e0a72fa1b25cb06418
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   7 +
 .../services/networking/wasabibackend.nix     | 188 ------------------
 3 files changed, 7 insertions(+), 189 deletions(-)
 delete mode 100644 nixos/modules/services/networking/wasabibackend.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df184e2caec5..5cf9b4a1e8a0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1507,7 +1507,6 @@
   ./services/networking/veilid.nix
   ./services/networking/vsftpd.nix
   ./services/networking/vwifi.nix
-  ./services/networking/wasabibackend.nix
   ./services/networking/webhook.nix
   ./services/networking/websockify.nix
   ./services/networking/wg-access-server.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index dca8fabff596..580f49e1238f 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -393,6 +393,13 @@ in
       "services"
       "wakeonlan"
     ] "This module was removed in favor of enabling it with networking.interfaces.<name>.wakeOnLan")
+    (mkRemovedOptionModule
+      [
+        "services"
+        "wasabibackend"
+      ]
+      "This module was removed as the corresponding package was removed due to being unmaintained in nixpkgs."
+    )
     (mkRemovedOptionModule [
       "services"
       "winstone"
diff --git a/nixos/modules/services/networking/wasabibackend.nix b/nixos/modules/services/networking/wasabibackend.nix
deleted file mode 100644
index ed8d8f441555..000000000000
--- a/nixos/modules/services/networking/wasabibackend.nix
+++ /dev/null
@@ -1,188 +0,0 @@
-{
-  config,
-  lib,
-  options,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.services.wasabibackend;
-  opt = options.services.wasabibackend;
-
-  inherit (lib)
-    literalExpression
-    mkEnableOption
-    mkIf
-    mkOption
-    optionalAttrs
-    optionalString
-    types
-    ;
-
-  confOptions = {
-    BitcoinRpcConnectionString = "${cfg.rpc.user}:${cfg.rpc.password}";
-  }
-  // optionalAttrs (cfg.network == "mainnet") {
-    Network = "Main";
-    MainNetBitcoinP2pEndPoint = "${cfg.endpoint.ip}:${toString cfg.endpoint.port}";
-    MainNetBitcoinCoreRpcEndPoint = "${cfg.rpc.ip}:${toString cfg.rpc.port}";
-  }
-  // optionalAttrs (cfg.network == "testnet") {
-    Network = "TestNet";
-    TestNetBitcoinP2pEndPoint = "${cfg.endpoint.ip}:${toString cfg.endpoint.port}";
-    TestNetBitcoinCoreRpcEndPoint = "${cfg.rpc.ip}:${toString cfg.rpc.port}";
-  }
-  // optionalAttrs (cfg.network == "regtest") {
-    Network = "RegTest";
-    RegTestBitcoinP2pEndPoint = "${cfg.endpoint.ip}:${toString cfg.endpoint.port}";
-    RegTestBitcoinCoreRpcEndPoint = "${cfg.rpc.ip}:${toString cfg.rpc.port}";
-  };
-
-  configFile = pkgs.writeText "wasabibackend.conf" (builtins.toJSON confOptions);
-
-in
-{
-
-  options = {
-
-    services.wasabibackend = {
-      enable = mkEnableOption "Wasabi backend service";
-
-      dataDir = mkOption {
-        type = types.path;
-        default = "/var/lib/wasabibackend";
-        description = "The data directory for the Wasabi backend node.";
-      };
-
-      customConfigFile = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = "Defines the path to a custom configuration file that is copied to the user's directory. Overrides any config options.";
-      };
-
-      network = mkOption {
-        type = types.enum [
-          "mainnet"
-          "testnet"
-          "regtest"
-        ];
-        default = "mainnet";
-        description = "The network to use for the Wasabi backend service.";
-      };
-
-      endpoint = {
-        ip = mkOption {
-          type = types.str;
-          default = "127.0.0.1";
-          description = "IP address for P2P connection to bitcoind.";
-        };
-
-        port = mkOption {
-          type = types.port;
-          default = 8333;
-          description = "Port for P2P connection to bitcoind.";
-        };
-      };
-
-      rpc = {
-        ip = mkOption {
-          type = types.str;
-          default = "127.0.0.1";
-          description = "IP address for RPC connection to bitcoind.";
-        };
-
-        port = mkOption {
-          type = types.port;
-          default = 8332;
-          description = "Port for RPC connection to bitcoind.";
-        };
-
-        user = mkOption {
-          type = types.str;
-          default = "bitcoin";
-          description = "RPC user for the bitcoin endpoint.";
-        };
-
-        password = mkOption {
-          type = types.str;
-          default = "password";
-          description = "RPC password for the bitcoin endpoint. Warning: this is stored in cleartext in the Nix store! Use `configFile` or `passwordFile` if needed.";
-        };
-
-        passwordFile = mkOption {
-          type = types.nullOr types.path;
-          default = null;
-          description = "File that contains the password of the RPC user.";
-        };
-      };
-
-      user = mkOption {
-        type = types.str;
-        default = "wasabibackend";
-        description = "The user as which to run the wasabibackend node.";
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = cfg.user;
-        defaultText = literalExpression "config.${opt.user}";
-        description = "The group as which to run the wasabibackend node.";
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' 0770 '${cfg.user}' '${cfg.group}' - -"
-    ];
-
-    systemd.services.wasabibackend = {
-      description = "wasabibackend server";
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-      environment = {
-        DOTNET_PRINT_TELEMETRY_MESSAGE = "false";
-        DOTNET_CLI_TELEMETRY_OPTOUT = "true";
-      };
-      preStart = ''
-        mkdir -p ${cfg.dataDir}/.walletwasabi/backend
-        ${
-          if cfg.customConfigFile != null then
-            ''
-              cp -v ${cfg.customConfigFile} ${cfg.dataDir}/.walletwasabi/backend/Config.json
-            ''
-          else
-            ''
-              cp -v ${configFile} ${cfg.dataDir}/.walletwasabi/backend/Config.json
-              ${optionalString (cfg.rpc.passwordFile != null) ''
-                CONFIGTMP=$(mktemp)
-                cat ${cfg.dataDir}/.walletwasabi/backend/Config.json | ${pkgs.jq}/bin/jq --arg rpconnection "${cfg.rpc.user}:$(cat "${cfg.rpc.passwordFile}")" '. + { BitcoinRpcConnectionString: $rpconnection }' > $CONFIGTMP
-                mv $CONFIGTMP ${cfg.dataDir}/.walletwasabi/backend/Config.json
-              ''}
-            ''
-        }
-        chmod ug+w ${cfg.dataDir}/.walletwasabi/backend/Config.json
-      '';
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = "${pkgs.wasabibackend}/bin/WasabiBackend";
-        ProtectSystem = "full";
-      };
-    };
-
-    users.users.${cfg.user} = {
-      name = cfg.user;
-      group = cfg.group;
-      description = "wasabibackend daemon user";
-      home = cfg.dataDir;
-      isSystemUser = true;
-    };
-
-    users.groups.${cfg.group} = { };
-
-  };
-}
