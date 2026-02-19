From: "Niels Ganser" <niels@ganser.consulting>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/hardware: init bequiet
Date: Thu, 19 Feb 2026 18:08:41 +0000
Message-ID: <492195.patch.8528eac2af42@nixpkgs.nixlore.dev>
In-Reply-To: <492195@nixpkgs.nixlore.dev>
References: <492195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492195/commits/8528eac2af423317daf3e84abd4b7537610a141d
X-GitHub-Login: niels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on bequiet-udev-rules to install udev rules required for end
users to administer their bequiet peripherals.

This module was modeled after the existing hardware.wooting module.
---
 doc/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/hardware/bequiet.nix   | 17 +++++++++++++++++
 nixos/modules/module-list.nix        |  1 +
 3 files changed, 20 insertions(+)
 create mode 100644 nixos/modules/hardware/bequiet.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 24941676a336..1bd237464691 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -159,6 +159,8 @@
   They were missing before because Ceph omitted logs when this directory was missing.
   Ceph logs can grow large, so you may want to configure rotation of these logs.
 
+- `hardware.bequiet` was added to configure udev rules for bequiet peripherals.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/hardware/bequiet.nix b/nixos/modules/hardware/bequiet.nix
new file mode 100644
index 000000000000..5c5a52ae07d3
--- /dev/null
+++ b/nixos/modules/hardware/bequiet.nix
@@ -0,0 +1,17 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  options.hardware.bequiet.enable = lib.mkEnableOption "support for bequiet peripherals";
+
+  config = lib.mkIf config.hardware.bequiet.enable {
+    services.udev.packages = [ pkgs.bequiet-udev-rules ];
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ niels ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1f58ba9b39be..1603f2529ae1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -53,6 +53,7 @@
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
   ./hardware/apple-touchbar.nix
+  ./hardware/bequiet.nix
   ./hardware/bladeRF.nix
   ./hardware/brillo.nix
   ./hardware/ckb-next.nix
