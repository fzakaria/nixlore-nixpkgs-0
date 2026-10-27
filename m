From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tenstorrent: add hugepages and iommuPassthrough options
Date: Tue, 27 Oct 2026 21:58:31 +0000
Message-ID: <579811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579811
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #579727. Supersedes #579733, which GitHub closed after a bad force-push replaced its history.

`hardware.tenstorrent` loads `tt-kmd` and installs the tools, but leaves out the host memory setup that upstream's `tenstorrent-tools` Debian package does. With the IOMMU disabled or in passthrough mode, TT-UMD needs 1 GiB hugepages mounted at `/dev/hugepages-1G` ([tt-umd README](https://github.com/tenstorrent/tt-umd/blob/264abbb1920a087765760aa3485e2e7c416cd720/README.md?plain=1#L27-L44)).

- `tt-system-tools`: install upstream's [`hugepages-setup.sh`](https://github.com/tenstorrent/tt-system-tools/blob/v1.4.1/hugepages-setup/hugepages-setup.sh) as `libexec/tt-system-tools/hugepages-setup`, wrapped with `pciutils`, `gawk` and `coreutils`. Two small patches: the override file path can be set through `TT_HUGEPAGES_OVERRIDE_FILE` (upstream hardcodes `/opt/tenstorrent/bin/hugepages-override.txt`), and setting an override with no card present no longer divides by zero.
- `nixos/tenstorrent`:
  - `hugepages.enable` (default `true`): adds `tenstorrent-hugepages.service` and the `/dev/hugepages-1G` hugetlbfs mount, matching upstream's [units](https://github.com/tenstorrent/tt-system-tools/tree/v1.4.1/hugepages-setup). The script allocates 4 pages per Wormhole/Blackhole card and 1 per Grayskull on each card's NUMA node, and does nothing when no card is present.
  - `hugepages.count` (default `null`): sets upstream's override, a total split across the cards.
  - `iommuPassthrough` (default `false`): adds `iommu=pt`, which upstream's [postinst](https://github.com/tenstorrent/tt-system-tools/blob/v1.4.1/debian/tenstorrent-tools.postinst) adds to GRUB. Left off by default, since TT-UMD works without hugepages when the IOMMU is in translated mode and a module changing the kernel's IOMMU mode by default seems too opinionated. Happy to flip it if maintainers prefer matching upstream.
- `nixosTests.tenstorrent`: three VMs (defaults, `count` + `iommuPassthrough`, hugepages disabled) checking that the module boots, the setup service succeeds and is a no-op without a card, the mount exists with 1G pages, the override file and kernel parameter are set, and that disabling hugepages removes the units. Also wired up as `tt-system-tools.passthru.tests`.

Marked as draft: this has not been tested on a card yet. VM test only covers the no-card path.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test


---

Disclosure: this was drafted with Claude Code (Claude Sonnet 5), including the module options, the VM test and this description. I reviewed the changes, ran the VM test and `nixpkgs-review` locally, and can answer questions about them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579811
base-commit: 57e48cb31faae9dc4870c28d793556d8756c5b10
