From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tenstorrent: no hugepage or IOMMU setup, unlike upstream tenstorrent-tools
Date: Tue, 27 Oct 2026 17:34:21 +0000
Message-ID: <579727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579727
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`hardware.tenstorrent.enable = true` installs `tt-kmd`, its udev rules, `tt-smi` and `tt-system-tools`, but it does not configure host memory the way upstream's packaging does, so a host with the module enabled is not set up for tt-metal / TT-UMD on Wormhole or Blackhole (e.g. a p150a).

Upstream offers two supported paths for host/device shared memory ([tt-umd README, "IOMMU and Hugepage requirements"](https://github.com/tenstorrent/tt-umd/blob/264abbb1920a087765760aa3485e2e7c416cd720/README.md?plain=1#L27-L44)):

1. IOMMU enabled: no hugepages needed. tt-metal's [INSTALLING.md](https://github.com/tenstorrent/tt-metal/blob/d297da8e031e680f4b919e0a04f55e226a3a1142/INSTALLING.md?plain=1#L264) states the software requires an IOMMU.
2. IOMMU in passthrough or disabled: 1 GiB hugepages allocated and hugetlbfs mounted at `/dev/hugepages-1G`.

Upstream's `tenstorrent-tools` Debian package sets up both:

- [`debian/tenstorrent-tools.install`](https://github.com/tenstorrent/tt-system-tools/blob/v1.4.1/debian/tenstorrent-tools.install) installs [`hugepages-setup/`](https://github.com/tenstorrent/tt-system-tools/tree/v1.4.1/hugepages-setup): `hugepages-setup.sh`, `tenstorrent-hugepages.service` and `dev-hugepages\x2d1G.mount`. The script finds Grayskull (`1e52:faca`), Wormhole (`1e52:401e`) and Blackhole (`1e52:b140`) cards via `lspci` and allocates 4 x 1G pages per Wormhole/Blackhole card (1 per Grayskull) on each card's NUMA node, with an optional override file.
- [`debian/tenstorrent-tools.postinst`](https://github.com/tenstorrent/tt-system-tools/blob/v1.4.1/debian/tenstorrent-tools.postinst) adds `iommu=pt` to the kernel command line.

In nixpkgs, the [`tt-system-tools` package](https://github.com/NixOS/nixpkgs/blob/c57a028c30068aa2a7e00fa87300804dab748ff5/pkgs/by-name/tt/tt-system-tools/package.nix#L27-L40) installs only `tt-oops`, and the [module](https://github.com/NixOS/nixpkgs/blob/c57a028c30068aa2a7e00fa87300804dab748ff5/nixos/modules/hardware/tenstorrent.nix) adds no kernel parameters, units or mounts. Users have to rediscover and hand-write this. The [NixOS wiki page](https://wiki.nixos.org/wiki/Tenstorrent) does not mention it either.

### Steps to reproduce

1. Evaluate a NixOS system on nixpkgs `c57a028c30068aa2a7e00fa87300804dab748ff5` with only `hardware.tenstorrent.enable = true;` (plus a dummy root filesystem and `boot.loader.grub.enable = false;`).
2. Inspect `config.boot.kernelParams`, `config.systemd.services`, `config.systemd.mounts` and `config.fileSystems`.
3. List `${pkgs.tt-system-tools}/bin`.

### Expected behaviour

Enabling the module yields a host configured like upstream's `tenstorrent-tools` package: the hugepage setup service and the `/dev/hugepages-1G` mount, and/or an IOMMU setting, ideally behind options. For example:

- `tt-system-tools`: also install `hugepages-setup.sh` (wrapped with `pciutils`, `gawk`, `coreutils`) and make the `/opt/tenstorrent/bin/hugepages-override.txt` path configurable.
- `hardware.tenstorrent.hugepages.enable`: add the oneshot service and the hugetlbfs mount at `/dev/hugepages-1G` (`pagesize=1G,mode=0777,nosuid,nodev`, as upstream).
- `hardware.tenstorrent.hugepages.count` (default `null` = upstream per-card default; an integer becomes the override). Reusing the script keeps upstream's per-NUMA-node placement, which a plain `hugepages=N` kernel parameter cannot do.
- `hardware.tenstorrent.iommu` (or documentation of it) for `iommu=pt`, matching the postinst. Whether that should be a default is a maintainer call.

### Relevant log output

```console
{"hugeMounts":[],"kernelParams":["root=fstab","loglevel=4","lsm=landlock,yama,bpf"],"ttServices":[],"ttSystemToolsBin":[".tt-oops-wrapped","tt-oops"]}
```

### Additional context

- Versions on that commit: `tt-kmd` 2.11.0, `tt-system-tools` 1.4.1. tt-metal's INSTALLING.md lists TT-KMD 2.8.0+ and firmware 19.8.1 for Blackhole.
- I could not find a public report of a Blackhole card (p100a/p150a/p150b) running on NixOS. I am planning to test a p150a and will report back here. Confirmation from anyone already running one would help.
- The module and package changes above can be checked without hardware (an eval check or a nixosTest that the units and mount exist, and that the script is a no-op when no card is present); only the end-to-end tt-metal run needs a card. I am happy to open a PR for this if the maintainers agree with the direction.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579727
