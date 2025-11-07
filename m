From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/quorum: drop
Date: Fri, 07 Nov 2025 16:24:39 +0000
Message-ID: <459502.patch.561052419406@nixpkgs.nixlore.dev>
In-Reply-To: <459502@nixpkgs.nixlore.dev>
References: <459502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459502/commits/561052419406d86a58ef61200c283573a240141a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quorum package has been broken since October 2024 [1], upstream's
most recent code change was in June 2024 [2], and the project
website [3] returns an error.

[1] https://hydra.nixos.org/build/311786489
[2] https://github.com/Consensys/quorum/commits/master/
[3] https://www.goquorum.com/
---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 nixos/modules/services/networking/quorum.nix  | 250 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/quorum.nix                        | 103 --------
 6 files changed, 5 insertions(+), 355 deletions(-)
 delete mode 100644 nixos/modules/services/networking/quorum.nix
 delete mode 100644 nixos/tests/quorum.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 0b53ba5cd2a2..d9b2a8c3f8c8 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -277,6 +277,8 @@
 
 - `services.gateone` has been removed as the package was removed such that it does not work.
 
+- `services.quorum` has been removed as the `quorum` package was broken and abandoned upstream.
+
 - `teleport` has been upgraded from major version 17 to major version 18.
 Refer to [upstream upgrade instructions](https://goteleport.com/docs/upgrading/overview/)
 and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b7c5b0d507f9..d0937a501807 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1320,7 +1320,6 @@
   ./services/networking/pyload.nix
   ./services/networking/quassel.nix
   ./services/networking/quicktun.nix
-  ./services/networking/quorum.nix
   ./services/networking/r53-ddns.nix
   ./services/networking/radicale.nix
   ./services/networking/radvd.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index d500d5df8963..66e58ce59803 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -244,6 +244,9 @@ in
       "services"
       "quagga"
     ] "the corresponding package has been removed from nixpkgs")
+    (mkRemovedOptionModule [ "services" "quorum" ] ''
+      The corresponding package was broken, abandoned upstream and thus removed from nixpkgs.
+    '')
     (mkRemovedOptionModule [
       "services"
       "railcar"
diff --git a/nixos/modules/services/networking/quorum.nix b/nixos/modules/services/networking/quorum.nix
deleted file mode 100644
index d86d32bc2de4..000000000000
--- a/nixos/modules/services/networking/quorum.nix
+++ /dev/null
@@ -1,250 +0,0 @@
-{
-  config,
-  options,
-  pkgs,
-  lib,
-  ...
-}:
-let
-
-  inherit (lib)
-    mkEnableOption
-    mkIf
-    mkOption
-    literalExpression
-    types
-    optionalString
-    ;
-
-  cfg = config.services.quorum;
-  opt = options.services.quorum;
-  dataDir = "/var/lib/quorum";
-  genesisFile = pkgs.writeText "genesis.json" (builtins.toJSON cfg.genesis);
-  staticNodesFile = pkgs.writeText "static-nodes.json" (builtins.toJSON cfg.staticNodes);
-
-in
-{
-  options = {
-
-    services.quorum = {
-      enable = mkEnableOption "Quorum blockchain daemon";
-
-      user = mkOption {
-        type = types.str;
-        default = "quorum";
-        description = "The user as which to run quorum.";
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = cfg.user;
-        defaultText = literalExpression "config.${opt.user}";
-        description = "The group as which to run quorum.";
-      };
-
-      port = mkOption {
-        type = types.port;
-        default = 21000;
-        description = "Override the default port on which to listen for connections.";
-      };
-
-      nodekeyFile = mkOption {
-        type = types.path;
-        default = "${dataDir}/nodekey";
-        description = "Path to the nodekey.";
-      };
-
-      staticNodes = mkOption {
-        type = types.listOf types.str;
-        default = [ ];
-        example = [
-          "enode://dd333ec28f0a8910c92eb4d336461eea1c20803eed9cf2c056557f986e720f8e693605bba2f4e8f289b1162e5ac7c80c914c7178130711e393ca76abc1d92f57@0.0.0.0:30303?discport=0"
-        ];
-        description = "List of validator nodes.";
-      };
-
-      privateconfig = mkOption {
-        type = types.str;
-        default = "ignore";
-        description = "Configuration of privacy transaction manager.";
-      };
-
-      syncmode = mkOption {
-        type = types.enum [
-          "fast"
-          "full"
-          "light"
-        ];
-        default = "full";
-        description = "Blockchain sync mode.";
-      };
-
-      blockperiod = mkOption {
-        type = types.int;
-        default = 5;
-        description = "Default minimum difference between two consecutive block's timestamps in seconds.";
-      };
-
-      permissioned = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Allow only a defined list of nodes to connect.";
-      };
-
-      rpc = {
-        enable = mkOption {
-          type = types.bool;
-          default = true;
-          description = "Enable RPC interface.";
-        };
-
-        address = mkOption {
-          type = types.str;
-          default = "0.0.0.0";
-          description = "Listening address for RPC connections.";
-        };
-
-        port = mkOption {
-          type = types.port;
-          default = 22004;
-          description = "Override the default port on which to listen for RPC connections.";
-        };
-
-        api = mkOption {
-          type = types.str;
-          default = "admin,db,eth,debug,miner,net,shh,txpool,personal,web3,quorum,istanbul";
-          description = "API's offered over the HTTP-RPC interface.";
-        };
-      };
-
-      ws = {
-        enable = mkOption {
-          type = types.bool;
-          default = true;
-          description = "Enable WS-RPC interface.";
-        };
-
-        address = mkOption {
-          type = types.str;
-          default = "0.0.0.0";
-          description = "Listening address for WS-RPC connections.";
-        };
-
-        port = mkOption {
-          type = types.port;
-          default = 8546;
-          description = "Override the default port on which to listen for WS-RPC connections.";
-        };
-
-        api = mkOption {
-          type = types.str;
-          default = "admin,db,eth,debug,miner,net,shh,txpool,personal,web3,quorum,istanbul";
-          description = "API's offered over the WS-RPC interface.";
-        };
-
-        origins = mkOption {
-          type = types.str;
-          default = "*";
-          description = "Origins from which to accept websockets requests";
-        };
-      };
-
-      genesis = mkOption {
-        type = types.nullOr types.attrs;
-        default = null;
-        example = literalExpression ''
-          {
-                   alloc = {
-                     a47385db68718bdcbddc2d2bb7c54018066ec111 = {
-                       balance = "1000000000000000000000000000";
-                     };
-                   };
-                   coinbase = "0x0000000000000000000000000000000000000000";
-                   config = {
-                     byzantiumBlock = 4;
-                     chainId = 494702925;
-                     eip150Block = 2;
-                     eip155Block = 3;
-                     eip158Block = 3;
-                     homesteadBlock = 1;
-                     isQuorum = true;
-                     istanbul = {
-                       epoch = 30000;
-                       policy = 0;
-                     };
-                   };
-                   difficulty = "0x1";
-                   extraData = "0x0000000000000000000000000000000000000000000000000000000000000000f85ad59438f0508111273d8e482f49410ca4078afc86a961b8410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0";
-                   gasLimit = "0x2FEFD800";
-                   mixHash = "0x63746963616c2062797a616e74696e65201111756c7420746f6c6572616e6365";
-                   nonce = "0x0";
-                   parentHash = "0x0000000000000000000000000000000000000000000000000000000000000000";
-                   timestamp = "0x00";
-                   }'';
-        description = "Blockchain genesis settings.";
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.quorum ];
-    systemd.tmpfiles.rules = [
-      "d '${dataDir}' 0770 '${cfg.user}' '${cfg.group}' - -"
-    ];
-    systemd.services.quorum = {
-      description = "Quorum daemon";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = {
-        PRIVATE_CONFIG = "${cfg.privateconfig}";
-      };
-      preStart = ''
-        if [ ! -d ${dataDir}/geth ]; then
-          if [ ! -d ${dataDir}/keystore ]; then
-            echo ERROR: You need to create a wallet before initializing your genesis file, run:
-            echo   # su -s /bin/sh - quorum
-            echo   $ geth --datadir ${dataDir} account new
-            echo and configure your genesis file accordingly.
-            exit 1;
-          fi
-          ln -s ${staticNodesFile} ${dataDir}/static-nodes.json
-          ${pkgs.quorum}/bin/geth --datadir ${dataDir} init ${genesisFile}
-        fi
-      '';
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = ''
-          ${pkgs.quorum}/bin/geth \
-                      --nodiscover \
-                      --verbosity 5 \
-                      --nodekey ${cfg.nodekeyFile} \
-                      --istanbul.blockperiod ${toString cfg.blockperiod} \
-                      --syncmode ${cfg.syncmode} \
-                      ${optionalString (cfg.permissioned) "--permissioned"} \
-                      --mine --miner.threads 1 \
-                      ${optionalString (cfg.rpc.enable) "--rpc --rpcaddr ${cfg.rpc.address} --rpcport ${toString cfg.rpc.port} --rpcapi ${cfg.rpc.api}"} \
-                      ${optionalString (cfg.ws.enable) "--ws --ws.addr ${cfg.ws.address} --ws.port ${toString cfg.ws.port} --ws.api ${cfg.ws.api} --ws.origins ${cfg.ws.origins}"} \
-                      --emitcheckpoints \
-                      --datadir ${dataDir} \
-                      --port ${toString cfg.port}'';
-        Restart = "on-failure";
-
-        # Hardening measures
-        PrivateTmp = "true";
-        ProtectSystem = "full";
-        NoNewPrivileges = "true";
-        PrivateDevices = "true";
-        MemoryDenyWriteExecute = "true";
-      };
-    };
-    users.users.${cfg.user} = {
-      name = cfg.user;
-      group = cfg.group;
-      description = "Quorum daemon user";
-      home = dataDir;
-      isSystemUser = true;
-    };
-    users.groups.${cfg.group} = { };
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 511e2101fa7b..16713f34203d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1294,7 +1294,6 @@ in
   quake3 = runTest ./quake3.nix;
   quicktun = runTest ./quicktun.nix;
   quickwit = runTest ./quickwit.nix;
-  quorum = runTest ./quorum.nix;
   rabbitmq = runTest ./rabbitmq.nix;
   radarr = runTest ./radarr.nix;
   radicale = runTest ./radicale.nix;
diff --git a/nixos/tests/quorum.nix b/nixos/tests/quorum.nix
deleted file mode 100644
index 0e67f3564070..000000000000
--- a/nixos/tests/quorum.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{ pkgs, ... }:
-let
-  keystore = {
-    address = "9377bc3936de934c497e22917b81aa8774ac3bb0";
-    crypto = {
-      cipher = "aes-128-ctr";
-      ciphertext = "ad8341d8ef225650403fd366c955f41095e438dd966a3c84b3d406818c1e366c";
-      cipherparams = {
-        iv = "2a09f7a72fd6dff7c43150ff437e6ac2";
-      };
-      kdf = "scrypt";
-      kdfparams = {
-        dklen = 32;
-        n = 262144;
-        p = 1;
-        r = 8;
-        salt = "d1a153845bb80cd6274c87c5bac8ac09fdfac5ff131a6f41b5ed319667f12027";
-      };
-      mac = "a9621ad88fa1d042acca6fc2fcd711f7e05bfbadea3f30f379235570c8e270d3";
-    };
-    id = "89e847a3-1527-42f6-a321-77de0a14ce02";
-    version = 3;
-  };
-  keystore-file = pkgs.writeText "keystore-file" (builtins.toJSON keystore);
-in
-{
-  name = "quorum";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ mmahut ];
-  };
-
-  nodes = {
-    machine =
-      { ... }:
-      {
-        services.quorum = {
-          enable = true;
-          permissioned = false;
-          staticNodes = [
-            "enode://dd333ec28f0a8910c92eb4d336461eea1c20803eed9cf2c056557f986e720f8e693605bba2f4e8f289b1162e5ac7c80c914c7178130711e393ca76abc1d92f57@0.0.0.0:30303?discport=0"
-          ];
-          genesis = {
-            alloc = {
-              "189d23d201b03ae1cf9113672df29a5d672aefa3" = {
-                balance = "0x446c3b15f9926687d2c40534fdb564000000000000";
-              };
-              "44b07d2c28b8ed8f02b45bd84ac7d9051b3349e6" = {
-                balance = "0x446c3b15f9926687d2c40534fdb564000000000000";
-              };
-              "4c1ccd426833b9782729a212c857f2f03b7b4c0d" = {
-                balance = "0x446c3b15f9926687d2c40534fdb564000000000000";
-              };
-              "7ae555d0f6faad7930434abdaac2274fd86ab516" = {
-                balance = "0x446c3b15f9926687d2c40534fdb564000000000000";
-              };
-              c1056df7c02b6f1a353052eaf0533cc7cb743b52 = {
-                balance = "0x446c3b15f9926687d2c40534fdb564000000000000";
-              };
-            };
-            coinbase = "0x0000000000000000000000000000000000000000";
-            config = {
-              byzantiumBlock = 1;
-              chainId = 10;
-              eip150Block = 1;
-              eip150Hash = "0x0000000000000000000000000000000000000000000000000000000000000000";
-              eip155Block = 1;
-              eip158Block = 1;
-              homesteadBlock = 1;
-              isQuorum = true;
-              istanbul = {
-                epoch = 30000;
-                policy = 0;
-              };
-            };
-            difficulty = "0x1";
-            extraData = "0x0000000000000000000000000000000000000000000000000000000000000000f8aff869944c1ccd426833b9782729a212c857f2f03b7b4c0d94189d23d201b03ae1cf9113672df29a5d672aefa39444b07d2c28b8ed8f02b45bd84ac7d9051b3349e694c1056df7c02b6f1a353052eaf0533cc7cb743b52947ae555d0f6faad7930434abdaac2274fd86ab516b8410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0";
-            gasLimit = "0xe0000000";
-            gasUsed = "0x0";
-            mixHash = "0x63746963616c2062797a616e74696e65206661756c7420746f6c6572616e6365";
-            nonce = "0x0";
-            number = "0x0";
-            parentHash = "0x0000000000000000000000000000000000000000000000000000000000000000";
-            timestamp = "0x5cffc201";
-          };
-        };
-      };
-  };
-
-  testScript = ''
-    start_all()
-    machine.succeed("mkdir -p /var/lib/quorum/keystore")
-    machine.succeed(
-        'cp ${keystore-file} /var/lib/quorum/keystore/UTC--2020-03-23T11-08-34.144812212Z--${keystore.address}'
-    )
-    machine.succeed(
-        "echo fe2725c4e8f7617764b845e8d939a65c664e7956eb47ed7d934573f16488efc1 > /var/lib/quorum/nodekey"
-    )
-    machine.succeed("systemctl restart quorum")
-    machine.wait_for_unit("quorum.service")
-    machine.sleep(15)
-    machine.succeed('geth attach /var/lib/quorum/geth.ipc --exec "eth.accounts" | grep ${keystore.address}')
-  '';
-}
