From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wesnoth-devel: 1.19.28 -> 1.19.29, clean up dependencies & build translations
Date: Wed, 28 Oct 2026 13:57:25 +0000
Message-ID: <580067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580067
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/wesnoth/wesnoth/releases/tag/1.19.29
Diff: https://github.com/wesnoth/wesnoth/compare/1.19.28...1.19.29

- Fixes `packaging/org.wesnoth.Wesnoth.desktop` exec changes from https://github.com/wesnoth/wesnoth/pull/11589
- Drop the boost186 pin, upstream builds with the default boost
- Drop SDL2_net, SDL2_ttf, fribidi and libpng, which CMake never looks up
- Add readline so the Lua console command history is enabled
- CMake only builds the translations when both gettext and Python are found. Switching the game language had no effect, after this change any language can be choosen in the main menu

Tested build and gameplay on `x86_64-linux` and `aarch64-darwin` for `wesnoth` and `wesnoth-devel`, went through the first part of a campaign on both systems and both versions testing pt-BR and jp translations and other changes, works as expected.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580067
base-commit: d0e51ec93d06e66e991e7637bd919caabddf05f3
