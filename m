From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/udp514-journal: add module
Date: Sat, 22 Aug 2026 20:22:09 +0000
Message-ID: <555498.patch.cb5c0c222197@nixpkgs.nixlore.dev>
In-Reply-To: <555498@nixpkgs.nixlore.dev>
References: <555498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555498/commits/cb5c0c2221977b81cf570b23e6b2e27a6067e44a
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1935fe4c97588012a41aa2cf2cb9d466999dcd3)
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/logging/udp514-journal.nix       | 95 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/udp514-journal.nix                | 25 +++++
 pkgs/by-name/ud/udp514-journal/package.nix    |  5 +-
 5 files changed, 126 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/logging/udp514-journal.nix
 create mode 100644 nixos/tests/udp514-journal.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 66b861ae96db..4a2b951d915e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -759,6 +759,7 @@
   ./services/logging/syslog-ng.nix
   ./services/logging/syslogd.nix
   ./services/logging/SystemdJournal2Gelf.nix
+  ./services/logging/udp514-journal.nix
   ./services/logging/ulogd.nix
   ./services/logging/vector.nix
   ./services/mail/automx2.nix
diff --git a/nixos/modules/services/logging/udp514-journal.nix b/nixos/modules/services/logging/udp514-journal.nix
new file mode 100644
index 000000000000..d403821fd1cc
--- /dev/null
+++ b/nixos/modules/services/logging/udp514-journal.nix
@@ -0,0 +1,95 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.udp514-journal;
+  description = "Forward syslog from network (udp/514) to journal";
+in
+{
+  options = {
+    services.udp514-journal = {
+      enable = lib.mkEnableOption "the udp514-journal systemd socket/service";
+
+      openFirewall = lib.mkEnableOption "" // {
+        description = "Whether to open the port in the firewall.";
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 514;
+        description = "Port to listen on";
+      };
+
+      package = lib.mkPackageOption pkgs "udp514-journal" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.sockets.udp514-journal = {
+      enable = true;
+      name = "udp514-journal.socket";
+      inherit description;
+      listenDatagrams = [ (builtins.toString cfg.port) ];
+      wantedBy = [ "sockets.target" ];
+    };
+
+    systemd.services.udp514-journal = {
+      enable = true;
+      name = "udp514-journal.service";
+      inherit description;
+      requires = [
+        "systemd-journald.socket"
+        "udp514-journal.socket"
+      ];
+      serviceConfig = {
+        Type = "notify";
+        Restart = "always";
+        ExecStart = "${cfg.package}/bin/udp514-journal";
+        DynamicUser = "on";
+        CapabilityBoundingSet = "";
+        AmbientCapabilities = "";
+        ProtectSystem = "strict";
+        ProtectHome = "on";
+        PrivateDevices = "on";
+        PrivateTmp = true;
+        PrivateUsers = "self";
+        PrivateNetwork = "on";
+        RestrictAddressFamilies = [ "AF_UNIX" ];
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        RestrictRealtime = true;
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        ProtectClock = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = "on";
+        ProtectControlGroups = "strict";
+        ProtectProc = "noaccess";
+        ProcSubset = "pid";
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        MemoryMax = "5M";
+        UMask = "0077";
+      };
+      confinement = {
+        enable = true;
+        binSh = null;
+      };
+    };
+
+    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ usovalx ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 829a36594524..09eb2c1af7bc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1756,6 +1756,7 @@ in
   ucarp = runTest ./ucarp.nix;
   udisks2 = runTest ./udisks2.nix;
   udp-over-tcp = runTest ./udp-over-tcp.nix;
+  udp514-journal = runTest ./udp514-journal.nix;
   ulogd = runTest ./ulogd/ulogd.nix;
   umami = runTest ./web-apps/umami.nix;
   umurmur = runTest ./umurmur.nix;
diff --git a/nixos/tests/udp514-journal.nix b/nixos/tests/udp514-journal.nix
new file mode 100644
index 000000000000..bf3252131f74
--- /dev/null
+++ b/nixos/tests/udp514-journal.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+{
+  name = "udp514-journal";
+  meta.maintainers = with lib.maintainers; [ usovalx ];
+
+  containers.machine = {
+    services.udp514-journal.enable = true;
+    environment.systemPackages = [ pkgs.netcat ];
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("udp514-journal.socket");
+
+    # send a test log entry via UDP, RFC 5424 format
+    machine.execute('echo "<34>1 2026-08-01T00:24:15.123+01:00 router01 - testing" | nc -w1 -u localhost 514')
+
+    machine.wait_until_succeeds('journalctl -u udp514-journal --grep "router01 - testing"', timeout = 60)
+  '';
+}
diff --git a/pkgs/by-name/ud/udp514-journal/package.nix b/pkgs/by-name/ud/udp514-journal/package.nix
index dde930b7e5ea..24b2fde56f61 100644
--- a/pkgs/by-name/ud/udp514-journal/package.nix
+++ b/pkgs/by-name/ud/udp514-journal/package.nix
@@ -4,7 +4,8 @@
   fetchFromGitHub,
   systemdLibs,
   pkg-config,
-  discount
+  discount,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  passthru.tests.nixos = nixosTests.udp514-journal;
+
   meta = with lib; {
     description = "Forward syslog from network (udp/514) to journal";
     homepage = "https://github.com/eworm-de/udp514-journal";
