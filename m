From: "lukaDen" <lukaDen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: loader update over Varlink writes EFI boot entries with partition 0 and a zero GUID (SYSTEMD_ESP_PATH, no espPath)
Date: Sun, 06 Dec 2026 12:17:01 +0000
Message-ID: <598294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598294
X-GitHub-Login: lukaDen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Hi guys! Im writting the first paragraph myself, and after i will give you a structured Claude reply. PLease understand its not that i want to go against rules but i wouldnt be doing this anyway as i am in no means a professional sysadmin and have no capacity to write the details in such a legible manner.. but i do run a small homelab On Nixos and Proxmox so Im sharing this in hopes it helps and will just add that i appreciate the project!

Disclosure, per the Automation/AI policy: the investigation and the write-up below were done with Claude (Claude Code). Everything was reproduced on a throwaway clone of the VM, changing one thing per boot, and the command outputs and byte values are copied from the machine, not written.

**Nixpkgs version:** Unstable (27.05)

### Describe the bug

Since #537350, `systemd-boot-builder.py` updates the loader through a Varlink call (`io.systemd.BootControl.Install` with `"operation": "update"`) to a `bootctl` it spawns with `SYSTEMD_ESP_PATH=/boot`. The call sends no `espPath`.

With that variable set, systemd does not look the partition up. `find_esp_and_warn_at_full()` returns partition 0, start 0, size 0 and a null GUID, and `bootctl` writes the boot entries from those values. On the first switch that changes the systemd-boot version (here 259.3 to 262.2), two new entries are created, both with `HD(0,GPT,00000000-0000-0000-0000-000000000000,0x0,0x0)`, and appended to `BootOrder`:
```
Not checking switch inhibitors (action = boot)
Copied ".../systemd-262.2/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied ".../systemd-262.2/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Created EFI boot entry "Linux Boot Manager".
Created EFI boot entry "Fallback Linux Boot Manager".
```
| | new `Boot0002` | new `Boot0004` | existing `Boot0005` |
|---|---|---|---|
| description | Linux Boot Manager | Fallback Linux Boot Manager | Linux Boot Manager |
| partition | **0** | **0** | 1 |
| start, size | **0, 0** | **0, 0** | 2048, 1048576 |
| GPT GUID | **all zero** | **all zero** | the ESP's real GUID |

`BootOrder` before: `0005,0003,0000,0001`. After: `0005,0003,0000,0001,0002,0004`.

Before #537350 the builder ran `bootctl --esp-path=/boot update`, which resolves the partition. A first install still uses that path.

On the same clone, switching back to the generation built from `4c1018d` (its installer uses `--esp-path`) wrote no boot entries at all.

### Consequence on our machine

A NixOS guest on Proxmox VE 9.1 (q35, OVMF from `pve-edk2-firmware-ovmf 4.2025.05-2`) with virtio-fs shares attached. After `nixos-rebuild boot` and a reboot, the firmware hung before the boot loader. We reproduced it on a clone with each start changing one thing:

| variable store | virtio-fs shares | result |
|---|---|---|
| good copy | attached | boots |
| with the two zero entries | attached | **hangs** |
| with the two zero entries | detached | boots, and the firmware deletes both entries itself |
| good copy plus only the two entries | attached | **hangs** |
| after `switch-to-configuration boot` of the new generation | attached | **hangs** |

The firmware hang is reported separately (link to follow). This issue is about the entries being written at all.

### Steps to reproduce

1. A UEFI VM with systemd-boot, `boot.loader.efi.canTouchEfiVariables = true`, installed from a nixpkgs revision with systemd older than 262 (ours: `4c1018d`, systemd 259.3).
2. Switch to a revision that contains #537350 and a newer systemd (ours: `78cc855`, systemd 262.2) with `nixos-rebuild boot`, so the loader version changes.
3. `efibootmgr -v`: two new entries with `HD(0,GPT,00000000-0000-0000-0000-000000000000,0x0,0x0)`.

We ran it as `<new generation>/bin/switch-to-configuration boot` on a clone of the affected VM; the "from scratch" form above follows from the same facts but we have not run it on a fresh install.

The partition is resolvable inside the VM; only the environment variable hides it (same machine, bootctl 262.2):
```
$ bootctl status | grep ESP:
ESP: /boot (/dev/disk/by-partuuid/f6a76707-eaa6-41a6-946b-ca4e71071d52)
$ bootctl --esp-path=/boot status | grep ESP:
ESP: /boot (/dev/disk/by-partuuid/f6a76707-eaa6-41a6-946b-ca4e71071d52)
$ SYSTEMD_ESP_PATH=/boot bootctl status | grep ESP:
ESP: /boot
```
### Expected behaviour

The entries point at the ESP's real partition, as with `bootctl --esp-path=/boot update`.

### Suggested fix

Send `espPath` (and `xbootldrPath` where set) in the Varlink call instead of `SYSTEMD_ESP_PATH`. systemd added that field in systemd/systemd#42838, and it goes through `verify_esp()`. Dropping the environment variables once that landed was already planned in the review of #537350.

Separately, `bootctl` could refuse to write an entry for partition 0 with a null GUID. I'll open that on the systemd side and link it here.

### Related

- systemd/systemd#41650 (since v261, `bootctl install` also registers "Fallback Linux Boot Manager", which is why there are two entries)
- #537350

### System metadata

- nixpkgs: `78cc855` (27.05.20261127), systemd 262.2; previous generation `4c1018d` (26.05.20260409), systemd 259.3
- Hypervisor: Proxmox VE 9.1 (`pve-qemu-kvm 10.1.2-7`, `pve-edk2-firmware-ovmf 4.2025.05-2`, `virtiofsd 1.13.2`), q35, 4M variable store

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598294
