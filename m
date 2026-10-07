From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] conky: 1.22.3 -> 1.25.3, use Lua 5.5
Date: Wed, 07 Oct 2026 15:17:51 +0000
Message-ID: <571361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571361
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update conky and move it from Lua 5.4 to 5.5. Lua 5.5 support landed in 1.23.0 ([0059bbc](https://github.com/brndnmtthws/conky/commit/0059bbc3e8dc27b62a627d2b20829140aa705cbd)). 1.25 always links XInput2 with X11, so `libxi` is added.

The Lua commit drops the assertion pinning the Cairo/Imlib2 bindings to one Lua version. It dates from 2015, when the bindings used the system tolua++ (Lua 5.1 only); conky now builds its vendored tolua++ against the selected Lua. The `lua` override argument is unchanged.

Changelogs: [1.23.0](https://github.com/brndnmtthws/conky/releases/tag/v1.23.0), [1.24.0](https://github.com/brndnmtthws/conky/releases/tag/v1.24.0), [1.25.3](https://github.com/brndnmtthws/conky/releases/tag/v1.25.3).

Related to #570322.

Built on x86_64-linux at both commits; upstream CTest passed (46 passed, 3 X11-only skipped). A headless console config loaded the cairo, imlib2, cairo_xlib and cairo_imlib2_helper bindings and returned `Lua 5.5` through `${lua ...}`. Graphical rendering was not tested.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

PR description assisted by Claude Code (Claude Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571361
base-commit: f10ad94e40504405022414131517c61a0f30d079
