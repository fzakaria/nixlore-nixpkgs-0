From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixosTests: fix aarch64 tests by using virtio-gpu-pci
Date: Sat, 07 Mar 2026 16:29:33 +0000
Message-ID: <497616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497616
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-vga virtio` doesn't work with aarch64 guests in QEMU while `-device virtio-gpu-pci` does. Some tests (e.g., sway), were already using `virtio-gpu-pci` but others (e.g., wayland-cage-based tests) were not.

This PR changes `./common/wayland-cage.nix` to use `-device virtio-gpu-pci` instead of `-vga virtio`. This fixes `nixosTests.systemd-lock-handler`, `nixosTests.pulseaudio.*`, `nixosTests.drawterm.wayland`, and `nixosTests.dwl` on aarch64. Consequently, I've enabled and/or unmarked as broken `nixosTests.drawterm.wayland`.  The other fixed tests were already enabled but failing on hydra.

This PR disables `nixosTests.freetube.wayland` on both x86 and aarch64 as it stalls in both cases. However, it /enables/ `nixosTests.freetube.xorg` on aarch64-linux.

This PR also fixes `nixosTests.systemd-initrd.luks.unl0kr` on aarch64-linux, which has been [broken](https://hydra.nixos.org/job/nixos/unstable/nixos.tests.systemd-initrd-luks-unl0kr.aarch64-linux) for quite a while.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497616
base-commit: aadc6b9b74a783648ced164ef69b195a21a2817e
