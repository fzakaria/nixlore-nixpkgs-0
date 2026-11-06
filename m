From: "georgelubaretsi" <georgelubaretsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/azure-image: copy the channel only when nix.channel.enable
Date: Fri, 06 Nov 2026 09:38:25 +0000
Message-ID: <583947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583947
X-GitHub-Login: georgelubaretsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make-disk-image.nix` copies the Nixpkgs channel into an image unless `copyChannel = false`. The Azure image module calls it without setting `copyChannel`, so every Azure image carries a channel, also on machines that set `nix.channel.enable = false` and never use one. For those machines the image is larger than it needs to be, and every evaluation of the image copies the whole Nixpkgs source into the store (with flakes this shows as `copying '«github:NixOS/nixpkgs/…»/' to the store`).

This passes `copyChannel = config.nix.channel.enable`. The default stays `true`, so existing images are unchanged; machines that disable channels get an image without one. Nearby modules make the same choice in their own way: `incus-virtual-machine.nix` ties `copyChannel` to `system.installer.channel.enable`, and `qemu-vm.nix` sets it to `false`.

Measured by evaluating `system.build.azureImage.drvPath` for a minimal `x86_64-linux` configuration that imports `azure-image.nix` (on aarch64-darwin, evaluation only):

| `nix.channel.enable` | Copies of the Nixpkgs tree during evaluation | Time |
|---|---|---|
| `true` (default) | 2 | ~33 s |
| `false` | 1 (the remaining one comes from `documentation`) | ~5 s |

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583947
base-commit: c505e2970f85aedc2994cc62546defdd340f6696
