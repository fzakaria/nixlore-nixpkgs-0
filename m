From: =?utf-8?q?Dr=C3=A5f=C3=B8lin?= <derg@drafolin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/neolight: init neolight
Date: Sun, 17 Aug 2025 02:10:39 +0000
Message-ID: <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
In-Reply-To: <434361@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361/commits/f414de75796dfeb992e6a57f49d3f7b814bb1644
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modification to the XKB_CONFIG_ROOT environment variable required for functionnality of the package
---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/services/x11/neolight.nix | 30 +++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/services/x11/neolight.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8713082efb4c..9357227706ec 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1762,6 +1762,7 @@
   ./services/x11/hardware/synaptics.nix
   ./services/x11/hardware/wacom.nix
   ./services/x11/imwheel.nix
+  ./services/x11/neolight.nix
   ./services/x11/picom.nix
   ./services/x11/redshift.nix
   ./services/x11/touchegg.nix
diff --git a/nixos/modules/services/x11/neolight.nix b/nixos/modules/services/x11/neolight.nix
new file mode 100644
index 000000000000..0653431b29e6
--- /dev/null
+++ b/nixos/modules/services/x11/neolight.nix
@@ -0,0 +1,30 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.xserver.xkb.neolight;
+in
+{
+  options.services.xserver.xkb.neolight = {
+    package = lib.mkPackageOption pkgs "neolight" { };
+    enable = lib.mkEnableOption "neolight xkb layout, extra keyboard layers for programming based on Neo";
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    environment.sessionVariables.XKB_CONFIG_ROOT = lib.mkForce "${cfg.package}/share/X11/xkb";
+
+    assertions = [
+      {
+        assertion = config.services.xserver.xkb.extraLayouts == { };
+        message = "Neolight conflicts with xkb.extraLayouts";
+      }
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ drafolin ];
+}
