From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fishnet: use system zstd to fix build
Date: Mon, 09 Nov 2026 03:20:46 +0000
Message-ID: <585246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585246
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed in Hydra: https://hydra.nixos.org/build/352580952, https://hydra.nixos.org/build/352580953
```console
> hydra-check fishnet --arch x86_64-linux
Build Status for nixpkgs.fishnet.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.fishnet.x86_64-linux
✖ (Failed)  fishnet-2.14.0  2026-11-07  https://hydra.nixos.org/build/352580952
✔           fishnet-2.14.0  2026-10-22  https://hydra.nixos.org/build/350353209
✔           fishnet-2.14.0  2026-10-20  https://hydra.nixos.org/build/349648634

> hydra-check fishnet --arch aarch64-linux
Build Status for nixpkgs.fishnet.aarch64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.fishnet.aarch64-linux
✖ (Failed)  fishnet-2.14.0  2026-11-07  https://hydra.nixos.org/build/352580953
✔           fishnet-2.14.0  2026-10-23  https://hydra.nixos.org/build/350353207
✔           fishnet-2.14.0  2026-10-20  https://hydra.nixos.org/build/349648633
```
Upstream switched to a different zstd dependency, but it is not released yet: https://github.com/lichess-org/fishnet/commit/1c3a47c1a773d9098b597c0c70272660adcb28aa

Related to: https://github.com/NixOS/nixpkgs/pull/537108, https://github.com/NixOS/nixpkgs/issues/570944
ZHF: https://github.com/NixOS/nixpkgs/issues/584347

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585246
base-commit: 5f65e099e47d6806ec95e1ea269277ce4a4b9da4
