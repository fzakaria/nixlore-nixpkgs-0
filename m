From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] atuin: fix e2e tests in unsandboxed darwin builds
Date: Thu, 15 Oct 2026 15:40:00 +0000
Message-ID: <574509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574509
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The atuin e2e tests start an interactive bash, which reads the host's `/etc/bashrc` when the build is not sandboxed (the default on darwin, Hydra included). nix-darwin's `/etc/bashrc` sources `set-environment`, which does `export PATH=$HOME/.nix-profile/bin:/run/current-system/sw/bin:...`. That drops the test home's `bin` directory, which the test harness (`crates/atuin/tests/common/mod.rs`, `FreshEnv`) prepends to `PATH` and which holds the atuin under test. The `eval "$(atuin init bash)"` in the test's `.bashrc` then runs whatever atuin the host has, or none, so `filtered_commands_leave_no_captured_output` waits for a capture that never arrives (`captured: []`).

The NixOS and nix-darwin `/etc/bashrc` both return early when `NOSYSBASHRC` is set, so this sets it in `preCheck` instead of skipping the test. This addresses the root-cause question raised in #574333, along the lines of @mulatta's `/etc/bashrc` finding there.

Resolves #573527

Verified on aarch64-darwin (nix-darwin, `sandbox = false`): `nix-build -A atuin` failed with the timeout before this change and passes after it, with `filtered_commands_leave_no_captured_output ... ok` in the log. It also builds on aarch64-linux (sandboxed, via a remote builder), with the same test passing.

This PR was prepared with an LLM coding agent (omp, Claude Opus 5.5), disclosed in the commit's `Assisted-by:` trailer. It stays a draft until I've reviewed it myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574509
base-commit: 7ae733852e8551bcf17cf1ad760ffe18df7a3be0
