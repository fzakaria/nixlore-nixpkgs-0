From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fwupd: add enableGrubHook option
Date: Sun, 17 May 2026 21:22:01 +0000
Message-ID: <521378.patch.88fe336e30da@nixpkgs.nixlore.dev>
In-Reply-To: <521378@nixpkgs.nixlore.dev>
References: <521378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521378/commits/88fe336e30daa7fdbed0c654b6ce07dd232986cf
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fwupd package ships /etc/grub.d/35_fwupd, which the module symlinks
unconditionally via filesInstalledToEtc. Gate it on a new
services.fwupd.enableGrubHook option defaulting to
config.boot.loader.grub.enable, so the hook only appears on GRUB systems.

Assisted-by: claude-code with Opus 4.7 xhigh
---
 nixos/modules/services/hardware/fwupd.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
index 1c059bf39e64..c74f87c03767 100644
--- a/nixos/modules/services/hardware/fwupd.nix
+++ b/nixos/modules/services/hardware/fwupd.nix
@@ -31,8 +31,11 @@ let
   originalEtc =
     let
       mkEtcFile = n: lib.nameValuePair n { source = "${cfg.package}/etc/${n}"; };
+      etcFiles = lib.filter (
+        f: cfg.enableGrubHook || f != "grub.d/35_fwupd"
+      ) cfg.package.filesInstalledToEtc;
     in
-    lib.listToAttrs (map mkEtcFile cfg.package.filesInstalledToEtc);
+    lib.listToAttrs (map mkEtcFile etcFiles);
   extraTrustedKeys =
     let
       mkName = p: "pki/fwupd/${baseNameOf (toString p)}";
@@ -95,6 +98,19 @@ in
         '';
       };
 
+      enableGrubHook = lib.mkOption {
+        type = lib.types.bool;
+        default = config.boot.loader.grub.enable;
+        defaultText = lib.literalExpression "config.boot.loader.grub.enable";
+        description = ''
+          Whether to install the `/etc/grub.d/35_fwupd` script that adds a
+          "Linux Firmware Updater" entry to the GRUB menu on the next
+          `grub-mkconfig` run. The script is shipped by upstream fwupd but
+          only meaningful when GRUB is the active bootloader; it is dead
+          weight under systemd-boot, rEFInd, Limine, etc.
+        '';
+      };
+
       package = lib.mkPackageOption pkgs "fwupd" { };
 
       daemonSettings = lib.mkOption {
