From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/peerbanhelper: init
Date: Thu, 18 Dec 2025 09:17:11 +0000
Message-ID: <471934.patch.e17ab30da57e@nixpkgs.nixlore.dev>
In-Reply-To: <471934@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934/commits/e17ab30da57ed049f5d76b35b4f43fa6a3dfc593
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module to manage the peerbanhelper service, along with a corresponding NixOS VM test.
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/peerbanhelper.nix     | 154 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/peerbanhelper.nix                 |  29 ++++
 4 files changed, 185 insertions(+)
 create mode 100644 nixos/modules/services/networking/peerbanhelper.nix
 create mode 100644 nixos/tests/peerbanhelper.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad943c98fc9b..39bd809661df 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1325,6 +1325,7 @@
   ./services/networking/pangolin.nix
   ./services/networking/pdns-recursor.nix
   ./services/networking/pdnsd.nix
+  ./services/networking/peerbanhelper.nix
   ./services/networking/picosnitch.nix
   ./services/networking/pihole-ftl.nix
   ./services/networking/pixiecore.nix
diff --git a/nixos/modules/services/networking/peerbanhelper.nix b/nixos/modules/services/networking/peerbanhelper.nix
new file mode 100644
index 000000000000..e70a1cbed194
--- /dev/null
+++ b/nixos/modules/services/networking/peerbanhelper.nix
@@ -0,0 +1,154 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.peerbanhelper;
+in
+{
+  options.services.peerbanhelper = {
+    enable = lib.mkEnableOption "PeerBanHelper service";
+    package = lib.mkPackageOption pkgs "peerbanhelper" { };
+
+    address = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "The address PeerBanHelper will listen on.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 9898;
+      description = "The port PeerBanHelper will listen on.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for the PeerBanHelper port.";
+    };
+
+    allowNetworkAdmin = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Whether to grant CAP_NET_ADMIN capability to the service.
+        This is necessary for features that interact with the system firewall.
+      '';
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        PBH_LOGLEVEL = "DEBUG";
+        PBH_API_TOKEN = "secret";
+      };
+      description = ''
+        Additional environment variables passed to the service.
+      '';
+    };
+
+    jvmOptions = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "-XX:+UseZGC"
+        "-XX:MaxRAMPercentage=85.0"
+      ];
+      description = "Options passed to the Java Virtual Machine.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+
+    systemd.services.peerbanhelper = {
+      description = "PeerBanHelper Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      environment = {
+        PBH_DATADIR = "/var/lib/peerbanhelper";
+        PBH_CONFIGDIR = "/var/lib/peerbanhelper/config";
+        PBH_LOGSDIR = "/var/log/peerbanhelper";
+        PBH_PORT = toString cfg.port;
+        PBH_SERVERADDRESS = cfg.address;
+        PBH_NOGUI = "true";
+        JDK_JAVA_OPTIONS = lib.concatStringsSep " " (
+          [ "-Djna.tmpdir=/run/peerbanhelper/jna" ] ++ cfg.jvmOptions
+        );
+      }
+      // cfg.environment;
+
+      serviceConfig =
+        let
+          needsPrivilegesForPort = cfg.port < 1024;
+
+          capabilities = [
+            ""
+          ]
+          ++ lib.optionals needsPrivilegesForPort [ "CAP_NET_BIND_SERVICE" ]
+          ++ lib.optionals cfg.allowNetworkAdmin [ "CAP_NET_ADMIN" ];
+
+          needsAnyPrivileges = needsPrivilegesForPort || cfg.allowNetworkAdmin;
+        in
+        {
+          DynamicUser = true;
+          StateDirectory = "peerbanhelper";
+          LogDirectory = "peerbanhelper";
+          CacheDirectory = "peerbanhelper";
+          RuntimeDirectory = "peerbanhelper";
+          WorkingDirectory = "/var/lib/peerbanhelper";
+
+          ExecStart = lib.getExe cfg.package;
+
+          CapabilityBoundingSet = capabilities;
+          AmbientCapabilities = capabilities;
+
+          SystemCallFilter = [ "@system-service" ];
+          SystemCallArchitectures = "native";
+
+          RestrictNamespaces = true;
+
+          PrivateUsers = !needsAnyPrivileges;
+
+          ProtectKernelLogs = true;
+          UMask = "0077";
+          ProcSubset = "all"; # for stat monitor in panel
+          ProtectProc = "invisible";
+
+          MemoryDenyWriteExecute = false; # JIT
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          DevicePolicy = "closed";
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectControlGroups = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+            "AF_NETLINK"
+          ];
+          RestrictRealtime = true;
+          LockPersonality = true;
+          RemoveIPC = true;
+          RestrictSUIDSGID = true;
+          NoNewPrivileges = true;
+        };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ Misaka13514 ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c1f95c651af9..e588293e36ca 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1207,6 +1207,7 @@ in
   password-option-override-ordering = runTest ./password-option-override-ordering.nix;
   patroni = handleTestOn [ "x86_64-linux" ] ./patroni.nix { };
   pdns-recursor = runTest ./pdns-recursor.nix;
+  peerbanhelper = runTest ./peerbanhelper.nix;
   peerflix = runTest ./peerflix.nix;
   peering-manager = runTest ./web-apps/peering-manager.nix;
   peertube = handleTestOn [ "x86_64-linux" ] ./web-apps/peertube.nix { };
diff --git a/nixos/tests/peerbanhelper.nix b/nixos/tests/peerbanhelper.nix
new file mode 100644
index 000000000000..b3bd00d68af6
--- /dev/null
+++ b/nixos/tests/peerbanhelper.nix
@@ -0,0 +1,29 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "peerbanhelper";
+
+  nodes.machine =
+    { ... }:
+    {
+      environment.systemPackages = with pkgs; [
+        curl
+      ];
+      services.peerbanhelper = {
+        enable = true;
+        port = 9898;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("peerbanhelper.service")
+    machine.wait_for_open_port(9898)
+    response = machine.succeed("curl -f http://localhost:9898")
+    if "PeerBanHelper" not in response:
+      raise Exception("WebUI did not return expected content")
+  '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ Misaka13514 ];
+  };
+}
