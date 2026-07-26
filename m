From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/noctalia: init module
Date: Sun, 26 Jul 2026 18:22:29 +0000
Message-ID: <546022.patch.8e744057d6d1@nixpkgs.nixlore.dev>
In-Reply-To: <546022@nixpkgs.nixlore.dev>
References: <546022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546022/commits/8e744057d6d1720534cdedbb8458dae074fb727c
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/noctalia.nix   | 67 +++++++++++++++++++
 3 files changed, 70 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/noctalia.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d4b6c2ce9a16..327f329bee20 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,8 @@
 
 - [Nezha](https://github.com/nezhahq/nezha), a self-hosted, lightweight server and website monitoring and O&M tool. Available as [services.nezha](#opt-services.nezha.enable).
 
+- [Noctalia](https://noctalia.dev), a sleek and customizable desktop shell crafted for Wayland. Available as [programs.noctalia](#opt-programs.noctalia.enable).
+
 - [Watt](https://github.com/NotAShelf/watt), a CPU frequency and power management daemon for Linux. Available as [services.watt](#opt-services.watt.enable).
 
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ffe037697d95..30da5419a6fc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -358,6 +358,7 @@
   ./programs/wayland/mango.nix
   ./programs/wayland/miracle-wm.nix
   ./programs/wayland/niri.nix
+  ./programs/wayland/noctalia.nix
   ./programs/wayland/pinnacle.nix
   ./programs/wayland/river.nix
   ./programs/wayland/sway.nix
diff --git a/nixos/modules/programs/wayland/noctalia.nix b/nixos/modules/programs/wayland/noctalia.nix
new file mode 100644
index 000000000000..8230bb71f9e1
--- /dev/null
+++ b/nixos/modules/programs/wayland/noctalia.nix
@@ -0,0 +1,67 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.noctalia;
+in
+{
+  options.programs.noctalia = {
+    enable = lib.mkEnableOption "noctalia, a sleek and customizable desktop shell for Wayland";
+
+    package = lib.mkPackageOption pkgs "noctalia" { };
+
+    systemd = {
+      enable = lib.mkEnableOption "a systemd user service for noctalia";
+
+      target = lib.mkOption {
+        type = lib.types.str;
+        default = "graphical-session.target";
+        example = "hyprland-session.target";
+        description = ''
+          The systemd user target that will automatically start the noctalia service.
+        '';
+      };
+    };
+
+    recommendedServices.enable = lib.mkEnableOption "the services used by noctalia's integrations, namely NetworkManager, bluetooth, UPower and a power profile daemon";
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        systemd.user.services.noctalia = lib.mkIf cfg.systemd.enable {
+          description = "Noctalia Wayland desktop shell";
+          documentation = [ "https://docs.noctalia.dev/v5/" ];
+          partOf = [ cfg.systemd.target ];
+          after = [ cfg.systemd.target ];
+          wantedBy = [ cfg.systemd.target ];
+
+          enableDefaultPath = false;
+
+          serviceConfig = {
+            ExecStart = lib.getExe cfg.package;
+            Restart = "on-failure";
+          };
+        };
+      }
+
+      (lib.mkIf cfg.recommendedServices.enable {
+        networking.networkmanager.enable = lib.mkDefault true;
+        hardware.bluetooth.enable = lib.mkDefault true;
+        services.upower.enable = lib.mkDefault true;
+        services.power-profiles-daemon.enable = lib.mkDefault true;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [
+    samiser
+    pyrox0
+  ];
+}
