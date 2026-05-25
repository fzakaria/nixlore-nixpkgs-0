From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/check-meta: route warnings through handleEvalIssue
Date: Mon, 25 May 2026 05:43:36 +0000
Message-ID: <523892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523892
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fixes #523712.

`meta.problems` (from #494416) currently can't be used on any package: the moment a maintainer adds e.g. `meta.problems.removal.message = "..."`, the Eval CI job aborts on every system. The eval driver in `ci/eval/default.nix` treats any stderr output as a chunk failure, and `meta.problems` warnings are emitted via `lib.warn`, which writes to stderr. That's blocking #522364 (gemini-cli deprecation notice).

## The change

`giveWarning` in `pkgs/stdenv/generic/check-meta.nix` now routes through the existing `config.handleEvalIssue` hook (the same one the error path already uses), falling back to `lib.warn` when no handler is set:
```nix
if config ? handleEvalIssue then
  builtins.seq (config.handleEvalIssue warning.kind msg) acc
else
  warn msg acc;
```
To pass the problem's kind (matching how the error path calls `handleEvalIssue problem.kind ...`), the warning record in `pkgs/stdenv/generic/problems.nix` now carries `kind` alongside the existing fields.

CI's existing `handleEvalIssue` in `ci/eval/outpaths.nix` already returns `true` for these kinds (it only aborts/throws for `unknown-meta`, `broken-outputs`, `broken`, `unfree`, `unsupported`), so no change to `outpaths.nix` is needed: the warning simply stops reaching stderr during CI eval. Interactive users (no `handleEvalIssue` set) still get the warning via `lib.warn`.

This reuses the existing eval hook rather than adding a new `config.handleEvalWarning` attribute (the first version of this PR) or overriding `problems.matchers`.

This follows @infinisil's suggestion to reuse `config.handleEvalIssue` rather than add a new hook.

## Issue linkage

Fixes #523712.
Unblocks #522364.

> Note: ChatGPT was used to enhance translations and scaffolding tests.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/523892
base-commit: 7792ada0b17b9e56c318bdad0953fc75d5edb256
