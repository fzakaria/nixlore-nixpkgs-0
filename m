From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/61] nixos/encrypted-devices: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:41 +0000
Message-ID: <573038.patch.d0498318267c@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/d0498318267c8349f442fb17cb337ecc5612ad57
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/encrypted-devices.nix | 45 +++++------------------
 1 file changed, 10 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
index 953f0a88904c..44e56dc20db1 100644
--- a/nixos/modules/tasks/encrypted-devices.nix
+++ b/nixos/modules/tasks/encrypted-devices.nix
@@ -6,23 +6,6 @@ let
   fileSystems = config.system.build.fileSystems ++ config.swapDevices;
   encDevs = filter (dev: dev.encrypted.enable) fileSystems;
 
-  # With scripted initrd, devices with a keyFile have to be opened
-  # late, after file systems are mounted, because that could be where
-  # the keyFile is located. With systemd initrd, each individual
-  # systemd-cryptsetup@ unit has RequiresMountsFor= to delay until all
-  # the mount units for the key file are done; i.e. no special
-  # treatment is needed.
-  lateEncDevs =
-    if config.boot.initrd.systemd.enable then
-      { }
-    else
-      filter (dev: dev.encrypted.keyFile != null) encDevs;
-  earlyEncDevs =
-    if config.boot.initrd.systemd.enable then
-      encDevs
-    else
-      filter (dev: dev.encrypted.keyFile == null) encDevs;
-
   anyEncrypted = foldr (j: v: v || j.encrypted.enable) false encDevs;
 
   encryptedFSOptions = {
@@ -88,20 +71,18 @@ in
         '';
       }
       {
-        assertion =
-          config.boot.initrd.systemd.enable
-          -> (
-            dev.encrypted.keyFile == null
-            || !lib.any (x: lib.hasPrefix x dev.encrypted.keyFile) [
-              "/mnt-root"
-              "$targetRoot"
-            ]
-          );
+        assertion = (
+          dev.encrypted.keyFile == null
+          || !lib.any (x: lib.hasPrefix x dev.encrypted.keyFile) [
+            "/mnt-root"
+            "$targetRoot"
+          ]
+        );
         message = ''
           Bad use of '/mnt-root' or '$targetRoot` in 'keyFile'.
 
-            When 'boot.initrd.systemd.enable' is enabled, file systems
-            are mounted at '/sysroot' instead of '/mnt-root'.
+            File systems are mounted at '/sysroot' instead of '/mnt-root'.
+
         '';
       }
     ]) encDevs;
@@ -115,16 +96,10 @@ in
               device = dev.encrypted.blkDev;
               inherit (dev.encrypted) keyFile;
             };
-          }) earlyEncDevs
+          }) encDevs
         );
         forceLuksSupportInInitrd = true;
       };
-      postMountCommands = lib.mkIf (!config.boot.initrd.systemd.enable) (
-        concatMapStrings (
-          dev:
-          "cryptsetup luksOpen --key-file ${dev.encrypted.keyFile} ${dev.encrypted.blkDev} ${dev.encrypted.label};\n"
-        ) lateEncDevs
-      );
     };
   };
 }
