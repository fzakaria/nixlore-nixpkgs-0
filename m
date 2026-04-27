From: "Xaver Wenhart" <git@xavwe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-clip-persist: init module
Date: Mon, 27 Apr 2026 08:58:28 +0000
Message-ID: <513938.patch.f33195ecd505@nixpkgs.nixlore.dev>
In-Reply-To: <513938@nixpkgs.nixlore.dev>
References: <513938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513938/commits/f33195ecd50539653f376308a64407495b90c505
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/misc/wl-clip-persist.nix | 49 +++++++++++++++++++
 3 files changed, 52 insertions(+)
 create mode 100644 nixos/modules/services/misc/wl-clip-persist.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index b57dd6e1fa70..058e370a1409 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -147,6 +147,8 @@
 
 - [porxie](https://codeberg.org/Blooym/porxie), a correct and efficient ATProto blob proxy for secure content delivery. Available as [services.porxie](#opt-services.porxie.enable).
 
+- [wl-clip-persist](https://github.com/Linus789/wl-clip-persist), a tool to persist your clipboard on Wayland even after the program you copied from closes. Available as [services.wl-clip-persist](#opt-services.wl-clip-persist.enable).
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 082c26f90560..237bd6152f04 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -994,6 +994,7 @@
   ./services/misc/uhub.nix
   ./services/misc/wastebin.nix
   ./services/misc/weechat.nix
+  ./services/misc/wl-clip-persist.nix
   ./services/misc/workout-tracker.nix
   ./services/misc/xmrig.nix
   ./services/misc/yarr.nix
diff --git a/nixos/modules/services/misc/wl-clip-persist.nix b/nixos/modules/services/misc/wl-clip-persist.nix
new file mode 100644
index 000000000000..7aba6376c762
--- /dev/null
+++ b/nixos/modules/services/misc/wl-clip-persist.nix
@@ -0,0 +1,49 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.wl-clip-persist;
+in
+{
+  meta.maintainers = with lib.maintainers; [ xavwe ];
+
+  options.services.wl-clip-persist = {
+    enable = lib.mkEnableOption "Keep Wayland clipboard even after programs close";
+
+    package = lib.mkPackageOption pkgs "wl-clip-persist" { };
+
+    clipboard = lib.mkOption {
+      type = lib.types.enum [
+        "regular"
+        "primary"
+        "both"
+      ];
+      default = "regular";
+      description = ''
+        The clipboard to persist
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
+    systemd.user.services.wl-clip-persist = {
+      enable = true;
+      description = "wl-clip-persist daemon";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      after = [ "graphical-session.target" ];
+      serviceConfig.ExecStart = "${lib.getExe cfg.package} --clipboard ${cfg.clipboard} ${lib.escapeShellArgs cfg.extraFlags}";
+    };
+  };
+}
