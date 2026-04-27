From: "Xaver Wenhart" <git@xavwe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliphist: init module
Date: Mon, 27 Apr 2026 08:58:32 +0000
Message-ID: <513939.patch.05d4ad754054@nixpkgs.nixlore.dev>
In-Reply-To: <513939@nixpkgs.nixlore.dev>
References: <513939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513939/commits/05d4ad75405493bdc5bd1df023c340baf0475118
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/cliphist.nix      | 63 +++++++++++++++++++
 3 files changed, 66 insertions(+)
 create mode 100644 nixos/modules/services/misc/cliphist.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index b57dd6e1fa70..74a27f8c17ef 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -147,6 +147,8 @@
 
 - [porxie](https://codeberg.org/Blooym/porxie), a correct and efficient ATProto blob proxy for secure content delivery. Available as [services.porxie](#opt-services.porxie.enable).
 
+- [cliphist](https://github.com/sentriz/cliphist), a Wayland clipboard manager with image support. Available as [services.cliphist](#opt-services.cliphist.enable).
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 082c26f90560..0ebebd1fcffe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -838,6 +838,7 @@
   ./services/misc/cfdyndns.nix
   ./services/misc/cgminer.nix
   ./services/misc/clipcat.nix
+  ./services/misc/cliphist.nix
   ./services/misc/clipmenu.nix
   ./services/misc/confd.nix
   ./services/misc/conman.nix
diff --git a/nixos/modules/services/misc/cliphist.nix b/nixos/modules/services/misc/cliphist.nix
new file mode 100644
index 000000000000..55f863796b43
--- /dev/null
+++ b/nixos/modules/services/misc/cliphist.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.cliphist;
+in
+{
+  meta.maintainers = with lib.maintainers; [ xavwe ];
+
+  options.services.cliphist = {
+    enable = lib.mkEnableOption "Wayland clipboard manager with support for multimedia";
+
+    package = lib.mkPackageOption pkgs "cliphist" { };
+
+    clipboardPackage = lib.mkPackageOption pkgs "wl-clipboard" { };
+
+    supportImages = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Add support for images
+      '';
+    };
+
+    extraFlags = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      description = ''
+        Extra flags to pass to wl-clip-persist
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+      cfg.clipboardPackage
+    ];
+
+    systemd.user.services = {
+      cliphist = {
+        enable = true;
+        description = "cliphist daemon";
+        wantedBy = [ "graphical-session.target" ];
+        partOf = [ "graphical-session.target" ];
+        after = [ "graphical-session.target" ];
+        serviceConfig.ExecStart = "${lib.getExe' cfg.clipboardPackage "wl-paste"} --watch ${lib.getExe cfg.package} ${lib.escapeShellArgs cfg.extraFlags} store";
+      };
+
+      cliphist-images = lib.mkIf cfg.supportImages {
+        enable = true;
+        description = "cliphist daemon - images";
+        wantedBy = [ "graphical-session.target" ];
+        partOf = [ "graphical-session.target" ];
+        after = [ "graphical-session.target" ];
+        serviceConfig.ExecStart = "${lib.getExe' cfg.clipboardPackage "wl-paste"} --type image --watch ${lib.getExe cfg.package} ${lib.escapeShellArgs cfg.extraFlags} store";
+      };
+    };
+  };
+}
