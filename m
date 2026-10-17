From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: test bcachefsEncrypted against multiple kernels
Date: Sat, 17 Oct 2026 14:49:18 +0000
Message-ID: <575290.patch.3705e499189a@nixpkgs.nixlore.dev>
In-Reply-To: <575290@nixpkgs.nixlore.dev>
References: <575290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575290/commits/3705e499189a3cdd3f3c2d50a2c969f6f090321d
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an out of tree kernel module, and supports multiple kernel
versions,
so add bcachefsEncrypted tests for latest and rc kernels for sanity.

It's to make sure we don't ship a broken tools/kernel module.

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/tests/installer.nix                  | 104 +++++++++++++--------
 pkgs/by-name/bc/bcachefs-tools/package.nix |   8 +-
 2 files changed, 72 insertions(+), 40 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index c3319c00dcc1..27e521ff6dbf 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1182,6 +1182,63 @@ let
         '';
       };
 
+  # To test bcachefsEncrypted against multiple kernels
+  mkBcachefsEncryptedTest =
+    {
+      nameSuffix ? "",
+      # Name of a pkgs.linuxPackages* attribute, e.g. "linuxPackages_latest".
+      kernelAttribute ? null,
+    }:
+    makeInstallerTest "bcachefs-encrypted${nameSuffix}" {
+      extraInstallerConfig = {
+        boot = {
+          supportedFilesystems = [ "bcachefs" ];
+        }
+        // optionalAttrs (kernelAttribute != null) {
+          kernelPackages = pkgs.${kernelAttribute};
+        };
+
+        # disable zfs so we can support latest kernel if needed
+        imports = [ no-zfs-module ];
+
+        environment.systemPackages = with pkgs; [ keyutils ];
+      };
+
+      extraConfig = ''
+        boot.kernelParams = lib.mkAfter [ "console=tty0" ];
+      ''
+      + optionalString (kernelAttribute != null) ''
+        boot.kernelPackages = pkgs.${kernelAttribute};
+      '';
+
+      enableOCR = true;
+      postBootCommands = ''
+        # Enter it wrong once
+        target.wait_for_text("enter passphrase for ")
+        target.send_chars("wrong\n")
+        # Then enter it right.
+        target.wait_for_text("enter passphrase for ")
+        target.send_chars("password\n")
+      '';
+
+      createPartitions = ''
+        installer.succeed(
+          "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
+          + " mkpart primary ext2 1M 100MB"          # /boot
+          + " mkpart primary linux-swap 100M 1024M"  # swap
+          + " mkpart primary 1024M -1s",             # /
+          "udevadm settle",
+          "mkswap /dev/vda2 -L swap",
+          "swapon -L swap",
+          "echo password | mkfs.bcachefs -L root --encrypted /dev/vda3",
+          "echo password | bcachefs unlock -k session /dev/vda3",
+          "echo password | mount -t bcachefs /dev/vda3 /mnt",
+          "mkfs.ext3 -L boot /dev/vda1",
+          "mkdir -p /mnt/boot",
+          "mount /dev/vda1 /mnt/boot",
+        )
+      '';
+    };
 in
 {
 
@@ -1647,47 +1704,16 @@ in
     '';
   };
 
-  bcachefsEncrypted = makeInstallerTest "bcachefs-encrypted" {
-    extraInstallerConfig = {
-      boot.supportedFilesystems = [ "bcachefs" ];
-
-      # disable zfs so we can support latest kernel if needed
-      imports = [ no-zfs-module ];
-
-      environment.systemPackages = with pkgs; [ keyutils ];
-    };
-
-    extraConfig = ''
-      boot.kernelParams = lib.mkAfter [ "console=tty0" ];
-    '';
+  bcachefsEncrypted = mkBcachefsEncryptedTest { };
 
-    enableOCR = true;
-    postBootCommands = ''
-      # Enter it wrong once
-      target.wait_for_text("enter passphrase for ")
-      target.send_chars("wrong\n")
-      # Then enter it right.
-      target.wait_for_text("enter passphrase for ")
-      target.send_chars("password\n")
-    '';
+  bcachefsEncryptedLatestKernel = mkBcachefsEncryptedTest {
+    nameSuffix = "-latest-kernel";
+    kernelAttribute = "linuxPackages_latest";
+  };
 
-    createPartitions = ''
-      installer.succeed(
-        "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-        + " mkpart primary ext2 1M 100MB"          # /boot
-        + " mkpart primary linux-swap 100M 1024M"  # swap
-        + " mkpart primary 1024M -1s",             # /
-        "udevadm settle",
-        "mkswap /dev/vda2 -L swap",
-        "swapon -L swap",
-        "echo password | mkfs.bcachefs -L root --encrypted /dev/vda3",
-        "echo password | bcachefs unlock -k session /dev/vda3",
-        "echo password | mount -t bcachefs /dev/vda3 /mnt",
-        "mkfs.ext3 -L boot /dev/vda1",
-        "mkdir -p /mnt/boot",
-        "mount /dev/vda1 /mnt/boot",
-      )
-    '';
+  bcachefsEncryptedRcKernel = mkBcachefsEncryptedTest {
+    nameSuffix = "-rc-kernel";
+    kernelAttribute = "linuxPackages_testing";
   };
 
   bcachefsMulti = makeInstallerTest "bcachefs-multi" {
diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 437784edbb35..b51593ac514c 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -139,7 +139,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     tests = {
       smoke-test = nixosTests.bcachefs;
-      inherit (nixosTests.installer) bcachefsSimple bcachefsEncrypted bcachefsMulti;
+      inherit (nixosTests.installer)
+        bcachefsSimple
+        bcachefsEncrypted
+        bcachefsMulti
+        bcachefsEncryptedLatestKernel
+        bcachefsEncryptedRcKernel
+        ;
     };
 
     updateScript = nix-update-script { };
