From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/treewide: replace boot.initrd.secrets with boot.initrd.secretPaths
Date: Mon, 23 Feb 2026 21:11:39 +0000
Message-ID: <493445.patch.9ddcf0365c21@nixpkgs.nixlore.dev>
In-Reply-To: <493445@nixpkgs.nixlore.dev>
References: <493445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493445/commits/9ddcf0365c21a866d2cba48adb630bdda801d15b
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/clevis.nix                 |  4 ++--
 nixos/modules/system/boot/initrd-openvpn.nix         |  6 +++---
 nixos/modules/system/boot/initrd-ssh.nix             |  4 ++--
 nixos/modules/system/boot/loader/grub/grub.nix       | 12 ++++++------
 nixos/tests/bootspec.nix                             |  2 +-
 nixos/tests/initrd-luks-empty-passphrase.nix         |  2 +-
 nixos/tests/initrd-secrets-changing.nix              | 12 ++++++------
 nixos/tests/initrd-secrets.nix                       |  6 +++---
 nixos/tests/installer.nix                            |  6 +++---
 nixos/tests/systemd-initrd-luks-keyfile.nix          |  2 +-
 .../src/modules/nixos/main.py                        |  4 ++--
 pkgs/by-name/ni/nixos-install/nixos-install.sh       |  2 +-
 12 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
index 9ac8496297f2..7ac213d26767 100644
--- a/nixos/modules/system/boot/clevis.nix
+++ b/nixos/modules/system/boot/clevis.nix
@@ -99,8 +99,8 @@ in
         sed -i $out/bin/clevis-decrypt-tpm2 -e 's,tpm2_,tpm2 ,'
       '';
 
-      secrets = lib.mapAttrs' (
-        name: value: lib.nameValuePair "/etc/clevis/${name}.jwe" value.secretFile
+      secretPaths = lib.mapAttrs' (
+        name: value: lib.nameValuePair "/etc/clevis/${name}.jwe" { source = value.secretFile; }
       ) cfg.devices;
 
       systemd = {
diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
index 450cff92440c..b0f3928ce22c 100644
--- a/nixos/modules/system/boot/initrd-openvpn.nix
+++ b/nixos/modules/system/boot/initrd-openvpn.nix
@@ -29,7 +29,7 @@ in
     };
 
     boot.initrd.network.openvpn.configuration = mkOption {
-      type = types.path; # Same type as boot.initrd.secrets
+      type = types.path; # Same type as boot.initrd.secretPaths.*.source
       description = ''
         The configuration file for OpenVPN.
 
@@ -74,8 +74,8 @@ in
       "${pkgs.glibc}/lib/libnss_dns.so.2"
     ];
 
-    boot.initrd.secrets = {
-      "/etc/initrd.ovpn" = cfg.configuration;
+    boot.initrd.secretPaths = {
+      "/etc/initrd.ovpn".source = cfg.configuration;
     };
 
     # openvpn --version would exit with 1 instead of 0
diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 7e53a7d93b7d..a506958b5443 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -302,8 +302,8 @@ in
         fi
       '';
 
-      boot.initrd.secrets = listToAttrs (
-        map (path: nameValuePair (initrdKeyPath path) path) cfg.hostKeys
+      boot.initrd.secretPaths = listToAttrs (
+        map (path: nameValuePair (initrdKeyPath path) { source = path; }) cfg.hostKeys
       );
 
       # Systemd initrd stuff
diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 042fd63cd254..01902b8af0a9 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -935,21 +935,21 @@ in
     '')
     (mkRemovedOptionModule [ "boot" "loader" "grub" "extraInitrd" ] ''
       This option has been replaced with the bootloader agnostic
-      boot.initrd.secrets option. To migrate to the initrd secrets system,
+      boot.initrd.secretPaths option. To migrate to the initrd secrets system,
       extract the extraInitrd archive into your main filesystem:
 
         # zcat /boot/extra_initramfs.gz | cpio -idvmD /etc/secrets/initrd
         /path/to/secret1
         /path/to/secret2
 
-      then replace boot.loader.grub.extraInitrd with boot.initrd.secrets:
+      then replace boot.loader.grub.extraInitrd with boot.initrd.secretPaths:
 
-        boot.initrd.secrets = {
-          "/path/to/secret1" = "/etc/secrets/initrd/path/to/secret1";
-          "/path/to/secret2" = "/etc/secrets/initrd/path/to/secret2";
+        boot.initrd.secretPaths = {
+          "/path/to/secret1".source = "/etc/secrets/initrd/path/to/secret1";
+          "/path/to/secret2".source = "/etc/secrets/initrd/path/to/secret2";
         };
 
-      See the boot.initrd.secrets option documentation for more information.
+      See the boot.initrd.secretPaths option documentation for more information.
     '')
   ];
 
diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
index 83a39d94d7e7..c2dc9ffe2f6b 100644
--- a/nixos/tests/bootspec.nix
+++ b/nixos/tests/bootspec.nix
@@ -128,7 +128,7 @@ in
       environment.systemPackages = [ pkgs.jq ];
       # It's probably the case, but we want to make it explicit here.
       boot.initrd.enable = true;
-      boot.initrd.secrets."/some/example" = pkgs.writeText "example-secret" "test";
+      boot.initrd.secretPaths."/some/example".source = pkgs.writeText "example-secret" "test";
     };
 
     testScript = ''
diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
index 3a906685f0ca..9d05590901c4 100644
--- a/nixos/tests/initrd-luks-empty-passphrase.nix
+++ b/nixos/tests/initrd-luks-empty-passphrase.nix
@@ -47,7 +47,7 @@ in
           };
         };
         virtualisation.rootDevice = "/dev/mapper/cryptroot";
-        boot.initrd.secrets."/etc/cryptroot.key" = keyfile;
+        boot.initrd.secretPaths."/etc/cryptroot.key".source = keyfile;
       };
 
       specialisation.boot-luks-missing-keyfile.configuration = {
diff --git a/nixos/tests/initrd-secrets-changing.nix b/nixos/tests/initrd-secrets-changing.nix
index 1fa71a28872f..a9164456b7fa 100644
--- a/nixos/tests/initrd-secrets-changing.nix
+++ b/nixos/tests/initrd-secrets-changing.nix
@@ -21,16 +21,16 @@ testing.makeTest {
 
       boot.loader.grub.device = "/dev/vda";
 
-      boot.initrd.secrets = {
-        "/test" = secret1InStore;
-        "/run/keys/test" = secret1InStore;
+      boot.initrd.secretPaths = {
+        "/test".source = secret1InStore;
+        "/run/keys/test".source = secret1InStore;
       };
       boot.initrd.postMountCommands = "cp /test /mnt-root/secret-from-initramfs";
 
       specialisation.secrets2System.configuration = {
-        boot.initrd.secrets = lib.mkForce {
-          "/test" = secret2InStore;
-          "/run/keys/test" = secret2InStore;
+        boot.initrd.secretPaths = lib.mkForce {
+          "/test".source = secret2InStore;
+          "/run/keys/test".source = secret2InStore;
         };
       };
     };
diff --git a/nixos/tests/initrd-secrets.nix b/nixos/tests/initrd-secrets.nix
index e19ac4d6f3dc..ccd036786ab3 100644
--- a/nixos/tests/initrd-secrets.nix
+++ b/nixos/tests/initrd-secrets.nix
@@ -21,11 +21,11 @@ let
         { ... }:
         {
           virtualisation.useBootLoader = true;
-          boot.initrd.secrets = {
-            "/test" = secretInStore;
+          boot.initrd.secretPaths = {
+            "/test".source = secretInStore;
 
             # This should *not* need to be copied in postMountCommands
-            "/run/keys/test" = secretInStore;
+            "/run/keys/test".source = secretInStore;
           };
           boot.initrd.postMountCommands = ''
             cp /test /mnt-root/secret-from-initramfs
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 892c066c568b..50fbae448993 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -67,7 +67,7 @@ let
           boot.loader.systemd-boot.enable = true;
         ''}
 
-        boot.initrd.secrets."/etc/secret" = "/etc/nixos/secret";
+        boot.initrd.secretPaths."/etc/secret".source = "/etc/nixos/secret";
 
         ${optionalString clevisTest ''
           boot.kernelParams = [ "console=tty0" "ip=192.168.1.1:::255.255.255.0::eth1:none" ];
@@ -1385,7 +1385,7 @@ in
   };
 
   # Full disk encryption (root, kernel and initrd encrypted) using GRUB, GPT/UEFI,
-  # LVM-on-LUKS and a keyfile in initrd.secrets to enter the passphrase once
+  # LVM-on-LUKS and a keyfile in initrd.secretPaths to enter the passphrase once
   fullDiskEncryption = makeInstallerTest "fullDiskEncryption" {
     createPartitions = ''
       installer.succeed(
@@ -1419,7 +1419,7 @@ in
       boot.loader.grub.enableCryptodisk = true;
       boot.loader.efi.efiSysMountPoint = "/boot/efi";
 
-      boot.initrd.secrets."/luks.key" = "/etc/nixos/luks.key";
+      boot.initrd.secretPaths."/luks.key" = "/etc/nixos/luks.key";
       boot.initrd.luks.devices.crypt =
         { device  = "/dev/vda2";
           keyFile = "/luks.key";
diff --git a/nixos/tests/systemd-initrd-luks-keyfile.nix b/nixos/tests/systemd-initrd-luks-keyfile.nix
index 8b7f28947f72..23627c433c63 100644
--- a/nixos/tests/systemd-initrd-luks-keyfile.nix
+++ b/nixos/tests/systemd-initrd-luks-keyfile.nix
@@ -38,7 +38,7 @@ in
           };
         };
         virtualisation.rootDevice = "/dev/mapper/cryptroot";
-        boot.initrd.secrets."/etc/cryptroot.key" = keyfile;
+        boot.initrd.secretPaths."/etc/cryptroot.key".source = keyfile;
       };
     };
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index e9bee7a245d4..8089fd560861 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -60,8 +60,8 @@ cfgbootnone = """  # Disable bootloader.
 """
 
 cfgbootgrubcrypt = """  # Setup keyfile
-  boot.initrd.secrets = {
-    "/boot/crypto_keyfile.bin" = null;
+  boot.initrd.secretPaths = {
+    "/boot/crypto_keyfile.bin".source = null;
   };
 
   boot.loader.grub.enableCryptodisk = true;
diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index fe3a8bf26d45..02ec8d66bd33 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -252,7 +252,7 @@ if [[ -z $noBootLoader ]]; then
       # system. This preserves the validity of their absolute paths after changing
       # the root with `nixos-enter`.
       # Without this the bootloader installation may fail due to options that
-      # contain paths referenced during evaluation, like initrd.secrets.
+      # contain paths referenced during evaluation, like initrd.secretPaths.
       # when not root, re-execute the script in an unshared namespace
       mount --rbind --mkdir / "$mountPoint"
       mount --make-rslave "$mountPoint"
