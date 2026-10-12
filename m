From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/somewm: init module
Date: Mon, 12 Oct 2026 07:24:00 +0000
Message-ID: <573086.patch.cc7066e95b96@nixpkgs.nixlore.dev>
In-Reply-To: <573086@nixpkgs.nixlore.dev>
References: <573086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086/commits/cc7066e95b96eae0418a553d5ceeba47322e3c2e
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/somewm.nix     | 50 +++++++++++++++++++
 3 files changed, 53 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/somewm.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 42ae0a200831..3492be2c06fa 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -152,6 +152,8 @@
 
 - [Umbriel](https://docs.noctalia.dev/umbriel/), a Wayland compositor built on wlroots and SceneFX. Available as [programs.umbriel](#opt-programs.umbriel.enable).
 
+- [somewm](https://somewm.org), a Wayland compositor with an AwesomeWM-compatible Lua API, built on wlroots. Available as [programs.somewm](#opt-programs.somewm.enable).
+
 - [Rundeck](https://www.rundeck.com), Self-Service Operations [services.rundeck](#opt-services.rundeck.enable).
 
 - [yet-another-cloudwatch-exporter](https://github.com/prometheus-community/yet-another-cloudwatch-exporter), a Prometheus exporter for AWS CloudWatch metrics. Available as [services.prometheus.exporters.yace](#opt-services.prometheus.exporters.yace.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fbd0c931627a..8f52e326256a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -376,6 +376,7 @@
   ./programs/wayland/noctalia.nix
   ./programs/wayland/pinnacle.nix
   ./programs/wayland/river.nix
+  ./programs/wayland/somewm.nix
   ./programs/wayland/sway.nix
   ./programs/wayland/umbriel.nix
   ./programs/wayland/uwsm.nix
diff --git a/nixos/modules/programs/wayland/somewm.nix b/nixos/modules/programs/wayland/somewm.nix
new file mode 100644
index 000000000000..5f5667aa2fd5
--- /dev/null
+++ b/nixos/modules/programs/wayland/somewm.nix
@@ -0,0 +1,50 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.somewm;
+in
+{
+  options.programs.somewm = {
+    enable = lib.mkEnableOption "somewm, an AwesomeWM-compatible Wayland compositor";
+
+    package = lib.mkPackageOption pkgs "somewm" {
+      example = "pkgs.somewm.override { extraLuaPackages = ps: [ ps.luafilesystem ]; }";
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        services = {
+          displayManager.sessionPackages = [ cfg.package ];
+          gnome.gnome-keyring.enable = lib.mkDefault true;
+        };
+
+        xdg.portal = {
+          enable = lib.mkDefault true;
+
+          config.somewm = {
+            default = [
+              "gtk"
+            ];
+            "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
+            "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
+            "org.freedesktop.impl.portal.ScreenShot" = [ "wlr" ];
+            "org.freedesktop.impl.portal.Inhibit" = [ "gtk" ];
+          };
+        };
+      }
+
+      (import ./wayland-session.nix { inherit lib pkgs; })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ yvnth ];
+}
