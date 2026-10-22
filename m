From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ggg: init at 0.16.1
Date: Thu, 22 Oct 2026 12:54:55 +0000
Message-ID: <577362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577362
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [GGG (Guile Glyph Generator)](https://codeberg.org/jjba23/ggg), an SVG
badge generator written in Guile Scheme, at 0.16.1. Badges are described in
ordinary Scheme files and rendered from S-expressions, so a badge is a value in
a build rather than a screenshot.

The derivation installs the launcher, the modules, their byte-compiled copies
and the bundled logo library in the layout `scripts/ggg` resolves from its own
prefix, and runs the upstream test suite (122 checks) in `checkPhase`. The
compiled modules are Guile bytecode, which is ELF-shaped without a dynamic
section, hence `dontPatchELF`/`dontStrip`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy] (disclosure below).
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

Checked locally with `nix-build -A ggg`: the build succeeds, `checkPhase` runs
the 122 upstream checks, `ggg --version` reports 0.16.1, `ggg --help` and
`ggg --list-logos` (285 logos) work through the wrapper, and rendering
`glyphs/showcase.scm` produces 177 badges in `./result`-installed form.

### Automation disclosure

The package expression was drafted with an AI coding assistant and then
reviewed, built and exercised by me before submission, as required by the
automation/AI policy. I am the upstream author and maintainer of GGG, and I can
answer for the packaging details.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577362
base-commit: e71c01254600b4e737cf862173dbfd4ffd3d9fc9
