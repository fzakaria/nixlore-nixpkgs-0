From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fifechan, python3Packages.fifengine, unknown-horizons: init
Date: Mon, 28 Sep 2026 12:54:54 +0000
Message-ID: <567865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567865
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the FIFE engine stack and the game that uses it.

[Unknown Horizons](https://unknown-horizons.org/) is a 2D realtime strategy simulation focused on economy and city building. It runs on [FIFE](https://www.fifengine.net/), an isometric engine consumed only through its Python bindings, so fifengine is packaged as a Python module like Debian's `python3-fife`. [fifechan](https://fifengine.github.io/fifechan/) is its GUI library.

Two version choices, both commented in-tree:

- `fifechan` is pinned to 0.1.5, because 0.2.0+ renamed core widget classes that fifengine 0.4.3 does not build against. `passthru.updateScript` keeps automation on the 0.1.x line.
- `unknown-horizons` is packaged from master: upstream has not tagged a release in seven years, and master already carries the Python 3 fixes.

fifengine carries six patches from Debian's `fife` package, since the 0.4.x line predates current Boost, SWIG and CMake. Upstream is actively refactoring towards 0.5.0 — SDL3, no Boost, modern CMake — where all six are already fixed. Once that is released, fifechan and fifengine bump together and the whole patch stack goes away.

Unknown Horizons carries one patch, for an upstream bug where the texture atlases are generated without waiting for the generator and then never installed. It is vendored rather than fetched because the pull request proposing it is still open, so the commit behind it may be rebased or garbage collected: https://github.com/unknown-horizons/unknown-horizons/pull/2980

All three build, and the game runs a full single-player session on a random map.

> Disclosure: this summary and the commits were written with Claude Code (Claude Opus 5) and reviewed by me before submission. The commits carry `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (emulated, inside Xvfb)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

## `nixpkgs-review` result

  `x86_64-linux` &mdash; 4 packages built
- fifechan
  - python313Packages.fifengine
  - python314Packages.fifengine
  - unknown-horizons

  `aarch64-linux` &mdash; 4 packages built
- fifechan
  - python313Packages.fifengine
  - python314Packages.fifengine
  - unknown-horizons

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567865
base-commit: 63eb9d82d12f59caa6080277feb484dc72c99c4e
