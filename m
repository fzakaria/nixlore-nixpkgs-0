From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/orb: init
Date: Sun, 03 Aug 2025 15:03:48 +0000
Message-ID: <430663.patch.2be17c14c22e@nixpkgs.nixlore.dev>
In-Reply-To: <430663@nixpkgs.nixlore.dev>
References: <430663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430663/commits/2be17c14c22e5efbf4a4bb91acecd1c79c3b443a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/networking/orb.nix | 92 +++++++++++++++++++++++
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/orb.nix                       | 20 +++++
 pkgs/by-name/or/orb/package.nix           |  2 +
 5 files changed, 116 insertions(+)
 create mode 100644 nixos/modules/services/networking/orb.nix
 create mode 100644 nixos/tests/orb.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eb52b87a22b5..7cc35a42de76 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1278,6 +1278,7 @@
   ./services/networking/openconnect.nix
   ./services/networking/opengfw.nix
   ./services/networking/openvpn.nix
+  ./services/networking/orb.nix
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
   ./services/networking/pdns-recursor.nix
diff --git a/nixos/modules/services/networking/orb.nix b/nixos/modules/services/networking/orb.nix
new file mode 100644
index 000000000000..1cbbdd3b2a50
--- /dev/null
+++ b/nixos/modules/services/networking/orb.nix
@@ -0,0 +1,92 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.orb;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    gepbird
+  ];
+
+  options.services.orb = {
+    enable = lib.mkEnableOption "orb sensor";
+
+    package = lib.mkPackageOption pkgs "orb" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      pkgs.orb
+    ];
+
+    systemd.services.orb = {
+      description = "Orb Sensor Service";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = "${lib.getExe cfg.package} sensor";
+        StateDirectory = "orb";
+        WorkingDirectory = "/var/lib/orb";
+
+        AmbientCapabilities = [
+          "CAP_NET_RAW"
+        ];
+
+        # TODO
+        # Hardening
+        #CapabilityBoundingSet = "";
+        #DeviceAllow = "";
+        #DevicePolicy = "closed";
+        ##IPAddressDeny = "any"; # provides the service through network
+        #LockPersonality = true;
+        #MemoryDenyWriteExecute = true;
+        #NoNewPrivileges = true;
+        #PrivateDevices = true;
+        #PrivateNetwork = false; # provides the service through network
+        #PrivateTmp = true;
+        #PrivateUsers = true;
+        #ProcSubset = "pid";
+        #ProtectClock = true;
+        #ProtectControlGroups = true;
+        #ProtectHome = true;
+        #ProtectHostname = true;
+        #ProtectKernelLogs = true;
+        #ProtectKernelModules = true;
+        #ProtectKernelTunables = true;
+        #ProtectProc = "invisible";
+        #ProtectSystem = "strict";
+        #ReadWritePaths = [ cfg.dataDir ];
+        #RemoveIPC = true;
+        #RestrictAddressFamilies = [
+        #  "AF_INET"
+        #  "AF_INET6"
+        #];
+        #RestrictNamespaces = true;
+        #RestrictRealtime = true;
+        #RestrictSUIDSGID = true;
+        #SystemCallArchitectures = "native";
+        #SystemCallFilter = lib.concatStringsSep " " [
+        #  "~"
+        #  "@clock"
+        #  "@cpu-emulation"
+        #  "@debug"
+        #  "@module"
+        #  "@mount"
+        #  "@obsolete"
+        #  "@privileged"
+        #  "@raw-io"
+        #  "@reboot"
+        #  "@resources"
+        #  "@swap"
+        #];
+        #UMask = "0077";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76867b74b49d..c58d80c6c477 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1110,6 +1110,7 @@ in
   openvswitch = runTest ./openvswitch.nix;
   optee = handleTestOn [ "aarch64-linux" ] ./optee.nix { };
   orangefs = runTest ./orangefs.nix;
+  orb = runTest ./orb.nix;
   os-prober = handleTestOn [ "x86_64-linux" ] ./os-prober.nix { };
   osquery = handleTestOn [ "x86_64-linux" ] ./osquery.nix { };
   osrm-backend = runTest ./osrm-backend.nix;
diff --git a/nixos/tests/orb.nix b/nixos/tests/orb.nix
new file mode 100644
index 000000000000..0ca0973082ed
--- /dev/null
+++ b/nixos/tests/orb.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+
+{
+  name = "orb";
+  meta.maintainers = with lib.maintainers; [
+    gepbird
+  ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.orb = {
+        enable = true;
+      };
+    };
+
+  testScript = ''
+    # TODO: can this be done offline?
+  '';
+}
diff --git a/pkgs/by-name/or/orb/package.nix b/pkgs/by-name/or/orb/package.nix
index 086c3a5fad56..756fc21589ed 100644
--- a/pkgs/by-name/or/orb/package.nix
+++ b/pkgs/by-name/or/orb/package.nix
@@ -5,6 +5,7 @@
   dpkg,
   autoPatchelfHook,
   versionCheckHook,
+  nixosTests,
 }:
 
 let
@@ -50,6 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
+    tests = nixosTests.orb;
     updateScript = ./update.sh;
   };
 
