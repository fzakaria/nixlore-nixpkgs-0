From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] google-fonts: split into individual font packages
Date: Sat, 18 Apr 2026 10:27:18 +0000
Message-ID: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR proposes to split `google-fonts` into individual font packages `google-fonts.<font>`. This has several advantages:

- More accurate metadata
- Catches invalid font names at evaluation time. Currently, invalid font names are not even caught at build time.
- Autocomplete support in a few places
- Better visibility on https://search.nixos.org/

I've added `google-fonts-full` as a convenience package that provides all fonts in one package, similar to using `google-fonts` before the changes made in this PR and without overriding `fonts`.

This work is inspired by the current packaging of `nerd-fonts`, which underwent a similar split in https://github.com/NixOS/nixpkgs/pull/354543.

The update script can be tested as follows:
```shell
nix-shell maintainers/scripts/update.nix --argstr package google-fonts-full
nix-shell maintainers/scripts/update.nix --argstr package google-fonts-full --argstr commit true
```
## Things done

- Built on platform:
  - [x] x86_64-linux — `google-fonts{,-full}`, `bulwark`, `linkwarden`, `ricty`
  - [ ] aarch64-linux
  - [ ] ~~x86_64-darwin~~ unsupported
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. — `nixosTests.{bulwark,linkwarden}`
  - [x] [Package tests] at `passthru.tests`. — `{bulwark,linkwarden}.passthru.tests`
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/511127
base-commit: 9147a952257f6fa1254ac982cc841d461abf34b4
