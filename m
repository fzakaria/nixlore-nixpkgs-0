From: "Walter McKelvie" <walt@mckelvie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: make removeLinuxDRM unlock crypto API and NEON symbols
Date: Wed, 04 Nov 2026 21:37:30 +0000
Message-ID: <583329.patch.a9dc18c89cb7@nixpkgs.nixlore.dev>
In-Reply-To: <583329@nixpkgs.nixlore.dev>
References: <583329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583329/commits/a9dc18c89cb7ce49d351389d10b7291014fb93ba
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/tasks/filesystems/zfs.nix       | 66 +++++++++++++++++--
 2 files changed, 64 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4b72736cb1a7..46b4c84a2ae9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -634,6 +634,8 @@ The above example can be migrated via the following structured code block:
 - `services.phpfpm.pools.<name>.phpOptions`, `services.phpfpm.phpOptions` and `services.httpd.phpOptions` are now attribute sets instead of strings.
   Supplying the PHP configuration as strings is still supported for this release but prints a deprecation warning and will be removed in a future release. Please migrate, e.g. `services.phpfpm.pools.<name>.phpOptions = { "date.timezone" = "CET"; };`.
 
+- [](#opt-boot.zfs.removeLinuxDRM) now exports the kernel's crypto API and NEON symbols to ZFS. This enables encryption through the kernel's crypto drivers (including accelerators) with ZFS 2.5 and later, as well as SIMD checksums and RAID-Z on aarch64.
+
 - [`virtualisation.qemu.firmware.enable`](#opt-virtualisation.qemu.firmware.enable) has been added to install QEMU firmware descriptors to {file}`/etc/qemu/firmware`, making the corresponding firmware images discoverable by tools such as `systemd-vmspawn`. By default this exposes the firmware bundled with QEMU. Further firmware can be added via [`virtualisation.qemu.firmware.packages`](#opt-virtualisation.qemu.firmware.packages), for example the new `OVMF-amdsev` and `OVMF-inteltdx` packages, which provide UEFI firmware for AMD SEV-SNP and Intel TDX confidential VMs.
 
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 9355bdfc8340..1ab1eeb5fe5c 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -32,6 +32,53 @@ let
   inInitrd = config.boot.initrd.supportedFilesystems.zfs or false;
   inSystem = config.boot.supportedFilesystems.zfs or false;
 
+  # GPL-only kernel exports usable by ZFS
+  removeLinuxDRMSymbols = [
+    # Kernel crypto API
+    "crypto_aead_decrypt"
+    "crypto_aead_encrypt"
+    "crypto_aead_setauthsize"
+    "crypto_aead_setkey"
+    "crypto_alloc_aead"
+    "crypto_alloc_shash"
+    "crypto_destroy_tfm"
+    "crypto_req_done"
+    "crypto_shash_digest"
+    "crypto_shash_finup"
+    "crypto_shash_init"
+    "crypto_shash_setkey"
+    # Kernel NEON for SIMD on aarch64
+    "kernel_neon_begin"
+    "kernel_neon_end"
+  ];
+
+  # Generate patch from the kernel's source, using the method of
+  # makeHardcodeGsettingsPatch so that it doesn't break when surrounding code
+  # changes. Replaces EXPORT_SYMBOL_GPL with EXPORT_SYMBOL for each symbol in
+  # removeLinuxDRMSymbols.
+  removeLinuxDRMPatch =
+    kernel:
+    pkgs.runCommand "linux-${kernel.version}-zfs-remove-linux-drm.patch"
+      {
+        inherit (kernel) src;
+        nativeBuildInputs = [ pkgs.gitMinimal ];
+      }
+      ''
+        unpackPhase
+        cd "''${sourceRoot:-.}"
+        git init --quiet
+        git add --all --force
+
+        pattern='EXPORT_SYMBOL_GPL\((${lib.concatStringsSep "|" removeLinuxDRMSymbols})\)'
+        (git grep -z -l -E "$pattern" || true) | xargs -0 -r sed -i -E "s/$pattern/EXPORT_SYMBOL(\1)/"
+
+        git diff > $out
+        if [ ! -s $out ]; then
+          echo "boot.zfs.removeLinuxDRM: this kernel exports none of the symbols as GPL-only."
+          exit 1
+        fi
+      '';
+
   autosnapPkg = pkgs.zfstools.override {
     zfs = cfgZfs.package;
   };
@@ -432,11 +479,17 @@ in
         type = lib.types.bool;
         default = false;
         description = ''
-          Patch the kernel to change symbols needed by ZFS from
-          EXPORT_SYMBOL_GPL to EXPORT_SYMBOL.
+          Patch the kernel to change symbols usable by ZFS from
+          EXPORT_SYMBOL_GPL to EXPORT_SYMBOL. This currently includes:
+
+          - Encryption through the kernel's crypto drivers. This enables
+            hardware-accelerated crypto on platforms unsupported by ZFS,
+            including aarch64 crypto extensions and dedicated crypto
+            accelerators on all architectures.
+          - Accelerated SIMD implementation of checksums and RAID-Z on
+            aarch64-linux.
 
-          Currently has no effect, but may again in future if a kernel
-          update breaks ZFS due to symbols being newly changed to GPL.
+          Enabling this option rebuilds the kernel.
         '';
       };
     };
@@ -720,6 +773,11 @@ in
         extraModulePackages = [
           cfgZfs.modulePackage
         ];
+
+        kernelPatches = lib.optional cfgZfs.removeLinuxDRM {
+          name = "zfs-remove-linux-drm";
+          patch = removeLinuxDRMPatch config.boot.kernelPackages.kernel;
+        };
       };
 
       boot.initrd = lib.mkIf inInitrd {
