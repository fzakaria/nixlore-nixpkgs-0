From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] {nixos/,xf86-input-}cmt: drop
Date: Sat, 09 May 2026 16:30:39 +0000
Message-ID: <518434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518434
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xf86-input-cmt has been broken since December 2024 ([1](https://hydra.nixos.org/job/nixpkgs/unstable/xf86-input-cmt.x86_64-linux/all), [2](https://hydra.nixos.org/job/nixpkgs/unstable/xf86_input_cmt.x86_64-linux/all)) and has seen [no upstream changes](https://github.com/hugegreenbug/xf86-input-cmt) since December 2015. This PR drops both `xf86-input-cmt` and the associated NixOS module.

- The dependency libgestures was also dropped as it's also [broken](https://hydra.nixos.org/build/327026929) and [unmaintained upstream](https://github.com/hugegreenbug/libgestures)
- I'm pretty sure chromium-xorg-conf could also be dropped as it was only useful in the context of xf86-input-cmt, but it still builds on Hydra, so dropping it would be a breaking change (and breaking changes are currently restricted)

ZHF: https://github.com/NixOS/nixpkgs/issues/516381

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518434
base-commit: 4551fc4fb8d0a90a5996da3bfde6d0bd397f9dcf
