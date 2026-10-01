From: "LambdaBytes" <LambdaBytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sping: init at 1.6.0
Date: Thu, 01 Oct 2026 23:03:39 +0000
Message-ID: <569222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569222
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds sping 1.6.0, a terminal-native real-time connectivity monitor with network context diagnostics.

Upstream: https://github.com/LambdaBytes/sping

The package builds from the upstream `v1.6.0` tag and installs the `sping` binary, its man page and Bash, Zsh and Fish completions. From 1.6.0 on, the crate's `build.rs` writes the man page and the completions to `$OUT_DIR/assets` unless `SPING_ASSETS_DIR` names an absolute directory, so the recipe sets it in `preBuild`. On Darwin the derivation sets `__darwinAllowLocalNetworking = true` (the tests connect to TCP listeners on 127.0.0.1) and, in `postPatch`, points the `/sbin/ifconfig` that sping runs to list the interfaces at the one from `darwin.network_cmds`: the Darwin sandbox does not let `/sbin/ifconfig` run, and one test lists the interfaces with it. I am the upstream author and add myself as maintainer (`LambdaBytes`) in a separate `maintainers: add LambdaBytes` commit.

Validation, on x86_64-linux with Nix 2.35.2 and the sandbox enabled, on the commits of this PR (base 0b5a4da9b):

- `nix-build . -A sping --option sandbox true --option sandbox-fallback false`, built from scratch: the check phase ran the crate's tests, 177 unit tests and 30 integration tests, all passed. The integration tests that send ICMP probes also accept a socket error as an outcome, so the build does not show that ICMP probing works; that was checked separately (below).
- `nix-instantiate --eval --strict --json -A sping.meta.maintainers .` returns the new entry; `nix-build lib/tests/maintainers.nix` succeeds.
- The output holds `bin/sping`, `share/man/man1/sping.1.gz`, `share/bash-completion/completions/sping.bash`, `share/zsh/site-functions/_sping` and `share/fish/vendor_completions.d/sping.fish`.
- `./result/bin/sping --version` prints `sping 1.6.0`; `--help` works; run as root in the build container (not as an unprivileged user), `sping 127.0.0.1 -c 3 -i 200 -W 1 --view classic` got 3 replies out of 3, and `sping 127.0.0.1 --tcp 1 -c 1 -W 1 --view classic` reported the closed port as refused.
- `nixpkgs-review rev HEAD` against the base above, x86_64-linux, in a fresh store: 1 package built (`sping`), its tests included.
- The repository's treefmt (`ci/treefmt.nix`) leaves both changed files unchanged.

(aarch64-darwin: built from scratch on this head on an Apple silicon Mac, macOS 26.6.2 with Nix 2.35.3 and `sandbox = relaxed`: the check phase ran 175 unit tests and 28 integration tests, all passed. As a control, the same build without the `postPatch` fails `loopback_source_is_on_the_loopback_interface` with `no interface for 127.0.0.1`. sheeeng's nixpkgs-review (sandbox relaxed) built and tested the previous head, bb6ef3057, which skipped that test.)

Disclosure: the package expression was prepared with ChatGPT (GPT-5.6 Sol) and Claude Code (Claude Opus 5.5), as its commit's `Assisted-by:` trailers say; the maintainer entry, the changes of these updates and this description were drafted with Claude Code (Claude Opus 5.5), and the maintainer commit carries the same trailer. I reviewed all of it before submitting.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
  *previous head (bb6ef3057): https://github.com/NixOS/nixpkgs/pull/569222#issuecomment-6166935677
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569222
base-commit: 8393695827c0b383637bef558c1e7472700b747f
