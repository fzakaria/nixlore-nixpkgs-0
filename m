From: "hddq" <git@hddq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/corosync-qnetd: init module
Date: Thu, 16 Jul 2026 01:53:47 +0000
Message-ID: <542432.patch.33cee85382a0@nixpkgs.nixlore.dev>
In-Reply-To: <542432@nixpkgs.nixlore.dev>
References: <542432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542432/commits/33cee85382a0f940f9de543c0c973a9a94236c34
X-GitHub-Login: hddq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.1 Pro)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/cluster/corosync-qnetd.nix       | 71 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/corosync-qnetd.nix                | 18 +++++
 pkgs/by-name/co/corosync-qdevice/package.nix  |  5 ++
 6 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/services/cluster/corosync-qnetd.nix
 create mode 100644 nixos/tests/corosync-qnetd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 6fcf94a99438..e6a9fdf5dbf3 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,8 @@
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
 
+- [corosync-qnetd](https://github.com/corosync/corosync-qdevice), a Corosync Qdevice network daemon used to provide a tie-breaking vote to a Corosync cluster. Available as [services.corosync-qnetd](#opt-services.corosync-qnetd.enable).
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7faed3befa22..268bc1c733fc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -496,6 +496,7 @@
   ./services/blockchain/ethereum/erigon.nix
   ./services/blockchain/ethereum/geth.nix
   ./services/blockchain/ethereum/lighthouse.nix
+  ./services/cluster/corosync-qnetd.nix
   ./services/cluster/corosync/default.nix
   ./services/cluster/druid/default.nix
   ./services/cluster/hadoop/default.nix
diff --git a/nixos/modules/services/cluster/corosync-qnetd.nix b/nixos/modules/services/cluster/corosync-qnetd.nix
new file mode 100644
index 000000000000..3c26cd5ead3e
--- /dev/null
+++ b/nixos/modules/services/cluster/corosync-qnetd.nix
@@ -0,0 +1,71 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.corosync-qnetd;
+in
+{
+  meta.maintainers = [ lib.maintainers.hddq ];
+
+  options.services.corosync-qnetd = {
+    enable = lib.mkEnableOption "Corosync Qdevice Network Daemon";
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the default port (5403) in the firewall
+        for the Corosync Qdevice Network Daemon.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      pkgs.corosync-qdevice
+      pkgs.nssTools
+    ];
+
+    users.groups.coroqnetd = { };
+    users.users.coroqnetd = {
+      isSystemUser = true;
+      group = "coroqnetd";
+      description = "Corosync QNetd daemon user";
+      home = "/var/lib/corosync-qnetd";
+    };
+
+    environment.etc."corosync/qnetd".source = "/var/lib/corosync-qnetd";
+
+    systemd.services.corosync-qnetd = {
+      description = "Corosync Qdevice Network Daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [
+        pkgs.nssTools
+        pkgs.corosync-qdevice
+      ];
+
+      serviceConfig = {
+        StateDirectory = "corosync-qnetd";
+        RuntimeDirectory = "corosync-qnetd";
+        ExecStartPre = [
+          "${pkgs.writeShellScript "corosync-qnetd-prestart" ''
+            if [ ! -f /var/lib/corosync-qnetd/nssdb/cert9.db ]; then
+              ${pkgs.corosync-qdevice}/bin/corosync-qnetd-certutil -i
+            fi
+          ''}"
+        ];
+        ExecStart = "${pkgs.corosync-qdevice}/bin/corosync-qnetd -f";
+        User = "coroqnetd";
+        Group = "coroqnetd";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 5403 ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6572801ddbc1..a6d447dd9e11 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -423,6 +423,7 @@ in
   convos = runTest ./convos.nix;
   coredns = runTest ./coredns.nix;
   corerad = runTest ./corerad.nix;
+  corosync-qnetd = runTest ./corosync-qnetd.nix;
   corteza = runTest ./corteza.nix;
   cosmic = runTest {
     imports = [ ./cosmic ];
diff --git a/nixos/tests/corosync-qnetd.nix b/nixos/tests/corosync-qnetd.nix
new file mode 100644
index 000000000000..63aa1b39ccd4
--- /dev/null
+++ b/nixos/tests/corosync-qnetd.nix
@@ -0,0 +1,18 @@
+{ pkgs, ... }:
+{
+  name = "corosync-qnetd";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ hddq ];
+
+  nodes.machine = {
+    services.corosync-qnetd.enable = true;
+    services.corosync-qnetd.openFirewall = true;
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("corosync-qnetd.service")
+    machine.wait_for_open_port(5403)
+    machine.succeed("corosync-qnetd-tool -s")
+  '';
+}
diff --git a/pkgs/by-name/co/corosync-qdevice/package.nix b/pkgs/by-name/co/corosync-qdevice/package.nix
index 9989c7693c39..0ec87527f3cb 100644
--- a/pkgs/by-name/co/corosync-qdevice/package.nix
+++ b/pkgs/by-name/co/corosync-qdevice/package.nix
@@ -10,6 +10,7 @@
   nspr,
   systemd,
   versionCheckHook,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -62,4 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "corosync-qdevice";
     platforms = lib.platforms.linux;
   };
+
+  passthru.tests = {
+    inherit (nixosTests) corosync-qnetd;
+  };
 })
