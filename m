From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Wed, 10 Jun 2026 10:12:36 +0000
Message-ID: <530006.rc3387377865@nixpkgs.nixlore.dev>
In-Reply-To: <530006.rc3386580356@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.rc3386580356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3387377865
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/fingerprint/default.nix b/nixos/modules/hardware/facter/fingerprint/default.nix
> @@ -31,7 +31,11 @@ in
> [...]
> -  config.services.fprintd.enable = lib.mkIf config.hardware.facter.detected.fingerprint.enable (
> -    lib.mkDefault true
> -  );
> +  config = lib.mkIf config.hardware.facter.detected.fingerprint.enable {
> +    services.fprintd.enable = lib.mkDefault true;
> +
> +    hardware.facter.changes = {
> +      "services.fprintd.enable".fingerprint = true;

I'm not sure I fully understand the question.

If there is drift between the annotations and the actual implementation, then the user would likely report a bug :)

As for the `lib.mkDefault true` case, the reporting shows both the value that was actually applied (which is not necessarily the one coming from Facter) and the value that Facter was expected to apply (see the sample report below).

```nix
# facter disk = ["ahci","sd_mod","usb_storage"]
# facter keyboard = ["ehci_pci","xhci_pci"]
# facter virtualisation = []
boot.initrd.availableKernelModules = ["aes","af_alg","ahci","algif_skcipher","ata_piix","atkbd","autofs","blake2b-256","blowfish","cbc","crc32c","cryptd","dm_crypt","dm_mod","ecb","efivarfs","ehci_hcd","ehci_pci","hid_apple","hid_cherry","hid_corsair","hid_generic","hid_lenovo","hid_logitech_dj","hid_logitech_hidpp","hid_microsoft","hid_roccat","i8042","input_leds","lrw","mmc_block","nvme","ohci_hcd","ohci_pci","pata_marvell","pcips2","sata_nv","sata_sis","sata_uli","sata_via","sd_mod","serpent","sha1","sha256","sha512","sr_mod","tpm-crb","tpm-tis","twofish","uhci_hcd","usb_storage","usbhid","xhci_hcd","xhci_pci","xts","xxhash64"]

# facter virtualisation = ["kvm-intel"]
boot.kernelModules = ["atkbd","ctr","kvm-intel","loop"]

# facter bluetooth = true
hardware.bluetooth.enable = true
```
