From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd bootloop bug which could brick some devices
Date: Mon, 27 Oct 2025 21:20:33 +0000
Message-ID: <455398.c3453382953@nixpkgs.nixlore.dev>
In-Reply-To: <455398@nixpkgs.nixlore.dev>
References: <455398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455398#issuecomment-3453382953
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be!  The version of SystemD that does boot for me is;
```bash
systemctl --version 
#> systemd 257 (257.9)
#> +PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN -IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE
```
---

Was able to fix the swap related errors;
```
Oct 24 09:58:12 nixos systemd[1]: Dependency failed for /dev/disk/by-uuid/<UUID>.
Oct 24 09:58:12 nixos systemd[1]: Dependency failed for Swaps.
Oct 24 09:58:12 nixos systemd[1]: swap.target: Job swap.target/start failed with result 'dependency'.
```
... Turns out the NixOS installation Calamares didn't define `boot.initrd.luks.devices."luks-<UUID-of-encrypted-partition>".device` :-\

Obtaining the encrypted partition UUID via;
```bash
sudo blkid /dev/sda3 --output json | jq -r .uuid
```
...  and adding to my configs something like the following resulted in swap errors going away, plus boot times are about 2 minutes faster;
```diff
+  boot.initrd.luks.devices."luks-<UUID-of-encrypted-partition>".device =
+    "/dev/disk/by-uuid/<UUID-of-encrypted-partition>";
   swapDevices = [
     { device = "/dev/disk/by-uuid/<UUID-of-dev-mapper>"; }
   ];
```
---

So far unable to fix f-keys being ignored before bootloader is executed.  There are **no** options to set a timeout from any of the BIOS/EFI menus via;
```bash
sudo systemctl restart --firmware-setup 
```
...  so for now there is **no** way to recover from bad bootloader boot-looping unless one is willing to disassemble device, or was lucky enough to have previously defined a USB boot option as a higher priority.

I have found `efibootmgr` and `efibooteditor` which _should_ allow for printing, and maybe modifying, boot manager settings though!  Here's what's been found to not resolve things;

- Print time-out
   ```bash
   nix-shell -p efibootmgr --command 'sudo efibootmgr | grep -i timeout'
   #> Timeout: 0 seconds
   ```
- Dump all known boot manager settings
   ```bash
   _log_path="/tmp/efibooteditor_$(date +%F_%H%M)";
   nix-shell -p efibooteditor jq --command "efibooteditor -d ${_log_path}; jq .Timeout ${_log_path};";
   #> {
   #>   "efi_attributes": 7,
   #>   "raw_data": "AAA="
   #> }
   ```
- Modify timeout via GUI (lower left text input)
   ```bash
   nix-shell -p efibooteditor --command 'sudo efibooteditor';
   ```
- Engage pucker
   ```bash
   sudo reboot
   ```
- Mashing f2, f10, etc. during boot didn't pop boot manager...  but system did still boot into Linux
- Check settings really were modified
   ```bash
   _log_path="/tmp/efibooteditor_$(date +%F_%H%M)";
   nix-shell -p efibooteditor jq --command "efibooteditor -d ${_log_path}; jq .Timeout ${_log_path};";
   #> {
   #>   "efi_attributes": 7,
   #>   "raw_data": "AgA="
   #> }
   nix-shell -p efibootmgr --command 'sudo efibootmgr | grep -i timeout'
   #> Timeout: 2 seconds
   ```
---

Boot manager info transcribed from pictures
Heading: Dell Inc.  --  Aptio Setup Utility - American Magatrends, Inc.

### Main

- BIOS Version: 1.2.8
- Product Name: Inspiron 7559
- CPU Type: Intel(R) Core(TM) i7-6700HQ CPU @ 2.60GHz
- First HDD: TOSHIBA MQ02AB-(SO) 1000GB
- System memory: 32768 MB (DDR3L)
- Memory speed: 1600 Mhz

### Advanced

- Intel(R)SpeedStep(TM): Enabled
- Virtualization: Enabled
- VT for Direct I/O: Enabled
- Integrated NIC: Enabled
- USB Emulation: Enabled
- USB Powershare: Enabled
- USB Wake Support: Disabled
- SATA Operation: AHCI
- Adapter Warnings: Enabled
- Function Key Behavior: Function Key
- Battery Health: This battery is preforming normally
- Intel(R) Software Guard Extensions: Disabled
- BIOS Recovery from Hard Drive: Enabled
- Miscellaneous Devices
  - USB debug: Disabled
- SupportAssist System Resolution
  - Auto OS Recovery Threshold: 2
- Battery Charge Configuration: Adaptive
- Advanced Battery Charge Mode: Disabled

### Security

- Unlock Setup Status: Unlocked
- Admin Password Status: Not Set
- System Password Status: Not Set
- HDD Password Status: Not Set
- Password Change: Permitted
- Computrace: Deactivate
- Firmware TPM: Enabled

### Boot

- Boot List Option: UEFI
- Secure Boot: Disabled
- Load Legacy Option Rom: Enabled
- Boot Option Priorities
  1. ARCH-BTW
  2. Linux Boot manager
  3. NIX-BOOT-SATA
  4. Onboard NIC (IPV4)
  4. Onboard NIC (IPV6)

> Notes;
>
> - `ARCH-BTW` is my USB drive
> - `Linux Boot manager` is what NixOS injects if not already defined when rebuilding boot, and part of this process also seems to make it the highest priority :-\
> - `NIX-BOOT-SATA` is what I manually defined, and is probably wrong

---

Not sure if swap UUID stuff is at all relevant to this bug, but as it's in the `boot.initd` name-space I figured it could be :shrug:

Vendors not providing a way to get into boot manager is bad, but is not really a NixOS problem until NixOS doesn't boot
