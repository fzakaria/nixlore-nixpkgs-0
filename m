From: "Jeremy Rempel" <git@jrempel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/simagic: init
Date: Wed, 04 Nov 2026 00:58:15 +0000
Message-ID: <582938.patch.96e4050da1d9@nixpkgs.nixlore.dev>
In-Reply-To: <582938@nixpkgs.nixlore.dev>
References: <582938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582938/commits/96e4050da1d95d138d0efb86492050508a810cb2
X-GitHub-Login: jeremyrempel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add hardware.simagic.enable to install and load the driver with its device access rules, and document the new module in the release notes.

Assisted-by: OpenAI Codex (GPT-6)
---
 .../doc/manual/release-notes/rl-2611.section.md |  4 ++++
 nixos/modules/hardware/simagic.nix              | 17 +++++++++++++++++
 nixos/modules/module-list.nix                   |  1 +
 3 files changed, 22 insertions(+)
 create mode 100644 nixos/modules/hardware/simagic.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4b72736cb1a7..98e181d9fe34 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Simagic steering wheelbase force feedback support can be enabled with
+  [hardware.simagic.enable](#opt-hardware.simagic.enable). This installs the
+  kernel driver and device-access rules for Alpha and Evo wheelbases.
+
 - Enable [Dux Calendar](#opt-programs.dux-calendar.enable):
 
   ```nix
diff --git a/nixos/modules/hardware/simagic.nix b/nixos/modules/hardware/simagic.nix
new file mode 100644
index 000000000000..26b0b8a95acb
--- /dev/null
+++ b/nixos/modules/hardware/simagic.nix
@@ -0,0 +1,17 @@
+{ config, lib, ... }:
+
+let
+  cfg = config.hardware.simagic;
+  inherit (config.boot.kernelPackages) simagic-ff;
+in
+{
+  options.hardware.simagic.enable = lib.mkEnableOption "Simagic force feedback and local device access";
+
+  meta.maintainers = [ lib.maintainers.jeremyrempel ];
+
+  config = lib.mkIf cfg.enable {
+    boot.extraModulePackages = [ simagic-ff ];
+    boot.kernelModules = [ "hid-simagic-ff" ];
+    services.udev.packages = [ simagic-ff ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00b07bed4e56..d06ff2375a49 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -111,6 +111,7 @@
   ./hardware/sensor/hddtemp.nix
   ./hardware/sensor/iio.nix
   ./hardware/sheep-net.nix
+  ./hardware/simagic.nix
   ./hardware/steam-hardware.nix
   ./hardware/system-76.nix
   ./hardware/tenstorrent.nix
