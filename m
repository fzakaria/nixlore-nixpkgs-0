From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/viewport: init
Date: Sun, 29 Nov 2026 18:03:50 +0000
Message-ID: <595155.patch.7c2bdc6fbddd@nixpkgs.nixlore.dev>
In-Reply-To: <595155@nixpkgs.nixlore.dev>
References: <595155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595155/commits/7c2bdc6fbddd6e364b3fb9e7d3d8e4799be92415
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Neon)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/wayland/viewport.nix   | 51 +++++++++++++++++++
 3 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/programs/wayland/viewport.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index b5357101c7f4..db6c3c1e7056 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,7 +10,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [Viewport](https://github.com/codebam/viewport), a Wayland compositor whose shell is rendered by a web engine. Available as [programs.viewport](#opt-programs.viewport.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ab191f2b0d6..4b2a03e9367b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -385,6 +385,7 @@
   ./programs/wayland/sway.nix
   ./programs/wayland/umbriel.nix
   ./programs/wayland/uwsm.nix
+  ./programs/wayland/viewport.nix
   ./programs/wayland/waybar.nix
   ./programs/wayland/wayfire.nix
   ./programs/wayland/wayvnc.nix
diff --git a/nixos/modules/programs/wayland/viewport.nix b/nixos/modules/programs/wayland/viewport.nix
new file mode 100644
index 000000000000..5a81d7160309
--- /dev/null
+++ b/nixos/modules/programs/wayland/viewport.nix
@@ -0,0 +1,51 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.viewport;
+in
+{
+  options.programs.viewport = {
+    enable = lib.mkEnableOption "Viewport, a Wayland compositor whose shell is rendered by a web engine";
+
+    package = lib.mkPackageOption pkgs "viewport" {
+      example = ''pkgs.viewport.override { shellBackend = "webkitgtk"; }'';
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
+          seatd.enable = lib.mkDefault true;
+          gnome.at-spi2-core.enable = lib.mkDefault true;
+        };
+
+        systemd.packages = [ cfg.package ];
+
+        security.pam.services.viewport = { };
+
+        xdg.portal = {
+          enable = lib.mkDefault true;
+          extraPortals = [ cfg.package ];
+          configPackages = [ cfg.package ];
+        };
+      }
+
+      (import ./wayland-session.nix {
+        inherit lib pkgs;
+        enableWlrPortal = true;
+        enableXWayland = true;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ codebam ];
+}
