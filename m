From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/flux-keyboard: init
Date: Sun, 14 Jun 2026 11:46:00 +0000
Message-ID: <531631.patch.11fb6c4d8e68@nixpkgs.nixlore.dev>
In-Reply-To: <531631@nixpkgs.nixlore.dev>
References: <531631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531631/commits/11fb6c4d8e6832bbea57cb3f74867d3516331ae0
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/hardware/flux-keyboard.nix      | 27 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 30 insertions(+)
 create mode 100644 nixos/modules/hardware/flux-keyboard.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 95067d3983a1..f5b535668517 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -134,6 +134,8 @@
 
 - [Netbird Relay](https://netbird.io/), a module to relay traffic when a point-to-point connection is not possible.
 
+- [Flux Keyboard](https://fluxkeyboard.com/), support for Flux keyboard. Available as [hardware.flux-keyboard](#opt-hardware.flux-keyboard.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/hardware/flux-keyboard.nix b/nixos/modules/hardware/flux-keyboard.nix
new file mode 100644
index 000000000000..aa7c0a1ecafd
--- /dev/null
+++ b/nixos/modules/hardware/flux-keyboard.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.hardware.flux-keyboard;
+  inherit (lib) mkIf mkEnableOption mkPackageOption;
+in
+{
+  # Mounting during flashing relies on udisks2/udiskie's automounting functionality.
+  options.hardware.flux-keyboard = {
+    enable = mkEnableOption "support for Flux keyboard";
+    package = mkPackageOption pkgs "polymath" { };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+
+    environment.etc."polkit-1/rules.d/10-rpi-rp2-mount.rules".source =
+      "${cfg.package}/etc/polkit-1/rules.d/10-rpi-rp2-mount.rules";
+  };
+
+  meta.maintainers = with lib.maintainers; [ BatteredBunny ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 50c362a9a6d5..d96b387dce0c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -71,6 +71,7 @@
   ./hardware/facter
   ./hardware/flipperzero.nix
   ./hardware/flirc.nix
+  ./hardware/flux-keyboard.nix
   ./hardware/fw-fanctrl.nix
   ./hardware/glasgow.nix
   ./hardware/gpgsmartcards.nix
