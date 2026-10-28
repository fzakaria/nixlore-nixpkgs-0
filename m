From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dcpomatic-server: init module
Date: Wed, 28 Oct 2026 17:43:14 +0000
Message-ID: <580154.patch.428b8ddd3100@nixpkgs.nixlore.dev>
In-Reply-To: <580154@nixpkgs.nixlore.dev>
References: <580154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580154/commits/428b8ddd3100bd1cb0c61fa2f58f11c8ad59c76f
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/video/dcpomatic-server.nix       | 71 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/dcpomatic-server.nix              | 17 +++++
 5 files changed, 92 insertions(+)
 create mode 100644 nixos/modules/services/video/dcpomatic-server.nix
 create mode 100644 nixos/tests/dcpomatic-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e0b4db29dd92..6bbb8ef6fb0a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -77,6 +77,8 @@
 
 - [UniFi Endpoint](https://ui.com/download/app/identity-desktop), Ubiquiti's UniFi Identity VPN and WiFi client. Available as [programs.unifi-endpoint](#opt-programs.unifi-endpoint.enable).
 
+- [DCP-o-matic Encoding Server](https://dcpomatic.com/manual/html/ch13.html), a parallel encoding server for DCP-o-matic 2. Available as [services.dcpomatic-server](#opt-services.dcpomatic-server.enable).
+
 - [devenv](https://devenv.sh/), fast, declarative, reproducible and composable developer environments. Available as [programs.devenv](#opt-programs.devenv.enable).
 
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e1ca580157d0..11bff8341a18 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1664,6 +1664,7 @@
   ./services/ttys/gpm.nix
   ./services/ttys/kmscon.nix
   ./services/video/broadcast-box.nix
+  ./services/video/dcpomatic-server.nix
   ./services/video/epgstation/default.nix
   ./services/video/frigate.nix
   ./services/video/go2rtc/default.nix
diff --git a/nixos/modules/services/video/dcpomatic-server.nix b/nixos/modules/services/video/dcpomatic-server.nix
new file mode 100644
index 000000000000..77ce3c5fcb9b
--- /dev/null
+++ b/nixos/modules/services/video/dcpomatic-server.nix
@@ -0,0 +1,71 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.dcpomatic-server;
+in
+{
+  meta.maintainers = with lib.maintainers; [ logn ];
+
+  options.services.dcpomatic-server = {
+    enable = lib.mkEnableOption "DCP-o-matic encoding server";
+
+    package = lib.mkPackageOption pkgs "dcpomatic" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to open the firewall for ports 6192/tcp and 6193/udp, which are required for
+        DCP-o-matic encoding servers to work.
+      '';
+    };
+
+    threads = lib.mkOption {
+      type = lib.types.nullOr lib.types.ints.positive;
+      default = null;
+      example = 6;
+      description = ''
+        Number of threads to use for encoding. If null, use DCP-o-matic's default, which is
+        typically the number of CPU cores.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 6192 ];
+      allowedUDPPorts = [ 6193 ];
+    };
+
+    systemd.services.dcpomatic-server = {
+      description = "DCP-o-matic encoding server";
+      wantedBy = [ "multi-user.target" ];
+
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.escapeShellArgs (
+          [
+            "${cfg.package}/bin/dcpomatic2_server_cli"
+            "--verbose"
+          ]
+          ++ lib.optionals (cfg.threads != null) [
+            "--threads"
+            (toString cfg.threads)
+          ]
+        );
+
+        Restart = "on-failure";
+        RestartSec = 5;
+        StateDirectory = "dcpomatic-server";
+        Environment = "HOME=/var/lib/dcpomatic-server";
+        PrivateTmp = true;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fb1f3cad637c..daff0e5df551 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -539,6 +539,7 @@ in
   dawarich = runTest ./web-apps/dawarich.nix;
   db-rest = runTest ./db-rest.nix;
   dconf = runTest ./dconf.nix;
+  dcpomatic-server = runTest ./dcpomatic-server.nix;
   ddns-updater = runTest ./ddns-updater.nix;
   deconz = runTest ./deconz.nix;
   deluge = runTest ./deluge.nix;
diff --git a/nixos/tests/dcpomatic-server.nix b/nixos/tests/dcpomatic-server.nix
new file mode 100644
index 000000000000..e13a2366aaa8
--- /dev/null
+++ b/nixos/tests/dcpomatic-server.nix
@@ -0,0 +1,17 @@
+{ lib, ... }:
+{
+  name = "dcpomatic-server";
+  meta.maintainers = with lib.maintainers; [ logn ];
+
+  nodes.machine = { ... }: {
+    services.dcpomatic-server = {
+      enable = true;
+      threads = 1;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("dcpomatic-server.service")
+    machine.wait_for_open_port(6192)
+  '';
+}
