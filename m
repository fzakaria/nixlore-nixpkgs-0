From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linux_uml: Add release log entries and add module options to the manual
Date: Fri, 10 Apr 2026 13:41:27 +0000
Message-ID: <508618.patch.ad9e2f0c9121@nixpkgs.nixlore.dev>
In-Reply-To: <508618@nixpkgs.nixlore.dev>
References: <508618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508618/commits/ad9e2f0c91214faecabc769ee64e105412702732
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md              | 2 ++
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 ++
 nixos/modules/module-list.nix                     | 1 +
 nixos/modules/virtualisation/uml-vm.nix           | 2 ++
 4 files changed, 7 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index f19364281c28..098da505542b 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -270,6 +270,8 @@
 
 - Added `lovr` package, a LUA-based game engine for VR and XR applications.
 
+- Added `linux_uml`, a mainline port of Linux able to run in user mode on Linux.
+
 - `openrgb` was updated to 1.0rc2, which now uses Plugin API version 4.
   Some existing OpenRGB plugins may be incompatible or require updates.
 
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 576f3c6db4c4..456fbc3af612 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -74,6 +74,8 @@
 
 - [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as [programs.dms-shell](#opt-programs.dms-shell.enable).
 
+- User-Mode Linux, a version of Linux which can be run as a program on Linux without an external virtual machine. Available as [system.build.uml-loader](#opt-system.build) and configured through [virtualisation.uml](#opt-virtualisation.uml.drives)
+
 - [pyroscope](https://github.com/grafana/pyroscope), a continuous profiling platform. that allows for performance debugging. Available as [services.pyroscope](#opt-services.pyroscope.enable)
 
 - [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as [services.displayManager.dms-greeter](#opt-services.displayManager.dms-greeter.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7e22a912f1c2..289893322899 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2021,6 +2021,7 @@
   {
     documentation.nixos.extraModules = [
       ./virtualisation/qemu-vm.nix
+      ./virtualisation/uml-vm.nix
       ./image/repart.nix
     ];
   }
diff --git a/nixos/modules/virtualisation/uml-vm.nix b/nixos/modules/virtualisation/uml-vm.nix
index bc32f7321022..d748d338574d 100644
--- a/nixos/modules/virtualisation/uml-vm.nix
+++ b/nixos/modules/virtualisation/uml-vm.nix
@@ -180,6 +180,8 @@ in
         };
         kernelPackages = options.boot.kernelPackages // {
           default = pkgs.linuxPackages_uml;
+          defaultText = lib.literalExpression "pkgs.linuxPackages_uml";
+          exampleText = lib.literalExpression "pkgs.linuxPackages_uml_latest";
         };
         initrd = lib.mkOption {
           type = lib.types.str;
