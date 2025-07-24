From: "wispl" <wispl.8qbkk@slmail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fwupd: add option for refreshTimer
Date: Thu, 24 Jul 2025 05:28:01 +0000
Message-ID: <427967.patch.c82d5ca18b0f@nixpkgs.nixlore.dev>
In-Reply-To: <427967@nixpkgs.nixlore.dev>
References: <427967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427967/commits/c82d5ca18b0f25f77b3173cacd8ab78818023f22
X-GitHub-Login: wispl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixup: missing semicolon

fixup: move polkit line up

fixup: wrap in mkMerge
---
 nixos/modules/services/hardware/fwupd.nix | 73 +++++++++++++----------
 1 file changed, 43 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
index 1c059bf39e64..3634cdce1044 100644
--- a/nixos/modules/services/hardware/fwupd.nix
+++ b/nixos/modules/services/hardware/fwupd.nix
@@ -155,6 +155,15 @@ in
           UEFI capsule configurations for the fwupd daemon.
         '';
       };
+
+      refreshTimer.enable = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Enable fwupd-refresh.timer to automatically refresh fwupd metadata.
+          This is on by default, if you disable this, you must manually call "fwupdmgr refresh".
+        '';
+      };
     };
   };
 
@@ -181,46 +190,50 @@ in
   ];
 
   ###### implementation
-  config = lib.mkIf cfg.enable {
-    # Disable test related plug-ins implicitly so that users do not have to care about them.
-    services.fwupd.daemonSettings = {
-      EspLocation = config.boot.loader.efi.efiSysMountPoint;
-    };
+  config = lib.mkMerge [
+    (lib.mkIf (cfg.enable) {
+      # Disable test related plug-ins implicitly so that users do not have to care about them.
+      services.fwupd.daemonSettings = {
+        EspLocation = config.boot.loader.efi.efiSysMountPoint;
+      };
 
-    environment.systemPackages = [ cfg.package ];
+      environment.systemPackages = [ cfg.package ];
 
-    # customEtc overrides some files from the package
-    environment.etc = originalEtc // customEtc // extraTrustedKeys // remotes;
+      # customEtc overrides some files from the package
+      environment.etc = originalEtc // customEtc // extraTrustedKeys // remotes;
 
-    services.dbus.packages = [ cfg.package ];
+      services.dbus.packages = [ cfg.package ];
 
-    services.udev.packages = [ cfg.package ];
+      services.udev.packages = [ cfg.package ];
 
-    # required to update the firmware of disks
-    services.udisks2.enable = true;
+      # required to update the firmware of disks
+      services.udisks2.enable = true;
 
-    systemd = {
-      packages = [ cfg.package ];
+      security.polkit.enable = true;
+    })
 
-      # fwupd-refresh expects a user that we do not create, so just run with DynamicUser
-      # instead and ensure we take ownership of /var/lib/fwupd
-      services.fwupd-refresh.serviceConfig = {
-        StateDirectory = "fwupd";
-        # Better for debugging, upstream sets stderr to null for some reason..
-        StandardError = "inherit";
-      };
+    (lib.mkIf (cfg.enable && cfg.refreshTimer.enable) {
+      systemd = {
+        packages = [ cfg.package ];
 
-      timers.fwupd-refresh.wantedBy = [ "timers.target" ];
-    };
+        # fwupd-refresh expects a user that we do not create, so just run with DynamicUser
+        # instead and ensure we take ownership of /var/lib/fwupd
+        services.fwupd-refresh.serviceConfig = {
+          StateDirectory = "fwupd";
+          # Better for debugging, upstream sets stderr to null for some reason..
+          StandardError = "inherit";
+        };
 
-    users.users.fwupd-refresh = {
-      isSystemUser = true;
-      group = "fwupd-refresh";
-    };
-    users.groups.fwupd-refresh = { };
+        timers.fwupd-refresh.wantedBy = [ "timers.target" ];
+      };
 
-    security.polkit.enable = true;
-  };
+      users.users.fwupd-refresh = {
+        isSystemUser = true;
+        group = "fwupd-refresh";
+      };
+      users.groups.fwupd-refresh = { };
+    })
+  ];
 
   meta = {
     maintainers = pkgs.fwupd.meta.maintainers;
