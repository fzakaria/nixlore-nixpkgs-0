From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mediaharbor: set meta.platforms
Date: Mon, 07 Sep 2026 16:55:46 +0000
Message-ID: <560951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560951
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installPhase uses `x86_64-unknown-linux-gnu`, so this package cannot build on other platforms.
```console
> hydra-check mediaharbor --arch aarch64-linux
Build Status for nixpkgs.mediaharbor.aarch64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.mediaharbor.aarch64-linux
✖ (Failed)  mediaharbor-2.1.0  2026-09-07  https://hydra.nixos.org/build/344947415
✖ (Failed)  mediaharbor-2.1.0  2026-08-31  https://hydra.nixos.org/build/344106269
```
https://github.com/NixOS/nixpkgs/blob/ab2c1b9ed105fea891a6b914c445071fd9df822d/pkgs/by-name/me/mediaharbor/package.nix#L94-L98
```
Running phase: installPhase
install: cannot stat 'target/x86_64-unknown-linux-gnu/release/mediaharbor': No such file or directory
```
The package description says this project is ideally cross-platform.
If so, using `meta.broken` might be better for this case.
@idkdontaskm3 What do you think about this?

I just want to reduce nixpkgs-review failures from `typescript` package rebuilds.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560951
base-commit: ab2c1b9ed105fea891a6b914c445071fd9df822d
