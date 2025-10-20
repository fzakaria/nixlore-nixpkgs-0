From: "Anton Vasiljev" <antono.vasiljev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware.dslogic: init
Date: Mon, 20 Oct 2025 14:04:40 +0000
Message-ID: <453877.patch.aaa96a0d247d@nixpkgs.nixlore.dev>
In-Reply-To: <453877@nixpkgs.nixlore.dev>
References: <453877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453877/commits/aaa96a0d247d714e1b649d19f72802f0e12a0e63
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds support for DreamSourceLab DSLogic devices by creating
a new NixOS hardware module that provides udev rules.
---
 .../manual/release-notes/rl-2605.section.md   |  2 ++
 nixos/modules/hardware/dslogic.nix            | 24 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/hardware/dslogic.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index d811f1f8e786..7d82b919b07c 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -69,6 +69,8 @@
 
 - [OpenThread Border Router](https://openthread.io/), a Thread border router for POSIX-based platforms that bridges Thread mesh networks to IP networks. Available as [services.openthread-border-router](#opt-services.openthread-border-router.enable).
 
+- [DSLogic](https://www.dreamsourcelab.com/), logic analyzers from DreamSourceLab. Available as [hardware.dslogic](#opt-hardware.dslogic.enable).
+
 - [Atuin](https://atuin.sh), magical shell history — sync, search and backup your terminal history. Available as [programs.atuin](#opt-programs.atuin.enable).
 
 - [Meshtastic](https://meshtastic.org), an open-source, off-grid, decentralised mesh network
diff --git a/nixos/modules/hardware/dslogic.nix b/nixos/modules/hardware/dslogic.nix
new file mode 100644
index 000000000000..bf4117983e8c
--- /dev/null
+++ b/nixos/modules/hardware/dslogic.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.hardware.dslogic;
+in
+
+{
+  options.hardware.dslogic.enable = lib.mkEnableOption "udev rules DreamSourceLab DSLogic devices";
+
+  config = lib.mkIf cfg.enable {
+    services.udev.extraRules = ''
+      SUBSYSTEM=="usb", ATTRS{idVendor}=="2a0e", MODE="0666"
+    '';
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    antono
+  ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ffc2a70a7fe..2294086a8079 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -68,6 +68,7 @@
   ./hardware/decklink.nix
   ./hardware/device-tree.nix
   ./hardware/digitalbitbox.nix
+  ./hardware/dslogic.nix
   ./hardware/facter
   ./hardware/flipperzero.nix
   ./hardware/flirc.nix
