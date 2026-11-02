From: "Stormz" <261682970+arcbaseproject@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/twmx: init
Date: Mon, 02 Nov 2026 01:52:45 +0000
Message-ID: <582043.patch.faa7e3388a43@nixpkgs.nixlore.dev>
In-Reply-To: <582043@nixpkgs.nixlore.dev>
References: <582043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582043/commits/faa7e3388a432dd406d043e9eb75e21eda092a9a
X-GitHub-Login: arcbaseproject
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../services/x11/window-managers/default.nix  |  1 +
 .../services/x11/window-managers/twmx.nix     | 46 +++++++++++++++++++
 3 files changed, 49 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/twmx.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ea2fd743ac31..042251cafff2 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [twmx](https://github.com/arcbaseproject/twmx), a small tiling window manager for X11 grown out of TinyWM. Available as [services.xserver.windowManager.twmx](#opt-services.xserver.windowManager.twmx.enable).
+
 - Enable [Dux Calendar](#opt-programs.dux-calendar.enable):
 
   ```nix
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index cdbafd49cca3..d5aa62b9f452 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -39,6 +39,7 @@ in
     ./spectrwm.nix
     ./tinywm.nix
     ./twm.nix
+    ./twmx.nix
     ./windowmaker.nix
     ./wmderland.nix
     ./wmii.nix
diff --git a/nixos/modules/services/x11/window-managers/twmx.nix b/nixos/modules/services/x11/window-managers/twmx.nix
new file mode 100644
index 000000000000..8a7850b9f617
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/twmx.nix
@@ -0,0 +1,46 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.xserver.windowManager.twmx;
+in
+{
+  options.services.xserver.windowManager.twmx = {
+    enable = lib.mkEnableOption "twmx";
+
+    extraSessionCommands = lib.mkOption {
+      default = "";
+      type = lib.types.lines;
+      description = ''
+        Shell commands executed just before twmx is started.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "twmx" {
+      example = ''
+        pkgs.twmx.override {
+          conf = ./config.h;
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.xserver.windowManager.session = lib.singleton {
+      name = "twmx";
+      start = ''
+        ${cfg.extraSessionCommands}
+
+        export _JAVA_AWT_WM_NONREPARENTING=1
+        ${lib.getExe cfg.package} &
+        waitPID=$!
+      '';
+    };
+
+    environment.systemPackages = [ cfg.package ];
+  };
+}
