From: "fabiancholewinski1234" <fabiancholewinski1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow customizing the label of a boot entry
Date: Sat, 22 Aug 2026 17:57:32 +0000
Message-ID: <555461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555461
X-GitHub-Login: fabiancholewinski1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### **The problem**

I'd like to customize the label of a boot entry. I thought that the option `system.nixos.label`would allow me that. However, the customization is essentially only changing the version string in
```
Generation 1234 NixOS Yarara VERSIONSTRRING (Linux 28.12.69), built on 2026-08-22
```
whereas I want the label to look like:
```
Gen 1234 (2026-08-22): NixOS Yarara 26.05 (d6b4307b)
```
Please note the space between the release number `26.05` and the git hash.  This is currently forbidden in `system.nixos.label`, which has type `lib.types.strMatching "[a-zA-Z0-9:_\\.-]*"`.


### **What I've found so far**

This seems currently not possible, the `Generation 1234` seems to be hardcoded in

https://github.com/NixOS/nixpkgs/blob/5880666fd9eb563038431edb35c2d0aa595884e6/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L89

The `{description}` part seems to be hardcoded in

https://github.com/NixOS/nixpkgs/blob/5880666fd9eb563038431edb35c2d0aa595884e6/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L221

The `bootspec.label` appears to be read from a `boot.json` file which is hardcoded to contain

https://github.com/NixOS/nixpkgs/blob/5880666fd9eb563038431edb35c2d0aa595884e6/nixos/modules/system/activation/bootspec.nix#L29

GRUB seems similarly hardcoded here:

https://github.com/NixOS/nixpkgs/blob/5880666fd9eb563038431edb35c2d0aa595884e6/nixos/modules/system/boot/loader/grub/install-grub.pl#L550-L556

### **What needs to change?**

Change `system.nixos.label` (or introduce a new option, e.g. `system.nixos.boot-label`) which allows to customize the full label, no hardcoded elements.
Since some values, e.g. build date and generation, might not be accessible by a Nix expression, it should support some fixed placeholders, e.g. `{generation}` and `{build_date}`.

For example:
```nix
{
  system.nixos.label = "Gen {generation} ({build_date}): ${config.system.nixos.release}  ${config.system.nixos.codeName} (${config.system.configurationRevision})"
}
```
Its default would be something like this:
```
"Generation {generation} ${config.system.nixos.distroName} ${config.system.nixos.codeName} ${config.system.nixos.label} (Linux ${config.boot.kernelPackages.kernel.modDirVersion}), built on {build_date}"
```
which is the format of the current label.

### **Maintaner CC**

- @grahamc @cole-h @RaitoBezarius  (`nixos/modules/system/activation/bootspec.nix`; according to `ci/OWNERS`)
- @JulienMalka (`nixos/modules/system/boot/loader/systemd-boot/system-boot.nix`)
- *no maintainer info found* (`nixos/modules/misc/label.nix`)
- *no maintainer info found* (`nixos/modules/system/boot/loader/grub/grub.nix`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555461
