From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex: install complete package layout
Date: Sat, 26 Sep 2026 09:09:16 +0000
Message-ID: <567108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567108
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some discussion in the [upstream issue](https://github.com/openai/codex/issues/48050) if managing this check is the responsibility of packagers or if an upstream fix is needed.

AI generated summary
Codex 0.157.0 requires its canonical package layout when installing the managed app-server daemon. The nixpkgs output only contained the binaries in `bin/`, so explicit daemon startup failed with “this CLI has no complete local package.” The existing `makeBinaryWrapper` wrapper would also fail Codex's check that the running executable matches the packaged `bin/codex`.

The complete-package check was introduced by [openai/codex#45558](https://github.com/openai/codex/pull/45558) in [commit `653e5fbb9d64`](https://github.com/openai/codex/commit/653e5fbb9d64). It first appears in prerelease `0.155.0-alpha.6`; the first stable release containing it is `0.156.0`.

This change:

- installs `codex-package.json` with the native Rust target;
- copies `rg` to `codex-path/rg` and, on Linux, `bwrap` to `codex-resources/bwrap`;
- removes the executable wrapper, relying on Codex's package-aware lookup for both tools;
- retains nixpkgs' existing patch that disables automatic daemon startup.

### Testing

- `nixfmt pkgs/by-name/co/codex/package.nix`
- `nix build -L --no-link .#codex`
- started and stopped `codex app-server daemon` with an isolated `CODEX_HOME`
- verified the daemon selected version 0.157.0 and copied the complete package layout
- `nixpkgs-review rev HEAD --branch master --remote /home/bart/src/nixpkgs --package codex --tests --no-shell --print-result`: passed for commit `ecb93b61d0e442530070bb2bbd9e53ede4be5c32` against base `a61d303b15cd`; one package built on x86_64-linux, with no additional `passthru.tests`
- exercised `codex-code-mode-host` through its framed stdio protocol: handshake, session creation, JavaScript execution (`text(6 * 7)` returned `42`), and session shutdown
- verified the bundled `rg` searches files and `bwrap` successfully runs a command in a user namespace
- `nixfmt --check pkgs/by-name/co/codex/package.nix` and `git diff HEAD^ HEAD --check`: passed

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

Codex assisted with the implementation, investigation, validation commands, commit message, and this description. The commit includes an `Assisted-by:` trailer. Validation used Nix, nixpkgs-review, nixfmt, Git, and a generated Python client exercising the host's framed stdio protocol. The contribution-guideline and AI-policy checkboxes are left for the contributor's review.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567108
base-commit: 6a4bd006a5fe21510d2ae7b97801e5e984a82962
