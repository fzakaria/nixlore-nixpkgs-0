From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dux-calendar: add module
Date: Wed, 21 Oct 2026 06:48:46 +0000
Message-ID: <576705.patch.15ecbf27a7ae@nixpkgs.nixlore.dev>
In-Reply-To: <576705@nixpkgs.nixlore.dev>
References: <576705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705/commits/15ecbf27a7aef49a392043ddf6bd89e78ba37a32
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   | 11 ++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/dux-calendar.nix       | 54 +++++++++++++++++++
 3 files changed, 66 insertions(+)
 create mode 100644 nixos/modules/programs/dux-calendar.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index f1ce7f3963b9..a195ec51356c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,17 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Enable [Dux Calendar](#opt-programs.dux-calendar.enable):
+
+  ```nix
+  {
+    programs.dux-calendar.enable = true;
+  }
+  ```
+
+  Dux Calendar is a standalone calendar application with background sync and reminders.
+  Enable session startup with [programs.dux-calendar.systemd.enable](#opt-programs.dux-calendar.systemd.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9cf1b896a79c..5273b033d45f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -210,6 +210,7 @@
   ./programs/dmrconfig.nix
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
+  ./programs/dux-calendar.nix
   ./programs/dux-search.nix
   ./programs/ente-auth.nix
   ./programs/environment.nix
diff --git a/nixos/modules/programs/dux-calendar.nix b/nixos/modules/programs/dux-calendar.nix
new file mode 100644
index 000000000000..64d2f8c73cff
--- /dev/null
+++ b/nixos/modules/programs/dux-calendar.nix
@@ -0,0 +1,54 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.dux-calendar;
+in
+{
+  options.programs.dux-calendar = {
+    enable = lib.mkEnableOption "Dux Calendar, a standalone calendar application";
+
+    package = lib.mkPackageOption pkgs "dux-calendar" { };
+
+    quickshell.package = lib.mkPackageOption pkgs "quickshell" {
+      extraDescription = "The Quickshell package used to run the calendar interface.";
+    };
+
+    systemd = {
+      enable = lib.mkEnableOption "starting Dux Calendar with the graphical session";
+
+      target = lib.mkOption {
+        type = lib.types.str;
+        default = "graphical-session.target";
+        example = "wayland-session.target";
+        description = "The systemd user target that starts Dux Calendar.";
+      };
+
+      restartIfChanged = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to restart the Dux Calendar user service when its package or configuration changes.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+      cfg.quickshell.package
+    ];
+
+    systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
+    systemd.user.services.dcal = lib.mkIf cfg.systemd.enable {
+      wantedBy = [ cfg.systemd.target ];
+      restartIfChanged = cfg.systemd.restartIfChanged;
+      path = [ cfg.quickshell.package ];
+    };
+  };
+
+  meta.teams = [ lib.teams.danklinux ];
+}
