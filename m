From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware/facter: better NVIDIA defaults
Date: Mon, 09 Mar 2026 11:28:43 +0000
Message-ID: <498195.patch.39923dccb3b4@nixpkgs.nixlore.dev>
In-Reply-To: <498195@nixpkgs.nixlore.dev>
References: <498195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498195/commits/39923dccb3b4706a70e4a4970cc860cf74e039cd
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When NVIDIA was detected, it was not added as a video driver, like it happens with AMD cards.

With this change, when a NVIDIA card is available, it will work better out of the box.

@moduon MT-13030
---
 .../hardware/facter/graphics/default.nix      |  1 +
 .../hardware/facter/graphics/nvidia.nix       | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/hardware/facter/graphics/nvidia.nix

diff --git a/nixos/modules/hardware/facter/graphics/default.nix b/nixos/modules/hardware/facter/graphics/default.nix
index cd29040ce67d..6a8f8788c382 100644
--- a/nixos/modules/hardware/facter/graphics/default.nix
+++ b/nixos/modules/hardware/facter/graphics/default.nix
@@ -6,6 +6,7 @@ in
 {
   imports = [
     ./amd.nix
+    ./nvidia.nix
   ];
   options.hardware.facter.detected = {
     graphics.enable = lib.mkEnableOption "Enable the Graphics module" // {
diff --git a/nixos/modules/hardware/facter/graphics/nvidia.nix b/nixos/modules/hardware/facter/graphics/nvidia.nix
new file mode 100644
index 000000000000..6dc783ee0587
--- /dev/null
+++ b/nixos/modules/hardware/facter/graphics/nvidia.nix
@@ -0,0 +1,24 @@
+{ lib, config, ... }:
+let
+  cfg = config.hardware.facter.detected.graphics.nvidia;
+in
+{
+  options.hardware.facter.detected.graphics = {
+    nvidia.enable = lib.mkEnableOption "Enable the NVIDIA Graphics module" // {
+      default = builtins.elem "nvidia" config.hardware.facter.detected.boot.graphics.kernelModules;
+      defaultText = "hardware dependent";
+    };
+  };
+  config = lib.mkIf (config.hardware.facter.reportPath != null && cfg.enable) {
+    services.xserver.videoDrivers = [ "nvidia" ];
+
+    # Companion modules that make all work smoothly
+    boot.initrd.kernelModules = [
+      "nvidia_drm"
+      "nvidia_modeset"
+      "nvidia_uvm"
+    ];
+
+    hardware.nvidia.open = lib.versionAtLeast config.hardware.nvidia.package.version "560";
+  };
+}
