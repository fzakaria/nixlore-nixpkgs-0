From: "linyiru" <linyiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sasso: init at 0.15.0
Date: Thu, 17 Sep 2026 22:19:12 +0000
Message-ID: <564362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564362
X-GitHub-Login: linyiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[sasso](https://github.com/momiji-rs/sasso) is a pure-Rust SCSS → CSS compiler with a dart-sass-compatible command line and no runtime dependencies: no libsass, no Dart VM, no native add-ons. It passes 98.9% of the attempted sass-spec suite byte-for-byte against dart-sass 1.104.1.

Asked for by a NixOS user on the upstream issue tracker, who pointed out that `search.nixos.org` has no sasso.

## Packaging notes

- **The build runs the test suite, not just a compile.** The suite needs no network — `tests/parity.rs` shells out to dart-sass only under `SASSO_PARITY=1` and returns early otherwise — so the sandbox is the environment it is already written for. `cargoTestFlags` leaves out the benchmark target, since timing anything inside a build sandbox measures the builder rather than the code.
- **`versionCheckHook`** confirms `sasso --version` agrees with the packaged version.
- **`passthru.tests.compiles-a-stylesheet`** covers what the build cannot: it runs the *installed* binary with the flag set a dart-sass build script passes and diffs the output against expected bytes. The fixture exercises `@use "sass:color"`, nesting, arithmetic and a sibling combinator, and pins the CSS Color 4 serialization (`rgb(10.1976989143%, ...)`) — the behaviour that distinguishes this compiler from ones pinned to older dart-sass, and which no exit code would catch drifting.
- **Upstream also ships its own flake.** That copy builds the tree it lives in and takes dependency hashes from `Cargo.lock`. This one is deliberately the shape nixpkgs update tooling knows how to rewrite — `fetchFromGitHub` at the tag, a literal version, one `cargoHash`, `passthru.updateScript = nix-update-script { }` — so @r-ryantm can follow upstream tags. Upstream documents the two side by side and keeps them in step on the judgement calls (the license pair, the check story, `meta`).
- Licensed MIT OR Apache-2.0, hence the license pair.

`platforms = lib.platforms.unix` is upstream's own claim. Built and run on all three platforms the checklist names, each on real hardware of that architecture — and the three produce byte-identical CSS for the same input:

| platform | where | result |
|---|---|---|
| x86_64-linux | local machine, Linux / x86_64 | `nix-build -A sasso` + `nixpkgs-review`: 1 added, 1 built |
| aarch64-darwin | local machine, macOS / arm64 | `nix-build -A sasso` + `nixpkgs-review`: 1 added, 1 built |
| aarch64-linux | GitHub `ubuntu-24.04-arm` | [public log](https://github.com/momiji-rs/sasso/actions/runs/35282774572) — builds the derivation from this branch and asserts the output matches the other two |

x86_64-darwin is not in the checklist and was not tested.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. — `sasso.tests.compiles-a-stylesheet` runs the installed binary with the flag set a dart-sass build script passes and pins the bytes it emits.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. — `nix-build lib/tests/maintainers.nix` for the new maintainer entry.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. — `1 package added: sasso (init at 0.15.0)`, `1 package built: sasso`, nothing else rebuilt.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. — `sasso --version` → `sasso 0.15.0`; compiled a stylesheet and checked the CSS.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation disclosure

Per the [automation/AI policy], disclosed separately from the commit trailers:

This packaging and this pull request summary were produced with **Claude Code (Claude Opus 5, `claude-opus-5`)** and reviewed by me before submission; both commits carry an `Assisted-by:` trailer. The derivation was adapted from the one upstream already maintains, and each claim above was checked by running it — the build, `nixpkgs-review`, the maintainer-list test, and the binary itself.

`nix-update` was used for the version and source hash (exempt as standard community automation). Worth flagging for anyone who follows the same path: it cannot resolve both hashes of a *fresh* package in one pass — it rewrites by text substitution, so two identical placeholder hashes both get the source hash. The `cargoHash` here was taken from a build against `lib.fakeHash`, and the source hash independently cross-checked with `nix-prefetch-url`.

I will answer review questions myself.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564362
base-commit: e554fab72f81915600f3f449b786fd9af40439a5
