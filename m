From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/p2pool: init module
Date: Wed, 23 Jul 2025 11:29:32 +0000
Message-ID: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
In-Reply-To: <427723@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723/commits/9a0604e2c4c2ccf00c3a88a40220e0101b81a59b
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/p2pool.nix  | 280 ++++++++++++++++++
 3 files changed, 283 insertions(+)
 create mode 100644 nixos/modules/services/networking/p2pool.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 571b5af82d89..907d0be36946 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
 
+- [P2Pool](https://github.com/SChernykh/p2pool), a decentralized mining pool for Monero. Available as [services.p2pool](#opt-services.p2pool.enable).
+
 - [Freescout](https://freescout.net/), a free, open source Helpdesk and shared mailbox. Available as [services.freescout](#opt-services.freescout.enable).
 
 - [Koito](https://koito.io/), a modern, themeable scrobbler that you can use with any program that scrobbles to a custom ListenBrainz URL. Available as [services.koito](#opt-services.koito.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1b7c62d6b643..d269faf96f6a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1356,6 +1356,7 @@
   ./services/networking/opkssh/opkssh.nix
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
+  ./services/networking/p2pool.nix
   ./services/networking/pangolin.nix
   ./services/networking/pdns-recursor.nix
   ./services/networking/pdnsd.nix
diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
new file mode 100644
index 000000000000..15bcbe22b17d
--- /dev/null
+++ b/nixos/modules/services/networking/p2pool.nix
@@ -0,0 +1,280 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.p2pool;
+in
+
+{
+  options = {
+    services.p2pool = {
+      enable = lib.mkEnableOption "Monero P2Pool node daemon";
+
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib/p2pool";
+        description = ''
+          The directory where p2pool stores its data files.
+        '';
+      };
+
+      sidechain = lib.mkOption {
+        type = lib.types.nullOr (
+          lib.types.enum [
+            "mini"
+            "nano"
+          ]
+        );
+        default = null;
+        description = ''
+          Which sidechain to mine on. (null for Main, "mini" or "nano" for the Mini and Nano chains.)
+        '';
+      };
+
+      package = lib.mkPackageOption pkgs "p2pool" { };
+
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = ''
+          The IP address of your Monero node.
+        '';
+      };
+
+      logLevel = lib.mkOption {
+        type = lib.types.ints.between 0 6;
+        default = 2;
+        description = ''
+          Log level for the P2Pool node. (Between 0 - 6)
+        '';
+      };
+
+      rpcPort = lib.mkOption {
+        type = lib.types.port;
+        default = 18081;
+        description = ''
+          Monero daemon RPC API port.
+        '';
+      };
+
+      zmqPort = lib.mkOption {
+        type = lib.types.port;
+        default = 18083;
+        description = ''
+          Monero daemon ZMQ pub port.
+        '';
+      };
+
+      socks5 = {
+        enable = lib.mkEnableOption "connecting to a SOCKS5 proxy for outgoing connections";
+
+        ip = lib.mkOption {
+          type = lib.types.str;
+          default = "127.0.0.1";
+          description = ''
+            IP address of the SOCKS5 proxy to connect to.
+          '';
+        };
+
+        port = lib.mkOption {
+          type = lib.types.port;
+          default = 9050;
+          description = ''
+            The port number of the SOCKS5 proxy.
+          '';
+        };
+      };
+
+      walletAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "";
+        description = ''
+          The Monero wallet address used for mining payouts.
+          It's recommended to store your wallet address in an environment file to avoid it being saved in the nix store.
+          See [](#opt-services.p2pool.environmentFile) for more details.
+        '';
+      };
+
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [
+          "--out-peers 12"
+          "--in-peers 8"
+        ];
+        description = ''
+          List of extra command-line arguments to be passed to the P2Pool daemon.
+        '';
+      };
+
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/var/lib/p2pool/p2pool.env";
+        description = ''
+          Path to an EnvironmentFile for the p2pool service as defined in {manpage}`systemd.exec(5)`.
+
+          Secrets may be passed to the service by specifying placeholder variables in the Nix config
+          and setting values in the environment file.
+
+          Example:
+
+          ```
+          # In environment file:
+          WALLET_ADDRESS=888tNkZrPN6JsEgekjMnABU4TBzc2Dt29EPAvkRxbANsAnjyPbb3iQ1YBRk1UXcdRsiKc9dhwMVgN5S9cQUiyoogDavup3H
+          ```
+
+          ```
+          # Service config
+          services.p2pool.walletAddress = "$WALLET_ADDRESS";
+          ```
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = lib.singleton {
+      assertion = cfg.walletAddress != "";
+      message = ''
+        A wallet address must be specified.
+        It's recommended to set `services.p2pool.walletAddress` to an environment variable of your choosing and provide
+        a filepath to `services.p2pool.environmentFile` with the corresponding variable and value.
+      '';
+    };
+
+    users.users.p2pool = {
+      isSystemUser = true;
+      group = "p2pool";
+      description = "P2Pool node user";
+      home = cfg.dataDir;
+      createHome = true;
+    };
+
+    users.groups.p2pool = { };
+
+    systemd.sockets.p2pool = {
+      description = "P2Pool Command Socket";
+      socketConfig = {
+        SocketUser = "p2pool";
+        SocketGroup = "p2pool";
+        ListenFIFO = "/run/p2pool/p2pool.control";
+        RemoveOnStop = true;
+        DirectoryMode = "0755";
+        SocketMode = "0666";
+      };
+    };
+
+    systemd.services.p2pool = {
+      description = "P2Pool node";
+      after = [
+        "network.target"
+        "system-modules-load.target"
+      ];
+      wants = [
+        "network.target"
+        "system-modules-load.target"
+      ];
+      wantedBy = [ "multi-user.target" ];
+      script = ''
+        ${lib.getExe cfg.package} \
+          --data-dir ${cfg.dataDir} \
+          --rpc-port ${toString cfg.rpcPort} \
+          --zmq-port ${toString cfg.zmqPort} \
+          --host ${cfg.host} \
+      ''
+      + "--loglevel ${toString cfg.logLevel}"
+      + "${lib.optionalString (cfg.sidechain == "mini") " \\\n --mini"}"
+      + "${lib.optionalString (cfg.sidechain == "nano") " \\\n --nano"}"
+      + "${lib.optionalString cfg.socks5.enable " \\\n--socks5 ${cfg.socks5.ip}:${toString cfg.socks5.port}"}"
+      + "${lib.optionalString (cfg.walletAddress != "") " \\\n--wallet ${cfg.walletAddress}"}"
+      + lib.optionalString (cfg.extraArgs != [ ]) (lib.strings.concatStringsSep " \\\n" cfg.extraArgs);
+
+      serviceConfig = {
+        Type = "exec";
+        User = "p2pool";
+        Group = "p2pool";
+        Restart = "always";
+        WorkingDirectory = cfg.dataDir;
+        TimeoutStop = 60;
+
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
+
+        StandardInput = "socket";
+        StandardOutput = "journal";
+        StandardError = "journal";
+
+        Sockets = [ "p2pool.socket" ];
+
+        ProtectSystem = "full";
+        ProtectHome = true;
+        PrivateTmp = "disconnected";
+        PrivateDevices = true;
+        PrivateMounts = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectProc = "ptraceable";
+        ProcSubset = "pid";
+        LockPersonality = true;
+        RestrictRealtime = true;
+        ProtectClock = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        SocketBindDeny = [
+          "ipv4:udp"
+          "ipv6:udp"
+        ];
+        CapabilityBoundingSet = [
+          "~CAP_BLOCK_SUSPEND"
+          "CAP_BPF"
+          "CAP_CHOWN"
+          "CAP_MKNOD"
+          "CAP_NET_RAW"
+          "CAP_PERFMON"
+          "CAP_SYS_BOOT"
+          "CAP_SYS_CHROOT"
+          "CAP_SYS_MODULE"
+          "CAP_SYS_PACCT"
+          "CAP_SYS_PTRACE"
+          "CAP_SYS_TIME"
+          "CAP_SYSLOG"
+          "CAP_WAKE_ALARM"
+        ];
+        SystemCallFilter = [
+          "~@chown:EPERM"
+          "@clock:EPERM"
+          "@cpu-emulation:EPERM"
+          "@debug:EPERM"
+          "@keyring:EPERM"
+          "@memlock:EPERM"
+          "@module:EPERM"
+          "@mount:EPERM"
+          "@obsolete:EPERM"
+          "@pkey:EPERM"
+          "@privileged:EPERM"
+          "@raw-io:EPERM"
+          "@reboot:EPERM"
+          "@sandbox:EPERM"
+          "@setuid:EPERM"
+          "@swap:EPERM"
+          "@timer:EPERM"
+        ];
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    JacoMalan1
+    jk
+  ];
+}
