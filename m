From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slimevr-server: init
Date: Fri, 28 Nov 2025 20:18:55 +0000
Message-ID: <466042.patch.d142f89e6772@nixpkgs.nixlore.dev>
In-Reply-To: <466042@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042/commits/d142f89e6772321683db7f1c8f3ab2a655633073
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: inthesquarehole <queenofthestoneage@tutamail.com>
Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/hardware/slimevr-server.nix      | 41 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 nixos/modules/services/hardware/slimevr-server.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0e27de7945bf..b745a46a1d93 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -685,6 +685,7 @@
   ./services/hardware/sane_extra_backends/brscan5.nix
   ./services/hardware/sane_extra_backends/dsseries.nix
   ./services/hardware/scanservjs.nix
+  ./services/hardware/slimevr-server.nix
   ./services/hardware/spacenavd.nix
   ./services/hardware/supergfxd.nix
   ./services/hardware/tcsd.nix
diff --git a/nixos/modules/services/hardware/slimevr-server.nix b/nixos/modules/services/hardware/slimevr-server.nix
new file mode 100644
index 000000000000..19fa9e51dc9b
--- /dev/null
+++ b/nixos/modules/services/hardware/slimevr-server.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.slimevr-server;
+in
+{
+  options.services.slimevr-server = {
+    enable = mkEnableOption "the SlimeVR server";
+    package = mkPackageOption pkgs "slimevr-server" { };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open UDP port 6969 in the firewall for SlimeVR";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openFirewall { allowedUDPPorts = [ 6969 ]; };
+    systemd.services.slimevr-server = {
+      description = "SlimeVR Server";
+
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/slimevr-server run";
+        DynamicUser = true;
+        Restart = "on-failure";
+        RuntimeDirectory = "slimevr-server";
+      };
+    };
+  };
+}
