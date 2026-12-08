From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iso-image: add isoImage.grubExtraEntries
Date: Tue, 08 Dec 2026 19:29:16 +0000
Message-ID: <599545.patch.4743661933f2@nixpkgs.nixlore.dev>
In-Reply-To: <599545@nixpkgs.nixlore.dev>
References: <599545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599545/commits/4743661933f2f3c64756d17c48d4c6799c954edb
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extra EFI GRUB menu entries, like `boot.loader.grub.extraEntries`. I
would like to use it to chainload an EFI binary added via
`isoImage.contents`.

The implementation is artisanal, the test was written by an LLM.

```
$ nix-build -A nixosTests.boot.uefiCdrom
<...>
[84.64s] machine: (finished: must succeed: nix store verify --no-trust -r --option experimental-features nix-command /run/current-system, in 49.75 seconds)
[84.64s] subtest: Check the extra GRUB entry in the ISO's grub.cfg
[84.64s] machine: must succeed: cat /iso/EFI/BOOT/grub.cfg
[84.68s] machine: (finished: must succeed: cat /iso/EFI/BOOT/grub.cfg, in 0.04 seconds)
[84.68s] (finished: subtest: Check the extra GRUB entry in the ISO's grub.cfg, in 0.04 seconds)
<...>
[90.23s] machine: (finished: waiting for the VM to power off, in 1.85 seconds)
[90.23s] (finished: run the VM test script, in 90.23 seconds)
[90.23s] test script finished in 90.23s
[90.23s] cleanup
[90.23s] (finished: cleanup, in 0.00 seconds)
/nix/store/6c1w49brdlcgapsk4xz487sfly6g5fpn--test-run-boot-uefi-cdrom
```
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 24 +++++++++++++++++++-
 nixos/tests/boot.nix                         | 18 ++++++++++++++-
 2 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index ff3277de9409..576c773b93e2 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -301,6 +301,13 @@ let
     ''}
   '';
 
+  grubExtraEntries = lib.optionalString (config.isoImage.grubExtraEntries != "") ''
+    EOF
+    cat ${pkgs.writeText "grub-extra-entries.cfg" config.isoImage.grubExtraEntries} \
+      >> $out/EFI/BOOT/grub.cfg
+    cat <<EOF >> $out/EFI/BOOT/grub.cfg
+  '';
+
   # The EFI boot image.
   # Notes about grub:
   #  * Yes, the grubMenuCfg has to be repeated in all submenus. Otherwise you
@@ -434,7 +441,7 @@ let
           ) optionsSubMenus}
         }
 
-        ${lib.optionalString config.boot.loader.grub.memtest86.enable ''
+        ${grubExtraEntries}${lib.optionalString config.boot.loader.grub.memtest86.enable ''
           menuentry 'Memtest86+' --class debug {
             linux (\$root)/boot/memtest.bin ${toString config.boot.loader.grub.memtest86.params}
           }
@@ -697,6 +704,21 @@ in
       '';
     };
 
+    isoImage.grubExtraEntries = lib.mkOption {
+      default = "";
+      type = lib.types.lines;
+      example = ''
+        menuentry 'iPXE' {
+          chainloader ($root)/ipxe.efi
+        }
+      '';
+      description = ''
+        Additional GRUB menu entries for EFI boot, placed before the
+        Memtest86+. Files they reference can be added with
+        {option}`isoImage.contents`.
+      '';
+    };
+
     isoImage.prependToMenuLabel = lib.mkOption {
       default = "";
       type = lib.types.str;
diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index ecc6240fc888..cdc526436e11 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -62,13 +62,25 @@ let
     in
     "${qemu} ${flagsStr}";
 
+  # Shell-hostile on purpose: it must reach the ISO's grub.cfg verbatim.
+  grubExtraEntries = ''
+    menuentry 'extra $x `y` "z"' {
+      echo "\$root ''${root}" '
+    EOF
+    '
+    }
+  '';
+
   iso =
     (import ../lib/eval-config.nix {
       system = null;
       modules = [
         ../modules/installer/cd-dvd/installation-cd-minimal.nix
         ../modules/testing/test-instrumentation.nix
-        { nixpkgs.pkgs = pkgs; }
+        {
+          nixpkgs.pkgs = pkgs;
+          isoImage.grubExtraEntries = grubExtraEntries;
+        }
       ];
     }).config.system.build.isoImage;
 
@@ -99,6 +111,10 @@ let
         machine.wait_for_unit("multi-user.target")
         machine.succeed("nix store verify --no-trust -r --option experimental-features nix-command /run/current-system")
 
+        with subtest("Check the extra GRUB entry in the ISO's grub.cfg"):
+            grub_cfg = machine.succeed("cat /iso/EFI/BOOT/grub.cfg")
+            assert ${builtins.toJSON grubExtraEntries} in grub_cfg
+
         with subtest("Check whether the channel got installed correctly"):
             machine.succeed("nix-instantiate --dry-run '<nixpkgs>' -A hello")
             machine.succeed("nix-env --dry-run -iA nixos.procps")
