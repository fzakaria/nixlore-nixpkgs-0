From: "tvi" <tvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] reth: 1.9.3 -> 2.11.0
Date: Tue, 17 Nov 2026 23:25:43 +0000
Message-ID: <589681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589681
X-GitHub-Login: tvi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Reth from 1.9.3 to 2.11.0.

Release notes: https://github.com/paradigmxyz/reth/releases/tag/v2.11.0

This PR:
- Adds the native dependencies required by the new release, including LLVM 23 for JIT support.
- Supplies version metadata for builds.
- Makes integration tests work in the macOS sandbox.

Validation:
- Sandboxed build on `aarch64-darwin` succeeded, including all 33 integration tests.
- Installed `reth --version` reports 2.11.0.
- The standard update script ran successfully.
- `nixfmt --check` and `git diff --check` passed.
- `x86_64-linux` and `aarch64-linux` evaluation passed; Linux builds have not been run.

AI disclosure: Codex (GPT-6) assisted with the packaging changes, validation, and the initial draft of this description. The commit includes an `Assisted-by:` trailer.
```console
$ nix-build -A reth --no-out-link -K --option sandbox true
/nix/store/9wc3mvk1jksmv8pav4n4syndzzw90q85-reth-2.11.0

test result: ok. 33 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.48s

$ /nix/store/9wc3mvk1jksmv8pav4n4syndzzw90q85-reth-2.11.0/bin/reth --version
Reth Version: 2.11.0
Commit SHA: 0000000000000000000000000000000000000000
Build Timestamp: 1980-01-01T00:00:00.000000000Z
Build Features: asm_keccak,jemalloc,keccak_cache_global,min_trace_logs,otlp,otlp_logs
Build Profile: release

$ nix-shell maintainers/scripts/update.nix --argstr package reth --arg skip-prompt true
 - reth-2.11.0: DONE.

$ nixfmt --check pkgs/by-name/re/reth/package.nix
$ git diff --check
```
```console
$ nixpkgs-review rev HEAD --no-shell --systems aarch64-darwin --package reth --option sandbox true --print-result
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package reth`
Commit: `2bb210472ff1dbffb461f33b2e77b5dde0a61c93`

---
### `aarch64-darwin`

  ✅ 1 package built:

- reth

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589681
base-commit: a24fd57c0e17f3e08de722bfe7ab18979741b309
