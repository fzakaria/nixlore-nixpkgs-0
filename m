From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/systemd/homed: add module options, SSH integration support
Date: Sun, 10 Aug 2025 05:25:23 +0000
Message-ID: <432439.patch.21a816c3ce8e@nixpkgs.nixlore.dev>
In-Reply-To: <432439@nixpkgs.nixlore.dev>
References: <432439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432439/commits/21a816c3ce8e1cba69d436b392e0067faf7c2ceb
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/homed.nix | 68 +++++++++++++++++----
 1 file changed, 57 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/homed.nix b/nixos/modules/system/boot/systemd/homed.nix
index 1e7ae236af6b..e5087adf3289 100644
--- a/nixos/modules/system/boot/systemd/homed.nix
+++ b/nixos/modules/system/boot/systemd/homed.nix
@@ -1,40 +1,81 @@
 {
   config,
   lib,
-  pkgs,
+  utils,
   ...
 }:
 
 let
   cfg = config.services.homed;
 in
+
 {
-  options.services.homed.enable = lib.mkEnableOption ''
-    systemd home area/user account manager
-  '';
+  options.services.homed = {
+    enable = lib.mkEnableOption "systemd home area/user account manager";
+
+    promptOnFirstBoot =
+      lib.mkEnableOption ''
+        interactively prompting for user creation on first boot
+      ''
+      // {
+        default = true;
+      };
+
+    settings.Home = lib.mkOption {
+      default = { };
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
+      };
+      example = {
+        DefaultStorage = "luks";
+        DefaultFileSystemType = "btrfs";
+      };
+      description = ''
+        Options for systemd-homed. See {manpage}`homed.conf(5)` man page for
+        available options.
+      '';
+    };
+  };
 
   config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = config.services.nscd.enable;
-        message = "systemd-homed requires the use of systemd nss module. services.nscd.enable must be set to true,";
+        message = ''
+          systemd-homed requires the use of the systemd nss module.
+          services.nscd.enable must be set to true.
+        '';
       }
     ];
 
     systemd.additionalUpstreamSystemUnits = [
       "systemd-homed.service"
       "systemd-homed-activate.service"
+      "systemd-homed-firstboot.service"
     ];
 
-    # This is mentioned in homed's [Install] section.
-    #
-    # While homed appears to work without it, it's probably better
-    # to follow upstream recommendations.
-    services.userdbd.enable = lib.mkDefault true;
+    # homed exposes SSH public keys and other user metadata using userdb
+    services.userdbd = {
+      enable = true;
+      enableSSHSupport = lib.mkDefault config.services.openssh.enable;
+    };
+
+    # Enable creation and mounting of LUKS home areas with all filesystems
+    # supported by systemd-homed.
+    boot.supportedFilesystems = [
+      "btrfs"
+      "ext4"
+      "xfs"
+    ];
+
+    environment.etc."systemd/homed.conf".text = ''
+      [Home]
+      ${utils.systemdUtils.lib.attrsToSection cfg.settings.Home}
+    '';
 
     systemd.services = {
       systemd-homed = {
-        # These packages are required to manage encrypted volumes
+        # These packages are required to manage home areas with LUKS storage
         path = config.system.fsPackages;
         aliases = [ "dbus-org.freedesktop.home1.service" ];
         wantedBy = [ "multi-user.target" ];
@@ -43,6 +84,11 @@ in
       systemd-homed-activate = {
         wantedBy = [ "systemd-homed.service" ];
       };
+
+      systemd-homed-firstboot = {
+        enable = cfg.promptOnFirstBoot;
+        wantedBy = [ "systemd-homed.service" ];
+      };
     };
   };
 }
