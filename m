From: "body20002" <body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tron-terminal: init at 0.4.4
Date: Thu, 08 Oct 2026 19:59:17 +0000
Message-ID: <571851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571851
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Tron](https://github.com/skyline69/tron-terminal), a GPU-accelerated terminal emulator written in Rust, at version 0.4.4.

- Builds from the tagged source with `rustPlatform.buildRustPackage`.
- Installs desktop integration and Bash, Fish, and Zsh completions.
- Wraps the executable with its runtime libraries and helper programs.
- Adds an update script and an install-time version check.
- Retains only shaders with an identified free license or permission grant. Upstream embeds every shader in `examples/shaders`; shaders with non-commercial licenses or no stated license are removed before compilation. See [upstream's licensing table](https://github.com/skyline69/tron-terminal/blob/v0.4.4/examples/shaders/README.md).

### Verification

- Sandboxed x86_64-linux build: `nix-build -A tron-terminal --no-out-link --option sandbox true --option substituters https://cache.nixos.org`.
- All 63 unit tests selected by `cargoTestFlags` passed (56 in `tron`, 7 in `tron-config`), along with the install-time version check.
- CLI smoke test: `nix shell --file . tron-terminal --command tron --help`.
- Repository formatting/lint checks: `nix-shell --run 'treefmt --fail-on-change pkgs/by-name/tr/tron-terminal/package.nix'`.
- `git diff --check` passed.

Graphical terminal functionality and other architectures have not been tested.

### Automation disclosure

OpenCode using OpenAI GPT-6.1-Sol (`openai/gpt-6.1-sol`) assisted with reviewing the package, running verification, preparing the commit message, and writing this PR description. The submitter reviewed the package and proposed PR summary before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571851
base-commit: ffe8ecc7b30c700256c0271523cf05a39835f8a4
