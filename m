From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] convco: use sys libgit2 with ExperimentalSha256 enabled
Date: Mon, 09 Nov 2026 08:22:34 +0000
Message-ID: <585314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585314
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 NOTE:  The default `git2` feature enables git2/unstable-sha256 https://github.com/convco/convco/commit/e8c6d92eb613dcf082dd3bf9e83962866ef17ae1, which makes
libgit2-sys look for the ABI-incompatible `libgit2-experimental`.
     we could Use the upstream-supported pure-Rust `gix` backend instead.
 ```nix
 buildNoDefaultFeatures = true;
 buildFeatures = [ "gix" ];

```
or
```nix
    (libgit2.override { withExperimentalSha256 = true; })
```
i'm not really sure which way we should choose and their build command is

> Building with cargo depends on git2 and cmake due to linking with zlib-ng. You can disable the default backend features for a source build:
>
> ```bash
> cargo build --no-default-features
> ```
https://github.com/convco/convco#building-from-source

EDITED: follows https://github.com/NixOS/nixpkgs/pull/531689/changes
choose
```nix
 (libgit2.override { withExperimentalSha256 = true; })
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585314
base-commit: e9ba0b542dcd47e3a5f1266e5cc1db414e4358d0
