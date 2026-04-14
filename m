From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkosi: Format=disk builds fail because patch 0001 chroot PATH omits dosfstools, zstd, parted, sbsign, etc.
Date: Tue, 14 Apr 2026 19:44:18 +0000
Message-ID: <510071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510071
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

## Prior work

Yes, I have searched the existing issues — no match specific to mkosi.  Adjacent PATH-narrowness patterns for other packages: [#168843](https://github.com/NixOS/nixpkgs/issues/168843) (xfsprogs), [#41180](https://github.com/NixOS/nixpkgs/issues/41180) (systemd-makefs).

## Description

`pkgs.mkosi-full`'s nixpkgs patch `0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch` hardcodes the chroot PATH used when mkosi executes bundled tools to:
```
bash, btrfs-progs, coreutils, cpio, gnutar, kmod, systemdForMkosi, util-linux
```
That set is insufficient for any realistic `Format=disk` + `Bootable=yes` image.  The first failure surface depends on which tool the build reaches first; commonly:

- `mkfs binary for vfat is not available` — `systemd-repart` formatting the ESP, needs `dosfstools`.
- `zstd not found` — UKI compression.
- `binary for <tool> is not available` — generic lookup failure.

Tools the build demonstrably needs but the patched PATH omits: `dosfstools`, `mtools`, `e2fsprogs`, `xfsprogs`, `squashfsTools`, `erofs-utils`, `parted`, `cryptsetup`, `openssl`, `sbsigntool`, `zstd`, `xz`, `gzip`, `bzip2`, `pigz`, `lz4`, `gawk`, `gnused`, `curl`, `dnf5`, `rpm`, `createrepo_c`, `pacman`, `apt`, `debootstrap`, `virtiofsd`, `swtpm`, `OVMF`.

### Steps to reproduce

Reproducer at `docs/upstream-reports/reproducers/N2-narrow-chroot-path.sh` in the reporter's tree; minimal inline form:
```bash
tmp=$(mktemp -d) && cd "$tmp"
cat > mkosi.conf <<'EOF'
[Distribution]
Distribution=fedora
Release=40
RepositoryKeyFetch=yes

[Output]
Format=disk

[Content]
Bootable=yes
Bootloader=uki
Packages=systemd bash coreutils util-linux dosfstools kernel systemd-boot-unsigned
EOF

nix-shell -p mkosi-full --run 'mkosi -f build'
# => ‣ "systemd-repart ... makecache" returned non-zero exit code 1.
# => Preparing to populate vfat filesystem.
# => mkfs binary for vfat is not available.
```
### Expected behaviour

`mkosi -f build` against a plausible disk-image configuration succeeds.  `pkgs.mkosi-full` as installed already implies the user wants `Format=disk` + `Bootable=yes` to work (that's what the `-full` variant exists for), so the requisite tooling should be in the chroot PATH by default.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Three viable fixes, in increasing order of change footprint:

1. **Document `extraDeps`.**  `pkgs.mkosi`'s `package.nix` already exposes `extraDeps ? [ ]` (a noted "Workaround for supporting providing additional package manager dependencies").  Its existence is not documented in the derivation's `meta.description`; adding a one-line note ("for `Format=disk` or `Bootable=yes` builds, pass `extraDeps = [ pkgs.dosfstools ... ]`") would let users discover the escape hatch without reading the patch.

2. **Broaden the default `deps` in `package.nix`.**  Add the tooling above unconditionally.  Increases the closure, but `mkosi-full` is explicitly the "batteries-included" variant — users selecting `pkgs.mkosi-full` have already opted into a larger closure.

3. **Split the variants.**  Keep `pkgs.mkosi` minimal (current `deps`).  Make `pkgs.mkosi-full` equal to `mkosi.override { extraDeps = <full list>; withQemu = true; }` so it genuinely covers the full Fedora/Ubuntu/Debian/Arch `Format=disk` path out of the box.  This is the user-facing cleanest fix — the `-full` name is load-bearing.

Verified fix in reporter's downstream flake (option 2/3 applied as `mkosi-full.override { extraDeps = [...]; }`): image builds complete successfully on NixOS 25.11 for Fedora 40 with kernel + UKI.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05pre969196.46db2e09e1d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"agenix, home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/ha66nqxl4sx8smvp63hrq6gwjiwvlzwl-nixos/nixos`

### Notify maintainers

@malt3 @msanft

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510071
