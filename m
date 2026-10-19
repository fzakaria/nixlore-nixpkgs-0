From: "hoseok-lee" <hoseok-lee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.{cooler,hicmatrix}: init
Date: Mon, 19 Oct 2026 20:24:51 +0000
Message-ID: <576108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576108
X-GitHub-Login: hoseok-lee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two Python packages for Hi-C data, plus myself as a maintainer:

- `python3Packages.cooler` 0.10.4 — [cooler](https://github.com/open2c/cooler), a sparse binary format and library for genomic interaction matrices (`.cool`/`.mcool`). Includes the `cooler` CLI.
- `python3Packages.hicmatrix` 17.2 — [HiCMatrix](https://github.com/deeptools/HiCMatrix), the matrix class shared by HiCExplorer, pyGenomeTracks and scHiCExplorer. Depends on cooler.

Both run their upstream test suites. Disabled in cooler: `test_roundtrip` (downloads chromosome sizes from UCSC) and `test_print_trees` (needs `ipytree`, which is not packaged).

### AI disclosure

These package expressions and this description were written with an LLM-based coding assistant (Claude Code, model claude-opus-5-5), driven and reviewed by me. All commits carry `Assisted-by:` trailers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `18a0f08074a0d2db7ea05031a60c418c65b650ff`

---
### `aarch64-darwin`

  ✅ 4 packages built:

- python313Packages.cooler
- python314Packages.cooler
- python313Packages.hicmatrix
- python314Packages.hicmatrix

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576108
base-commit: 6865cc4cc3b6fc8b79b4e68ea41fcf027263db12
