From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/make-multi-disk-zfs-image: start udev before creating pools
Date: Wed, 11 Nov 2026 14:10:31 +0000
Message-ID: <586737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586737
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Start udev with the stock storage rule in the image-building VM before creating a whole-disk ZFS pool. Since #578121, libudev waits for the new partitions to be initialized. The VM did not run udev, so the Amazon ZFS image timed out with `failed to detect device partitions on '/dev/vdb1': 19`. This reproduces the regression reported in #578121.

Use the native READY handshake and refresh the boot partition after formatting, so mount sees its new filesystem metadata.

Validation: the exact failed Hydra derivation at `177d0540942f` reproduces the 30-second failure; the patched full x86_64 image build succeeds. A separate VM attached the resulting VHD read-only, imported the pool read-only, and verified `whole_disk=1`, `autoexpand=on`, the root dataset and a clean export. The standard kernel and ZFS packages are reused. Formatting passes.

The guest's udev logs warnings about optional pressure monitoring and fdstore without a system service manager. Storage processing, image creation and read-only artifact inspection succeed; these upstream warnings are retained in the validation logs.

Code, investigation and this summary were assisted by OpenAI Codex (GPT-6).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586737
base-commit: 9adf8c343f0b10f21b8f42bece6eb6ff7a80e58f
