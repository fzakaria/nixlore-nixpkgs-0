From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: bootctl --root --install-source=image still dereferences NixOS /nix/store path inside foreign image roots
Date: Tue, 14 Apr 2026 19:50:35 +0000
Message-ID: <510074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510074
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

NixOS patches `pkgs.systemd`'s `bootctl` to reference the systemd-boot EFI payload at a hardcoded `/nix/store/<hash>-systemd-<version>/lib/systemd/boot/efi` path.  When `bootctl` is invoked with `--root=<path>` and `--install-source=image` — the combination mkosi uses to install systemd-boot into a foreign image root under construction — the patched binary still resolves the payload via the hardcoded `/nix/store` path inside the image root rather than the image's own `/usr/lib/systemd/boot/efi`.  The result:
```
Failed to open boot loader directory /buildroot/nix/store/7dx2j28…-systemd-259.3/lib/systemd/boot/efi: No such file or directory
```
`--install-source=image` is explicitly documented as "read the payload from the image itself", so this is a patching bug, not a systemd-upstream bug.  Verified by confirming the `/nix/store/<hash>/lib/systemd/boot/efi` does exist on the host (where the patch was applied) but does NOT exist inside the Fedora / Debian / Arch image root being built — the image has its own `/usr/lib/systemd/boot/efi` provided by the target's systemd-boot-unsigned / systemd-boot packages.

### Steps to reproduce

Reproducer at `docs/upstream-reports/reproducers/N4-bootctl-image-paths.sh` in the reporter's tree.  Minimal inline form (requires Nix + local workarounds for two independent nixpkgs-mkosi bugs — see the N1 and N2 companion reports — applied via a local overlay):
```bash
tmp=$(mktemp -d) && cd "$tmp"

# Overlay that applies the N-1 and N-2 workarounds so the build reaches
# the bootctl step; see the bundled N4-overlay.nix for the overlay body.
cp /path/to/docs/upstream-reports/reproducers/N4-overlay.nix overlay.nix

cat > mkosi.conf <<'EOF'
[Distribution]
Distribution=fedora
Release=40
RepositoryKeyFetch=yes

[Output]
Format=disk

[Content]
Bootable=yes
Bootloader=systemd-boot
Packages=systemd systemd-udev systemd-boot-unsigned kernel bash coreutils util-linux dosfstools
EOF

nix-shell -E '
  let pkgs = import <nixpkgs> { overlays = [ (import ./overlay.nix) ]; };
  in pkgs.mkShell { packages = [ pkgs.mkosi-full ]; }
' --run 'mkosi -f build'
# => Failed to open boot loader directory /buildroot/nix/store/…/lib/systemd/boot/efi
```
### Expected behaviour

With `--install-source=image`, `bootctl install` reads the systemd-boot payload from the image's own `/usr/lib/systemd/boot/efi` path (Fedora ships these via `systemd-boot-unsigned`; Debian via `systemd-boot-efi`; Arch via `systemd`).  The hardcoded `/nix/store/<hash>/lib/systemd/boot/efi` should be used as a fallback only when no `--root=`/`--install-source=image` is given (i.e. for local NixOS bootloader installation).

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Locate the NixOS-specific patch that hardcodes the `/nix/store/<hash>/lib/systemd/boot/efi` path in `pkgs.systemd`'s `bootctl` (search `nixpkgs` for `systemd-boot/boot/efi` string replacements in the systemd derivation's patches directory).  Guard the hardcoded path behind `!install_source_image` — use the image-relative path when `--install-source=image` is active.

Workaround used downstream (mkosi's `Bootloader=uki` avoids `bootctl install` entirely by building a Unified Kernel Image at `EFI/BOOT/BOOTX64.EFI`) is not a fix; users wanting a multi-kernel systemd-boot menu need `Bootloader=systemd-boot` to work.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05pre969196.46db2e09e1d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"agenix, home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/ha66nqxl4sx8smvp63hrq6gwjiwvlzwl-nixos/nixos`

### Notify maintainers

I tried looking in `https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/sy` and honestly, I'm not sure where to go from there.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510074
