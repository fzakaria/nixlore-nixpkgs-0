From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: update OVMF consumers to ovmf package set
Date: Thu, 21 May 2026 15:41:46 +0000
Message-ID: <522698.patch.dd1e440f4585@nixpkgs.nixlore.dev>
In-Reply-To: <522698@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698/commits/dd1e440f45855a2e1d15b31314f9ccf562ce964e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update in-tree references to the OVMF, OVMFFull, and OVMF-xen
top-level attributes (now warnAlias-only) to use the corresponding
ovmf.qemu / ovmf.full / ovmf.xen attributes from the new package set.

Assisted-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 nixos/lib/make-disk-image.nix            |  2 +-
 nixos/modules/virtualisation/incus.nix   | 10 +++++-----
 nixos/modules/virtualisation/qemu-vm.nix |  4 ++--
 nixos/tests/boot.nix                     |  4 ++--
 nixos/tests/limine/secure-boot.nix       |  2 +-
 nixos/tests/systemd-initrd-luks-tpm2.nix |  2 +-
 nixos/tests/systemd-repart.nix           |  2 +-
 pkgs/by-name/go/goldboot/package.nix     |  4 ++--
 pkgs/by-name/mi/minikube/package.nix     |  6 +++---
 pkgs/by-name/qu/quickemu/package.nix     |  7 +++----
 pkgs/by-name/vi/virt-v2v/package.nix     |  6 +++---
 pkgs/by-name/xe/xen/package.nix          |  4 ++--
 12 files changed, 26 insertions(+), 27 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index f9785333a7a8..385be35e87be 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -139,7 +139,7 @@
   touchEFIVars ? false,
 
   # OVMF firmware derivation
-  OVMF ? pkgs.OVMF.fd,
+  OVMF ? pkgs.ovmf.qemu.fd,
 
   # EFI firmware
   efiFirmware ? OVMF.firmware,
diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 83a5a731ccb7..485ca8abc3b7 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -96,7 +96,7 @@ let
     ];
 
   # https://github.com/lxc/incus/blob/cff35a29ee3d7a2af1f937cbb6cf23776941854b/internal/server/instance/drivers/driver_qemu.go#L123
-  OVMF2MB = pkgs.OVMF.override {
+  OVMF2MB = pkgs.ovmf.qemu.override {
     secureBoot = true;
     fdSize2MB = true;
   };
@@ -119,15 +119,15 @@ let
 
       {
         name = "OVMF_CODE.4MB.fd";
-        path = "${pkgs.OVMFFull.fd}/FV/${ovmf-prefix}_CODE.fd";
+        path = "${pkgs.ovmf.full.fd}/FV/${ovmf-prefix}_CODE.fd";
       }
       {
         name = "OVMF_VARS.4MB.fd";
-        path = "${pkgs.OVMFFull.fd}/FV/${ovmf-prefix}_VARS.fd";
+        path = "${pkgs.ovmf.full.fd}/FV/${ovmf-prefix}_VARS.fd";
       }
       {
         name = "OVMF_VARS.4MB.ms.fd";
-        path = "${pkgs.OVMFFull.fd}/FV/${ovmf-prefix}_VARS.fd";
+        path = "${pkgs.ovmf.full.fd}/FV/${ovmf-prefix}_VARS.fd";
       }
     ]
     ++ lib.optionals pkgs.stdenv.hostPlatform.isx86_64 [
@@ -392,7 +392,7 @@ in
         # Support use of VM instance
         mrix ${pkgs.qemu_kvm}/bin/*,
         k ${OVMF2MB.fd}/FV/*.fd,
-        k ${pkgs.OVMFFull.fd}/FV/*.fd,
+        k ${pkgs.ovmf.full.fd}/FV/*.fd,
       ''
       + lib.optionalString pkgs.stdenv.hostPlatform.isx86_64 ''
         k ${pkgs.seabios-qemu}/share/seabios/bios.bin,
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 01d0c6cca8c8..c2051f1ee17a 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -999,11 +999,11 @@ in
       OVMF = mkOption {
         type = types.package;
         default =
-          (pkgs.OVMF.override {
+          (pkgs.ovmf.qemu.override {
             secureBoot = cfg.useSecureBoot;
           }).fd;
         defaultText = ''
-          (pkgs.OVMF.override {
+          (pkgs.ovmf.qemu.override {
                     secureBoot = cfg.useSecureBoot;
                   }).fd'';
         description = "OVMF firmware package, defaults to OVMF configured with secure boot if needed.";
diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index d1ac1a8769fe..121cba2e991c 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -52,9 +52,9 @@ let
       ]
       ++ lib.optionals uefi [
         "-drive"
-        "if=pflash,format=raw,unit=0,readonly=on,file=${pkgs.OVMF.firmware}"
+        "if=pflash,format=raw,unit=0,readonly=on,file=${pkgs.ovmf.qemu.firmware}"
         "-drive"
-        "if=pflash,format=raw,unit=1,readonly=on,file=${pkgs.OVMF.variables}"
+        "if=pflash,format=raw,unit=1,readonly=on,file=${pkgs.ovmf.qemu.variables}"
       ]
       ++ extraFlags;
 
diff --git a/nixos/tests/limine/secure-boot.nix b/nixos/tests/limine/secure-boot.nix
index 798b200dee32..c24d395f8a77 100644
--- a/nixos/tests/limine/secure-boot.nix
+++ b/nixos/tests/limine/secure-boot.nix
@@ -16,7 +16,7 @@
       virtualisation.useBootLoader = true;
       virtualisation.useEFIBoot = true;
       virtualisation.useSecureBoot = true;
-      virtualisation.efi.OVMF = pkgs.OVMFFull.fd;
+      virtualisation.efi.OVMF = pkgs.ovmf.full.fd;
       virtualisation.efi.keepVariables = true;
 
       boot.loader.efi.canTouchEfiVariables = true;
diff --git a/nixos/tests/systemd-initrd-luks-tpm2.nix b/nixos/tests/systemd-initrd-luks-tpm2.nix
index 931959f05464..a003048b88f8 100644
--- a/nixos/tests/systemd-initrd-luks-tpm2.nix
+++ b/nixos/tests/systemd-initrd-luks-tpm2.nix
@@ -11,7 +11,7 @@
         useBootLoader = true;
         # Booting off the TPM2-encrypted device requires an available init script
         mountHostNixStore = true;
-        efi.OVMF = pkgs.OVMFFull; # this really should be the default. Only OVMFFull contains TCG
+        efi.OVMF = pkgs.ovmf.full; # this really should be the default. Only ovmf.full contains TCG
         useEFIBoot = true;
         tpm.enable = true;
       };
diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
index a991709a5c66..5fe06e9dd2a2 100644
--- a/nixos/tests/systemd-repart.nix
+++ b/nixos/tests/systemd-repart.nix
@@ -286,7 +286,7 @@ in
         virtualisation = {
           useEFIBoot = true;
           tpm.enable = true;
-          efi.OVMF = pkgs.OVMFFull;
+          efi.OVMF = pkgs.ovmf.full;
           useDefaultFilesystems = false;
           fileSystems = {
             "/state" = {
diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
index c4bfe46363bc..cbb4dea033fe 100644
--- a/pkgs/by-name/go/goldboot/package.nix
+++ b/pkgs/by-name/go/goldboot/package.nix
@@ -5,7 +5,7 @@
   versionCheckHook,
   pkg-config,
   zstd,
-  OVMF,
+  ovmf,
   qemu,
   qemu-utils,
   openssl,
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     zstd
-    OVMF
+    ovmf.qemu
     qemu
     qemu-utils
     openssl
diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 1fcb9f03564f..ec62878f7197 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -10,7 +10,7 @@
   withQemu ? false,
   qemu,
   makeWrapper,
-  OVMF,
+  ovmf,
 }:
 
 buildGoModule (finalAttrs: {
@@ -40,8 +40,8 @@ buildGoModule (finalAttrs: {
   + (lib.optionalString (withQemu && stdenv.hostPlatform.isLinux) ''
     substituteInPlace \
       pkg/minikube/registry/drvs/qemu2/qemu2.go \
-      --replace "/usr/share/OVMF/OVMF_CODE.fd" "${OVMF.firmware}" \
-      --replace "/usr/share/AAVMF/AAVMF_CODE.fd" "${OVMF.firmware}"
+      --replace "/usr/share/OVMF/OVMF_CODE.fd" "${ovmf.qemu.firmware}" \
+      --replace "/usr/share/AAVMF/AAVMF_CODE.fd" "${ovmf.qemu.firmware}"
   '');
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index cb1bdfc61070..3b34b03c3b5d 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -25,8 +25,7 @@
   xdg-user-dirs,
   xrandr,
   zsync,
-  OVMF,
-  OVMFFull,
+  ovmf,
   testers,
   installShellFiles,
 }:
@@ -70,8 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed -i \
-      -e '/OVMF_CODE_4M.secboot.fd/s|ovmfs=(|ovmfs=("${OVMFFull.firmware}","${OVMFFull.variables}" |' \
-      -e '/OVMF_CODE_4M.fd/s|ovmfs=(|ovmfs=("${OVMF.firmware}","${OVMF.variables}" |' \
+      -e '/OVMF_CODE_4M.secboot.fd/s|ovmfs=(|ovmfs=("${ovmf.full.firmware}","${ovmf.full.variables}" |' \
+      -e '/OVMF_CODE_4M.fd/s|ovmfs=(|ovmfs=("${ovmf.qemu.firmware}","${ovmf.qemu.variables}" |' \
       -e '/cp "''${VARS_IN}" "''${VARS_OUT}"/a chmod +w "''${VARS_OUT}"' \
       -e 's/Icon=.*qemu.svg/Icon=qemu/' \
       -e 's,\[ -x "\$(command -v smbd)" \],true,' \
diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
index 642f5e84b83f..fa1b77526def 100644
--- a/pkgs/by-name/vi/virt-v2v/package.nix
+++ b/pkgs/by-name/vi/virt-v2v/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
   autoreconfHook,
   bash-completion,
-  OVMF,
+  ovmf,
   qemu,
   ocamlPackages,
   perl,
@@ -39,8 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # TODO: allow guest != host CPU ISA
     substituteInPlace output/output_qemu.ml \
-        --replace-fail '/usr/share/OVMF' ""${OVMF.fd}/FV/" \
-        --replace-fail '/usr/share/AAVMF' ""${OVMF.fd}/FV/"
+        --replace-fail '/usr/share/OVMF' ""${ovmf.qemu.fd}/FV/" \
+        --replace-fail '/usr/share/AAVMF' ""${ovmf.qemu.fd}/FV/"
 
     patchShebangs .
   '';
diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 97fcdac5c16d..33debd46d18b 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -36,7 +36,7 @@
   withIPXE ? true,
   ipxe,
   withOVMF ? true,
-  OVMF-xen,
+  ovmf,
   withSeaBIOS ? true,
   seabios-qemu,
 
@@ -276,7 +276,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-qemu-traditional"
     "--with-system-qemu"
     (if withSeaBIOS then "--with-system-seabios=${seabios-qemu.firmware}" else "--disable-seabios")
-    (if withOVMF then "--with-system-ovmf=${OVMF-xen.mergedFirmware}" else "--disable-ovmf")
+    (if withOVMF then "--with-system-ovmf=${ovmf.xen.mergedFirmware}" else "--disable-ovmf")
     (if withIPXE then "--with-system-ipxe=${ipxe.firmware}" else "--disable-ipxe")
     (enableFeature withFlask "xsmpolicy")
   ];
