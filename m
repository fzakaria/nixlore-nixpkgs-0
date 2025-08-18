From: "jamerrq" <jamerrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.stockfish: init at 5.2.0
Date: Mon, 18 Aug 2025 03:22:04 +0000
Message-ID: <434628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434628
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python wrapper for the Stockfish chess engine: https://github.com/py-stockfish/stockfish

The engine binary is not a dependency of this package. `Stockfish()` defaults to looking up `stockfish` on `PATH`, so users install the engine separately.

The test suite is only published in the GitHub repository and not in the PyPI sdist, so `src` uses `fetchFromGitHub` in order to run it. 157 tests pass against stockfish 18. The two `remaining_time` tests are disabled because they search with a wall-clock time budget, so the move the engine settles on depends on how fast the builder is — this reproduces in the build sandbox but not in a shell, and is the substance of py-stockfish/stockfish#17.

Force pushes are a rebase onto current master, squashing the review fixes into the single init commit.

## Things done

- Built on platform:
  - [x] x86_64-linux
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

The upstream test suite runs in `checkPhase` via `pytestCheckHook`, so there is no `passthru.tests`. This package installs a library and no binaries, so there is nothing in `./result/bin/`.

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

AI disclosure (per [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)):

Claude Code (Anthropic, model Claude Opus 4.5) was used to help draft parts of this patch (`pkgs/development/python-modules/stockfish/default.nix`). I reviewed and understood the generated output, tested the build locally (`nix-build -A python3Packages.stockfish`) and ran the package's test suite before submitting, and I take responsibility for the correctness and licensing of the contribution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/434628
base-commit: 810b03381966a2bc679f84ae6c3a1a5f8e8dcf79
