From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/labgrid/exporter: init
Date: Sat, 06 Jun 2026 21:22:43 +0000
Message-ID: <528949.patch.f557457883f6@nixpkgs.nixlore.dev>
In-Reply-To: <528949@nixpkgs.nixlore.dev>
References: <528949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528949/commits/f557457883f65925467e1c9965544070a3667efb
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rouven Czerwinski <rouven@czerwinskis.de>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/development/labgrid/exporter.nix | 198 ++++++++++++++++++
 nixos/tests/labgrid.nix                       |  28 ++-
 3 files changed, 226 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/development/labgrid/exporter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1e72cd36c9bc..f2e3e87f1d08 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -610,6 +610,7 @@
   ./services/development/jupyter/default.nix
   ./services/development/jupyterhub/default.nix
   ./services/development/labgrid/coordinator.nix
+  ./services/development/labgrid/exporter.nix
   ./services/development/livebook.nix
   ./services/development/lorri.nix
   ./services/development/nixseparatedebuginfod2.nix
diff --git a/nixos/modules/services/development/labgrid/exporter.nix b/nixos/modules/services/development/labgrid/exporter.nix
new file mode 100644
index 000000000000..87f383a9e711
--- /dev/null
+++ b/nixos/modules/services/development/labgrid/exporter.nix
@@ -0,0 +1,198 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.labgrid.exporter;
+
+  resourcesConfigFile = lib.generators.toYAML { } cfg.resources;
+in
+{
+  meta = {
+    maintainers = with lib.maintainers; [
+      aiyion
+      emantor
+    ];
+  };
+
+  options = {
+    services.labgrid.exporter = {
+      enable = lib.mkEnableOption "Labgrid Exporter";
+
+      package = lib.mkPackageOption pkgs [ "python3Packages" "labgrid" ] { };
+
+      coordinatorAddress = lib.mkOption {
+        default = "[::1]";
+        type = lib.types.str;
+        description = "Address of the labgrid coordinator.";
+      };
+
+      coordinatorPort = lib.mkOption {
+        default = 20408;
+        type = lib.types.port;
+        description = "Coordinator port to connect to.";
+      };
+
+      debug = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Whether to enable debug mode.
+        '';
+      };
+
+      extraGroups = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ "dialout" ];
+        example = [
+          "adbusers"
+          "dialout"
+        ];
+        description = ''
+          Additional groups for the systemd service.
+        '';
+      };
+
+      extraPackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [
+          pkgs.ser2net
+          pkgs.microcom
+        ];
+        defaultText = lib.literalExpression "[ pkgs.ser2net pkgs.microcom ]";
+        description = "Extra packages available to the labgrid exporter.";
+        example = lib.literalExpression "[ pkgs.ser2net pkgs.usbsdmux ]";
+      };
+
+      isolated = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Whether to enable isolated mode (always request SSH forwards).
+        '';
+      };
+
+      name = lib.mkOption {
+        default = "";
+        type = lib.types.str;
+        description = "public name of this exporter (defaults to the system hostname)";
+      };
+
+      hostname = lib.mkOption {
+        default = "";
+        type = lib.types.str;
+        description = "hostname (or IP) published for accessing resources (defaults to the system hostname)";
+      };
+
+      useFQDN = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Whether to use the FQDN as announced hostname.
+        '';
+      };
+
+      resources = lib.mkOption {
+        type = with lib.types; attrsOf anything;
+        default = { };
+        description = ''
+          Structural resources.yaml configuration.
+          Refer to <ihttps://labgrid.readthedocs.io/en/latest/getting_started.html#exporter>
+          for details.
+        '';
+        example = lib.literalExpression ''
+          {
+            example-group = {
+              location = "example-location";
+              USBSerialPort = {
+                match = {
+                  ID_SERIAL_SHORT = "P-00-00682";
+                };
+              };
+              NetworkPowerPort = {
+                model = "netio";
+                host = "netio1";
+                index = 3;
+              };
+            };
+            example-group-2 = {
+              USBSerialPort = {
+                match = {
+                  ID_SERIAL_SHORT = "KSLAH2341J";
+                };
+              };
+            };
+          }
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # hostname and fqdn must not both be set
+    assertions = [
+      {
+        assertion = !cfg.useFQDN || "${cfg.hostname}" != "";
+        message = "The options services.labgrid.exporter.hostname and services.labgrid.exporter.useFQDN are mutually exclusive.";
+      }
+    ];
+
+    environment.etc."labgrid/exporter/resources.yml".text = resourcesConfigFile;
+
+    systemd.tmpfiles = {
+      rules = [
+        "d /var/cache/labgrid	1775	root	users	2d"
+      ];
+    };
+
+    systemd.services.labgrid-exporter = {
+      after = [ "network-online.target" ];
+      description = "Labgrid Exporter";
+      path = cfg.extraPackages;
+      serviceConfig = {
+        Environment = ''"PYTHONUNBUFFERED=1"'';
+        ExecStart = ''
+          ${lib.getBin cfg.package}/bin/labgrid-exporter \
+          ${lib.optionalString cfg.debug "--debug"} \
+          ${lib.optionalString cfg.isolated "--isolated"} \
+          --coordinator ${cfg.coordinatorAddress}:${toString cfg.coordinatorPort} \
+          ${lib.optionalString (cfg.name != "") "--name ${cfg.name}"} \
+          ${lib.optionalString (cfg.hostname != "") "--hostname ${cfg.hostname}"} \
+          ${lib.optionalString cfg.useFQDN "--fqdn"} \
+          /etc/labgrid/exporter/resources.yml'';
+        Restart = "on-failure";
+        SupplementaryGroups = cfg.extraGroups;
+        DynamicUser = "yes";
+        StateDirectory = "labgrid-exporter";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictRealtime = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6";
+        RestrictNamespaces = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+      };
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+    };
+  };
+}
diff --git a/nixos/tests/labgrid.nix b/nixos/tests/labgrid.nix
index 1b405dc0c51c..63ce87bd570a 100644
--- a/nixos/tests/labgrid.nix
+++ b/nixos/tests/labgrid.nix
@@ -22,6 +22,22 @@
       environment.systemPackages = [ pkgs.python3Packages.labgrid ];
     };
 
+  nodes.exporter =
+    { pkgs, ... }:
+    {
+      services.labgrid.exporter.enable = true;
+      services.labgrid.exporter.coordinatorAddress = "coordinator";
+      services.labgrid.exporter.name = "testexportername";
+      services.labgrid.exporter.resources = {
+        testgroup = {
+          location = "testlocation";
+          NetworkInterface = {
+            ifname = "lo";
+          };
+        };
+      };
+    };
+
   testScript =
     { nodes, ... }:
     #python
@@ -39,9 +55,14 @@
           coordinator.wait_for_unit("labgrid-coordinator.service")
           coordinator.wait_for_open_port(20408)
 
+      with subtest("Wait for exporter startup"):
+          exporter.start()
+          exporter.wait_for_unit("labgrid-exporter.service")
+
       with subtest("Connect from client"):
           client.start()
           out = client.succeed("labgrid-client resources")
+          assert_contains(out, "testexportername/testgroup/RemoteNetworkInterface")
 
       with subtest("Create place"):
           client.succeed("labgrid-client -p testplace create")
@@ -58,9 +79,14 @@
           out = client.succeed("labgrid-client places")
           assert_contains(out, "testplace")
 
-      with subtest("Check systemd hardening does not degrade unnoticed"):
+      with subtest("Check systemd hardening does not degrade unnoticed (coordinator)"):
           exact_threshold = 11
           out = coordinator.fail(f"systemd-analyze security labgrid-coordinator.service --threshold={exact_threshold-1}")
           out = coordinator.succeed(f"systemd-analyze security labgrid-coordinator.service --threshold={exact_threshold}")
+
+      with subtest("Check systemd hardening does not degrade unnoticed (exporter)"):
+          exact_threshold = 11
+          out = exporter.fail(f"systemd-analyze security labgrid-exporter.service --threshold={exact_threshold-1}")
+          out = exporter.succeed(f"systemd-analyze security labgrid-exporter.service --threshold={exact_threshold}")
     '';
 }
