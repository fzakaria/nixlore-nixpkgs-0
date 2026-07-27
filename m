From: "Dox5" <doxfive@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/black-magic-debug: init module
Date: Mon, 27 Jul 2026 19:52:01 +0000
Message-ID: <546411.patch.3bc358722a83@nixpkgs.nixlore.dev>
In-Reply-To: <546411@nixpkgs.nixlore.dev>
References: <546411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546411/commits/3bc358722a830e6cfd472de8dc961111c4cefd54
X-GitHub-Login: Dox5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create simple module for the Black Magic Debug probe to enable the udev
rules, ensure the group they require is created and install the
utilities.
---
 nixos/modules/hardware/black-magic-debug.nix | 23 ++++++++++++++++++++
 nixos/modules/module-list.nix                |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/modules/hardware/black-magic-debug.nix

diff --git a/nixos/modules/hardware/black-magic-debug.nix b/nixos/modules/hardware/black-magic-debug.nix
new file mode 100644
index 000000000000..d70108344a00
--- /dev/null
+++ b/nixos/modules/hardware/black-magic-debug.nix
@@ -0,0 +1,23 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.hardware.blackMagicDebug;
+in
+{
+  options.hardware.blackMagicDebug.enable = lib.mkEnableOption ''
+    Enables Black Magic Debug udev rules, installs the utilities and ensures 'plugdev' group exists.
+    This is a prerequisite to using Black Magic debug devices without being root.
+    Ensure your user is a member of the 'plugdev' group after enabling.
+  '';
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.bmputil ];
+    services.udev.packages = [ pkgs.bmputil ];
+
+    users.groups.plugdev = { };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 78a596154c48..7484e7caca87 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -53,6 +53,7 @@
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
   ./hardware/apple-touchbar.nix
+  ./hardware/black-magic-debug.nix
   ./hardware/bladeRF.nix
   ./hardware/brillo.nix
   ./hardware/ckb-next.nix
