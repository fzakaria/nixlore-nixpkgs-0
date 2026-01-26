From: "shaogme" <shaogme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel/modules-closure.sh: depmod fails on Linux 6.12+ due to missing modules.builtin.modinfo
Date: Mon, 26 Jan 2026 18:28:31 +0000
Message-ID: <484105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484105
X-GitHub-Login: shaogme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When building a NixOS system with `hardware.enableAllHardware = false;` (which triggers the creation of a shrunk kernel modules closure) using **Linux Kernel 6.12**, the build fails during the `depmod` step.

The error indicates that `depmod` cannot find `modules.builtin.modinfo`:

```
depmod: WARNING: could not open modules.builtin.modinfo at /nix/store/...-linux-6.12.67-modules-shrunk/lib/modules/6.12.67: No such file or directory
```

### Steps to reproduce

You can reproduce this issue using the following steps:

1. Clone the repository:
   ```bash
   git clone https://github.com/shaogme/nixos-images.git
   cd nixos-images
   ```

2. Modify `nix/iso/installer.nix`. Replace the `hardware.enableAllHardware = true;` line (around line 13) with the following configuration to trigger the `modules-shrunk` build:

   ```nix
     hardware.enableAllHardware = false;

     boot.initrd.availableKernelModules = [
       # Storage
       "nvme" "ahci" "xhci_pci" "ehci_pci" "usb_storage" "sd_mod" "sr_mod"
       # VirtIO
       "virtio_blk" "virtio_pci" "virtio_scsi"
       # Input
       "usbhid" "hid_generic"
     ];
   ```

3. Run the build:
   ```bash
   nix-build iso.nix
   ```

### Expected behaviour

Successfully build iso.

### Screenshots

_No response_

### Relevant log output

```console
root module: virtio_scsi
  dependency already copied: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/virtio/virtio_ring.ko.xz
  dependency already copied: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/virtio/virtio.ko.xz
  dependency already copied: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/scsi/scsi_common.ko.xz
  dependency already copied: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/scsi/scsi_mod.ko.xz
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/scsi/virtio_scsi.ko.xz
root module: xhci_hcd
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/usb/host/xhci-hcd.ko.xz
root module: xhci_pci
  dependency already copied: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/usb/host/xhci-hcd.ko.xz
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/usb/host/xhci-pci.ko.xz
root module: dm_mod
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/dax/dax.ko.xz
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/md/dm-mod.ko.xz
root module: loop
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/drivers/block/loop.ko.xz
root module: nls_cp437
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/fs/nls/nls_cp437.ko.xz
root module: nls_iso8859-1
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/fs/nls/nls_iso8859-1.ko.xz
root module: overlay
  dependency already copied: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/fs/overlayfs/overlay.ko.xz
root module: vfat
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/fs/fat/fat.ko.xz
  copying dependency: /nix/store/9zrv5pl8b33yg7wrv3j8ry5fil2ahpk3-linux-6.12.67-modules/lib/modules/6.12.67/kernel/fs/fat/vfat.ko.xz
lib/firmware/edid not found, skipping.
depmod: WARNING: could not open modules.builtin.modinfo at /nix/store/z83lnr3gvjz4r4bwlny55qwpdjlhr9ad-linux-6.12.67-modules-shrunk/lib/modules/6.12.67: No such file or directory
error: path '/nix/store/z83lnr3gvjz4r4bwlny55qwpdjlhr9ad-linux-6.12.67-modules-shrunk/lib' is not in the Nix store
Error: Process completed with exit code 1.
```

### Additional context

## Proposed Fix (Patch)
I have prepared a patch that checks for the existence of `modules.builtin.modinfo` and copies it if present, ensuring `depmod` succeeds.

```diff
diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 1234567..89abcdef 100755
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -107,6 +107,9 @@ fi
 # copy module ordering hints for depmod
 cp $kernel/lib/modules/"$version"/modules.order $out/lib/modules/"$version"/.
 cp $kernel/lib/modules/"$version"/modules.builtin $out/lib/modules/"$version"/.
+if [ -f $kernel/lib/modules/"$version"/modules.builtin.modinfo ]; then
+    cp $kernel/lib/modules/"$version"/modules.builtin.modinfo $out/lib/modules/"$version"/.
+fi
 
 depmod -b $out -a $version
 
@@ -114,3 +117,4 @@ depmod -b $out -a $version
 # remove original hints from final derivation
 rm $out/lib/modules/"$version"/modules.order
 rm $out/lib/modules/"$version"/modules.builtin
+rm -f $out/lib/modules/"$version"/modules.builtin.modinfo
```

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.65-linuxkit`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484105
