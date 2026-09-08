From: "stfl" <stfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mcap-cli: 0.0.62 -> 0.4.0
Date: Tue, 08 Sep 2026 20:39:02 +0000
Message-ID: <561410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561410
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream rewrote the `mcap` CLI in Rust and continued the same release line, so this replaces the existing `buildGoModule` derivation rather than adding a second attribute.

The version jump crosses a language and builder change, which is why the update bot has not carried it and the package has sat at 0.0.62 since March:

| Tag | |
|---|---|
| `releases/mcap-cli/v0.0.62` | Go, 2026-02-25 — what nixpkgs packages today |
| `releases/mcap-cli/v0.1.0` | Rust rewrite, 2026-06-11 |
| `releases/mcap-cli/v0.2.0` | 2026-06-15 |
| `releases/mcap-cli/v0.3.0` | 2026-07-15 |
| `releases/mcap-cli/v0.4.0` | 2026-10-16 — this PR |

One tag namespace, no fork in the release line. The [v0.1.0 notes](https://github.com/foxglove/mcap/releases/tag/releases%2Fmcap-cli%2Fv0.1.0) open with:

> The `mcap` CLI has been rewritten in Rust. It is a drop-in replacement for the previous release (v0.0.x) with the same commands, a smaller binary, new remote and read capabilities, and a number of other changes described below.

and `go/cli` no longer exists in the repository as of the `v0.4.0` tag, so there is no Go CLI left to package separately.

## What changed in the derivation

- `buildGoModule` → `rustPlatform.buildRustPackage`, with `buildAndTestSubdir = "rust/cli"` because the repository root is a Cargo workspace holding the `mcap` library alongside the CLI.
- `cargoHash` rather than `cargoLock.lockFile`, so the derivation stays free of IFD.
- The `checkFlags` skips are the Rust-side spelling of the ones the Go derivation already carried, and they have the same cause: those tests `include_bytes!` fixtures from `testdata/` and `tests/conformance/data/`, which are Git LFS objects, and the source tarball carries the pointer files rather than the payload (foxglove/mcap#895). 427 unit tests and 19 integration tests still run.
- Shell completions keep the existing emulator-guarded `installShellFiles` block unchanged.
- `passthru.updateScript` gains `--version-regex 'releases/mcap-cli/v(.*)'` so `nix-update` follows this tag series rather than the other release lines in the monorepo, and `--use-github-releases`. Without the latter, `nix-update` reads `releases.atom`, which only lists the most recent dozen or so releases; the monorepo releases its Python, TypeScript and C++ components constantly, so the last mcap-cli release drops out of the feed and the script fails with `VersionError: No version matched the regex`. `--use-github-releases` pages the releases API instead. Verified: the plain call fails that way, the call with the flag finds 0.4.0, and a second run after the bump reports nothing to update.
- `pkg-config` (native) and `sqlite` and `zstd` are added as inputs. With current nixpkgs the `zstd-sys` and `libsqlite3-sys` build scripts probe `pkg-config` for the system libraries and the build fails without them (`The pkg-config command could not be found`, then `cannot find -lsqlite3`). On the base this PR was first opened against they are not needed; on current master they are.
- `meta` gains a `changelog`. `meta.platforms` stays unset, as in the derivation this replaces, so each builder contributes its own toolchain's list: 30 platforms via Go, 38 via Rust. Both include `aarch64-linux` and `aarch64-darwin`, so no platform loses the package.

## Overlap with #560711

@joe-saronic — #560711 adds `passthru.tests.full` to the Go derivation and touches the same file, so these two cannot both land as written, and I would rather not steamroll work that is already open. Your reasoning about the LFS fixtures carries over directly: the same class of tests is skipped here, for the same reason. A `passthru.tests` that fetches the LFS payload would be a strict improvement on top of this. Happy to defer, rebase on top of yours, or fold an equivalent in — whichever you and @therishidesai prefer.

## Maintainers

@therishidesai — you are the current maintainer. I have kept you in `meta.maintainers` and added myself alongside rather than replacing you; say the word if you would rather not carry a Rust package and I will take it on solo.

## Disclosure

Per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): the derivation, the commit messages and this description were prepared with Claude Code (Claude Opus 5, `claude-opus-5`). I have reviewed the change myself before marking it ready, and I am accountable for it.

Verification actually run and read, rather than assumed:

- `nix-build -A mcap-cli` on x86_64-linux against this branch, rebased onto current `master`, and again with `--check`, which rebuilds to the same output.
- `mcap --version` reports `mcap 0.4.0 (4b0a12b0e) mcap-rust/0.25.1` from the built output.
- All three completion files are installed.
- The test run passes 427 unit tests and 19 integration tests, with 11 filtered out by `checkFlags`.
- `nix-instantiate --eval -A mcap-cli.meta.maintainers` evaluates to `therishidesai` and `stfl`.
- `nixfmt` clean on both changed files.
- The diff against `master` touches only `maintainers/maintainer-list.nix` and `pkgs/by-name/mc/mcap-cli/package.nix`.
- No cross build and no `nixpkgs-review` run was made for 0.4.0.

aarch64-linux is likewise not built natively here.

aarch64-darwin is **not** built — I have no darwin machine — so that platform is unproven here. Worth flagging that CI will not close that gap either: the `Build /` jobs build the CI shell, docs, lib and tarball rather than changed packages, and the `Eval /` jobs only evaluate. A reviewer running `nixpkgs-review` on darwin, or Hydra post-merge, is what would actually prove it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/561410
base-commit: a9ec83ea40c334316f7c5a8efd32f6188a081de5
