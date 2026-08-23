From: "LingLambda" <LingLambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] resolute: init at 0.8.3
Date: Sun, 23 Aug 2026 14:04:57 +0000
Message-ID: <555753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555753
X-GitHub-Login: LingLambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Resolute 0.8.3, a graphical mod manager for Resonite.

Homepage: https://github.com/Gawdl3y/Resolute

The package uses `cargo-tauri.hook` with fixed-output Cargo and npm
dependencies. It also:

- removes the bundled self-updater because package upgrades are managed by Nix;
- adapts the upstream Tauri 2 beta configuration to the current
  `cargo-tauri` CLI in nixpkgs;
- replaces upstream's unsafe mutable static database builder with safe
  process-lifetime ownership using `LazyLock`;
- installs the executable and desktop integration on Linux;
- provides a command-line wrapper for the application bundle on Darwin.

The package was built and run on `x86_64-linux`. The runtime smoke test covered
database initialization, frontend mounting, manifest loading, and desktop entry
launching under native Wayland. The `aarch64-darwin` derivation was evaluated
successfully but was not built or run on Darwin.

Automation disclosure: I used Omp with `gpt-5.6-sol` to assist with the
package definition, compatibility patches, debugging, verification, and this
pull request description. Verification commands were selected and executed
through Codex, and I manually reviewed their outputs. I manually reviewed and
understood the resulting changes and accept responsibility for this
contribution.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555753
base-commit: cfcd1628672a7e89d65cd6bc9b33bd2bfc223981
