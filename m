From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] frigate: 0.16.4 -> 0.17.0
Date: Thu, 26 Feb 2026 15:36:02 +0000
Message-ID: <494409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494409
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate/releases/tag/v0.17.0-rc3

#### Basics
- [x] Pruned & refreshed patches
- [x] Updated package and dependencies
- [x] Updated nginx configuration
- [x] Update to final release

#### New detector support
- [x] RK35xx NPU (via Mesa Teflon Delegate)
  - Patched libteflon `driverLink` path for RK35xx support
  - `libteflon.so` appears when `hardware.graphics` is enabled
- [ ] ~~DeGirum support~~
  - SDK only available as a binary wheel, I'm not interested maintaining that
- [ ] ~~Synaptics Astra models~~
  - 35 MB in size, too big to include by default
  - Users need to specify model path anyhow and can `fetchurl` https://github.com/synaptics-astra/synap-release/tree/v1.6.0/models/dolphin/object_detection/coco/model/mobilenet224_full80
- [ ] ~~MemryX support~~
  - Requires a [kernel driver](https://github.com/memryx/mx3_driver_pub), I'm not interested maintaining that.

#### Testing
- [x] NixOS integration test
- [ ] Test custom classification
  - Reintroduces `tensorflow`, which previously caused segfaults by introducing a non-system `protobuf` binary

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/494409
base-commit: 503c29e722151a1f5d9811cb1e56f6ac79870666
