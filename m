From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/xtool: init
Date: Sun, 02 Aug 2026 19:15:49 +0000
Message-ID: <548520.patch.619cca8e8e88@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520/commits/619cca8e8e8840df58cdf155f7ce7efc0c4afa05
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/xtool.nix              | 40 +++++++++++++++++++
 3 files changed, 43 insertions(+)
 create mode 100644 nixos/modules/programs/xtool.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0e6e53e62a83..1651ab9f4c8e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -223,6 +223,8 @@
 
 - [Umbriel](https://docs.noctalia.dev/umbriel/), a Wayland compositor built on wlroots and SceneFX. Available as [programs.umbriel](#opt-programs.umbriel.enable).
 
+- [xtool](https://xtool.sh), a cross-platform Xcode replacement for building and deploying iOS apps. Available as [programs.xtool](#opt-programs.xtool.enable).
+
 - [Rundeck](https://www.rundeck.com), Self-Service Operations [services.rundeck](#opt-services.rundeck.enable).
 
 - [yet-another-cloudwatch-exporter](https://github.com/prometheus-community/yet-another-cloudwatch-exporter), a Prometheus exporter for AWS CloudWatch metrics. Available as [services.prometheus.exporters.yace](#opt-services.prometheus.exporters.yace.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f8cd9a19b488..680b5862f657 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -401,6 +401,7 @@
   ./programs/xscreensaver/sonar.nix
   ./programs/xscreensaver/xscreensaver.nix
   ./programs/xss-lock.nix
+  ./programs/xtool.nix
   ./programs/xwayland.nix
   ./programs/yazi.nix
   ./programs/ydotool.nix
diff --git a/nixos/modules/programs/xtool.nix b/nixos/modules/programs/xtool.nix
new file mode 100644
index 000000000000..473e8f84ba3d
--- /dev/null
+++ b/nixos/modules/programs/xtool.nix
@@ -0,0 +1,40 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.xtool;
+in
+{
+  options.programs.xtool = {
+    enable = lib.mkEnableOption "xtool, with usbmuxd for access to iOS devices";
+    package = lib.mkPackageOption pkgs "xtool" { };
+
+    sdk = {
+      enable = lib.mkEnableOption "the Darwin SDK built from Xcode, linked into each user's `~/.swiftpm`";
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = cfg.package.sdk;
+        defaultText = lib.literalExpression "config.programs.xtool.package.sdk";
+        description = ''
+          The Darwin SDK to link, built by the same xtool as {option}`programs.xtool.package`.
+          Xcode must be added to the Nix store manually.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.usbmuxd.enable = true;
+
+    # leaves an SDK installed with `xtool sdk install` alone
+    systemd.user.tmpfiles.rules = lib.mkIf cfg.sdk.enable [
+      "L %h/.swiftpm/swift-sdks/darwin.artifactbundle - - - - ${cfg.sdk.package}"
+    ];
+  };
+
+  meta.maintainers = pkgs.xtool.meta.maintainers;
+}
