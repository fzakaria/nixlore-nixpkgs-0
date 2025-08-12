From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] libtas: 1.4.5 -> 1.4.6 + several fixes
Date: Tue, 12 Aug 2025 15:36:38 +0000
Message-ID: <433123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433123
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes / Resolves #325049

Bumps libtas to [v1.4.6](<https://github.com/clementgallet/libTAS/releases/tag/v1.4.6>) ([changelog](<https://github.com/clementgallet/libTAS/blob/v1.4.6/CHANGELOG.md#146---2024-07-05>)) with fixes to issues I've encountered throughout upgrading this package & using the package for developing a TAS for Deltarune.

CC: @skyrina

## Things done

- 510a921fa4cad23baf4b8e6174ffaf3013e70806 Bump libTAS to 1.4.6
- 510a921fa4cad23baf4b8e6174ffaf3013e70806 Bump Lua dependency to 5.4 [as suggested here](<https://github.com/NixOS/nixpkgs/pull/325049#pullrequestreview-2161844705>) as well as in the [README](<https://github.com/clementgallet/libTAS/tree/v1.4.6?tab=readme-ov-file#install>) of libtas.
- f76a7e7ed5287b152e6ee77bc4ab020c7cbfb28d Fix `undefined symbol: SDL_Log` errors by applying the patch of [this upstream commit](<https://github.com/clementgallet/libTAS/commit/779ff0fb0f3accfc62949680d85ecf96b28d18ef>) which is not part of a stable release yet.
- 6664ef393b5b513d03a157179127df06784e4f2f Allows libTAS to run on X11 again (fixes `Could not import symbol XIGetSelectedEvents` errors)
- 4c90a4483206cc09d5ea11eb44448689e9c9ab0f Fixes audio capture when encoding movies. Previously, videos would be silent because libTAS could not find `libswresample4`.
- e300b37aecd531173307a09787c33f416142fd56 Add (enabled by default) override option to force libTAS to run in X11. libTAS fails to capture game inputs under Wayland & upstream states X11 is supported only.

If desired, some parts of the PR can be dropped or be split up into separate PRs.

## Checklist

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/433123
base-commit: 17f89d34001c91d37ad29950b1f55b90d950da73
