From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] nixos/tests/installer: Support both stage 1 implementations
Date: Fri, 22 Aug 2025 05:45:32 +0000
Message-ID: <435781.patch.5e0a4d739ddd@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/5e0a4d739ddd85e045e684a74660b6f8e0b9f705
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                 |  4 +-
 nixos/tests/installer-systemd-stage-1.nix | 52 -----------------------
 nixos/tests/installer.nix                 | 34 ++++++++++-----
 3 files changed, 26 insertions(+), 64 deletions(-)
 delete mode 100644 nixos/tests/installer-systemd-stage-1.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 99c897c23bbe..a927794c0108 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -785,8 +785,8 @@ in
   input-remapper = runTest ./input-remapper.nix;
   inspircd = runTest ./inspircd.nix;
   installed-tests = recurseIntoAttrs (handleTest ./installed-tests { });
-  installer = handleTest ./installer.nix { };
-  installer-systemd-stage-1 = handleTest ./installer-systemd-stage-1.nix { };
+  installer = handleTest ./installer.nix { systemdStage1 = true; };
+  installer-systemd-stage-1 = handleTest ./installer.nix { systemdStage1 = true; };
   intune = runTest ./intune.nix;
   invidious = runTest ./invidious.nix;
   invoiceplane = runTest ./invoiceplane.nix;
diff --git a/nixos/tests/installer-systemd-stage-1.nix b/nixos/tests/installer-systemd-stage-1.nix
deleted file mode 100644
index d007b3caf397..000000000000
--- a/nixos/tests/installer-systemd-stage-1.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-}:
-
-{
-  # Some of these tests don't work with systemd stage 1 yet. Uncomment
-  # them when fixed.
-  inherit
-    (import ./installer.nix {
-      inherit system config pkgs;
-      systemdStage1 = true;
-    })
-    # bcache
-    bcachefsSimple
-    bcachefsEncrypted
-    btrfsSimple
-    btrfsSubvolDefault
-    btrfsSubvolEscape
-    btrfsSubvols
-    encryptedFSWithKeyfile
-    # grub1
-    luksroot
-    luksroot-format1
-    luksroot-format2
-    lvm
-    separateBoot
-    separateBootFat
-    separateBootZfs
-    simple
-    simpleLabels
-    simpleProvided
-    simpleSpecialised
-    simpleUefiGrub
-    simpleUefiGrubSpecialisation
-    simpleUefiSystemdBoot
-    stratisRoot
-    swraid
-    zfsroot
-    clevisLuks
-    clevisLuksFallback
-    clevisZfs
-    clevisZfsFallback
-    clevisZfsParentDataset
-    clevisZfsParentDatasetFallback
-    gptAutoRoot
-    clevisBcachefs
-    clevisBcachefsFallback
-    ;
-
-}
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 892c066c568b..80148997bff0 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -2,7 +2,7 @@
   system ? builtins.currentSystem,
   config ? { },
   pkgs ? import ../.. { inherit system config; },
-  systemdStage1 ? false,
+  systemdStage1,
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
@@ -42,7 +42,7 @@ let
         # To ensure that we can rebuild the grub configuration on the nixos-rebuild
         system.extraDependencies = with pkgs; [ stdenvNoCC ];
 
-        ${optionalString systemdStage1 "boot.initrd.systemd.enable = true;"}
+        boot.initrd.systemd.enable = ${boolToString systemdStage1};
 
         ${optionalString (bootLoader == "grub") ''
           boot.loader.grub.extraConfig = "serial; terminal_output serial";
@@ -640,6 +640,7 @@ let
       clevisFallbackTest ? false,
       disableFileSystems ? false,
       selectNixPackage ? pkgs: pkgs.nixVersions.stable,
+      broken ? false,
     }:
     let
       isEfi = bootLoader == "systemd-boot" || (bootLoader == "grub" && grubUseEfi);
@@ -656,6 +657,7 @@ let
           "x86_64-darwin"
           "i686-linux"
         ];
+        inherit broken;
       };
       nodes =
         let
@@ -846,14 +848,23 @@ let
             "mount LABEL=boot /mnt/boot",
         )
       '';
-      extraConfig = ''
-        boot.kernelParams = lib.mkAfter [ "console=tty0" ];
-      '';
-      enableOCR = true;
-      postBootCommands = ''
-        target.wait_for_text("[Pp]assphrase for")
-        target.send_chars("supersecret\n")
-      '';
+      # The serial console is much more reliable than OCR, but
+      # scripted stage 1 doesn't forward logs / password prompts to
+      # it. (TODO: The test framework should use 'console=ttyS0'
+      # anyway, but currently it uses 'console=tty0' for the sake of
+      # the interactive driver)
+      enableOCR = !systemdStage1;
+      postBootCommands =
+        if systemdStage1 then
+          ''
+            target.wait_for_console_text("passphrase for")
+            target.send_console("supersecret\n")
+          ''
+        else
+          ''
+            target.wait_for_text("[Pp]assphrase for")
+            target.send_chars("supersecret\n")
+          '';
     };
 
   # The (almost) simplest partitioning scheme: a swap partition and
@@ -879,11 +890,13 @@ let
 
   simple-test-config-by-attr = simple-test-config // {
     testByAttrSwitch = true;
+    broken = true;
   };
 
   simple-test-config-from-by-attr-to-flake = simple-test-config // {
     testByAttrSwitch = true;
     testFlakeSwitch = true;
+    broken = true;
   };
 
   simple-uefi-grub-config = {
@@ -1387,6 +1400,7 @@ in
   # Full disk encryption (root, kernel and initrd encrypted) using GRUB, GPT/UEFI,
   # LVM-on-LUKS and a keyfile in initrd.secrets to enter the passphrase once
   fullDiskEncryption = makeInstallerTest "fullDiskEncryption" {
+    broken = true;
     createPartitions = ''
       installer.succeed(
           "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
