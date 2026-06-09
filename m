From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Tue, 09 Jun 2026 16:49:36 +0000
Message-ID: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds debug reporting for NixOS facter-generated configuration.

It introduces an internal `hardware.facter.changes` option used by facter modules to record the values they contribute, and adds a new `hardware.facter.debug.changes` helper command to  inspect those contributions alongside the final retained NixOS values.

The reporting format is now consistent across facter modules: contributions are recorded under the target option path with a module-specific source key, which makes it easier to understand where a generated setting came from and to debug cases where the final merged configuration differs from the value suggested by facter.

This also refactors the facter `system` module to avoid the previous infinite recursion during evaluation when exposing facter-generated changes, and updates the facter module documentation with the annotation format and the new debug command usage.
 
Example output:

```nix
# facter disk = ["ahci","sd_mod","usb_storage"]
# facter keyboard = ["ehci_pci","xhci_pci"]
# facter virtualisation = []
boot.initrd.availableKernelModules = ["aes","af_alg","ahci","algif_skcipher","ata_piix","atkbd","autofs","blake2b-256","blowfish","cbc","crc32c","cryptd","dm_crypt","dm_mod","ecb","efivarfs","ehci_hcd","ehci_pci","hid_apple","hid_cherry","hid_corsair","hid_generic","hid_lenovo","hid_logitech_dj","hid_logitech_hidpp","hid_microsoft","hid_roccat","i8042","input_leds","lrw","mmc_block","nvme","ohci_hcd","ohci_pci","pata_marvell","pcips2","sata_nv","sata_sis","sata_uli","sata_via","sd_mod","serpent","sha1","sha256","sha512","sr_mod","tpm-crb","tpm-tis","twofish","uhci_hcd","usb_storage","usbhid","xhci_hcd","xhci_pci","xts","xxhash64"]

# facter virtualisation = []
boot.initrd.kernelModules = ["btrfs","dm_mod","i915"]

# facter virtualisation = ["kvm-intel"]
boot.kernelModules = ["atkbd","ctr","kvm-intel","loop"]

# facter bluetooth = true
hardware.bluetooth.enable = true

# facter firmware = true
hardware.cpu.intel.updateMicrocode = true

# facter firmware = true
hardware.enableRedistributableFirmware = true
```
  
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Tested manually on `x86_64-linux` with:
  - `nix eval .#nixosConfigurations.badxps.config.hardware.facter.changes`
  - `nix run .#nixosConfigurations.badxps.config.hardware.facter.debug.changes -- .#nixosConfigurations.badxps`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530006
base-commit: 8c9dfadc3b8e83b4ee5c0de7b3a29d793f74be3a
