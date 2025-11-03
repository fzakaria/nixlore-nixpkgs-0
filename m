From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/facter: add graphics hardware detection
Date: Mon, 03 Nov 2025 18:08:17 +0000
Message-ID: <458177.patch.79d683f4ad85@nixpkgs.nixlore.dev>
In-Reply-To: <458177@nixpkgs.nixlore.dev>
References: <458177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458177/commits/79d683f4ad85450287f8e723afc09c191d5839b5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds automatic graphics card configuration:

Builds on PR #456698 (virtualization & firmware).
Part of incremental upstreaming from nixos-facter-modules.
---
 nixos/modules/hardware/facter/default.nix     |  1 +
 .../modules/hardware/facter/graphics/amd.nix  | 18 ++++++++
 .../hardware/facter/graphics/default.nix      | 42 +++++++++++++++++++
 3 files changed, 61 insertions(+)
 create mode 100644 nixos/modules/hardware/facter/graphics/amd.nix
 create mode 100644 nixos/modules/hardware/facter/graphics/default.nix

diff --git a/nixos/modules/hardware/facter/default.nix b/nixos/modules/hardware/facter/default.nix
index f3bd58443dc7..30db0d10e48a 100644
--- a/nixos/modules/hardware/facter/default.nix
+++ b/nixos/modules/hardware/facter/default.nix
@@ -7,6 +7,7 @@
   imports = [
     ./disk.nix
     ./firmware.nix
+    ./graphics
     ./keyboard.nix
     ./networking
     ./system.nix
diff --git a/nixos/modules/hardware/facter/graphics/amd.nix b/nixos/modules/hardware/facter/graphics/amd.nix
new file mode 100644
index 000000000000..666868035c3d
--- /dev/null
+++ b/nixos/modules/hardware/facter/graphics/amd.nix
@@ -0,0 +1,18 @@
+{ lib, config, ... }:
+let
+  facterLib = import ../lib.nix lib;
+  cfg = config.hardware.facter.detected.graphics.amd;
+in
+{
+  options.hardware.facter.detected.graphics = {
+    amd.enable = lib.mkEnableOption "Enable the AMD Graphics module" // {
+      default = builtins.elem "amdgpu" (
+        facterLib.collectDrivers (config.hardware.facter.report.hardware.graphics_card or [ ])
+      );
+      defaultText = "hardware dependent";
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    services.xserver.videoDrivers = [ "modesetting" ];
+  };
+}
diff --git a/nixos/modules/hardware/facter/graphics/default.nix b/nixos/modules/hardware/facter/graphics/default.nix
new file mode 100644
index 000000000000..cdb987e0d46e
--- /dev/null
+++ b/nixos/modules/hardware/facter/graphics/default.nix
@@ -0,0 +1,42 @@
+{ lib, config, ... }:
+let
+  facterLib = import ../lib.nix lib;
+  cfg = config.hardware.facter.detected.graphics;
+in
+{
+  imports = [
+    ./amd.nix
+  ];
+  options.hardware.facter.detected = {
+    graphics.enable = lib.mkEnableOption "Enable the Graphics module" // {
+      default = builtins.length (config.hardware.facter.report.hardware.monitor or [ ]) > 0;
+      defaultText = "hardware dependent";
+    };
+    boot.graphics.kernelModules = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      # We currently don't auto import nouveau, in case the user might want to use the proprietary nvidia driver,
+      # We might want to change this in future, if we have a better idea, how to handle this.
+      default = lib.remove "nouveau" (
+        lib.uniqueStrings (
+          facterLib.collectDrivers (config.hardware.facter.report.hardware.graphics_card or [ ])
+        )
+      );
+      defaultText = "hardware dependent";
+      description = ''
+        List of kernel modules to load at boot for the graphics card.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    {
+      boot.initrd.kernelModules = config.hardware.facter.detected.boot.graphics.kernelModules;
+    }
+    // (
+      if lib.versionOlder lib.version "24.11pre" then
+        { hardware.opengl.enable = lib.mkDefault true; }
+      else
+        { hardware.graphics.enable = lib.mkDefault true; }
+    )
+  );
+}
