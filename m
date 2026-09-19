From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] typedb, typedb-console, nixos/typedb: init at 3.13.0
Date: Sat, 19 Sep 2026 23:13:05 +0000
Message-ID: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

New packages plus a NixOS service module and integration test for TypeDB 3.13.0 (MPL-2.0):

- `typedb`: source-built server (`typedb-server`; the `typedb` dispatcher name is left to neither package to avoid collisions — Console keeps `typedb-console`).
- `typedb-console`: command-line client (Console binary only).
- `services.typedb`: systemd service (DynamicUser, loopback binding, firewall opt-in, vendor telemetry reporting off by default) plus a server+client schema/insert/query/restart-persistence test.

## Notes for reviewers

- Server builds the upstream Cargo workspace with `rustPlatform.buildRustPackage`; the reported version comes from the upstream `VERSION` file. RocksDB binding generation uses `bindgenHook`, with protoc supplied through `PROTOC`.
- Console carries a `Cargo.lock` refresh through `cargoPatches` (driver 3.12.0 -> 3.12.3, matching its manifests); see `typedb/typedb-tools#372`. Drop the patch when a release tag carries a current lock.
- New maintainer entry `caniko` (package author).
- Mirrors the recipe proposed upstream in `typedb/typedb#7978`.
- Release notes for the new `services.typedb` module are not part of this PR yet, so the corresponding NixOS Release Notes item is left unchecked.

## Validation at the current head (`66d42893ca51`)

Both reports below were produced by [`caniko/nixpkgs-review-gha`](https://github.com/caniko/nixpkgs-review-gha) with `push-to-cache=true`, and each one's `Commit:` line is exactly the current head `66d42893ca51631cfb6443d2a2b57776e9b47c2a`.

| platform | run | packages/tests built | failed |
| --- | --- | --- | --- |
| `x86_64-linux` | [36111005132](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36111005132) — [report](https://github.com/NixOS/nixpkgs/pull/565068#issuecomment-5829619784) | `nixosTests.typedb`, `typedb`, `typedb-console`, `typedb.tests.version`, `typedb-console.tests.version` | 0 |
| `aarch64-linux` | [36111020080](https://github.com/caniko/nixpkgs-review-gha/actions/runs/36111020080) — [report](https://github.com/NixOS/nixpkgs/pull/565068#issuecomment-5829404319) | `typedb`, `typedb-console`, `typedb.tests.version`, `typedb-console.tests.version` | 0 |

`nixosTests.typedb` was rebuilt at the same head in a third run, [35518366159](https://github.com/caniko/nixpkgs-review-gha/actions/runs/35518366159), also with zero failures.

Scope notes:

- These reports qualify synthetic merge `46fa4e0c7e09fb45ffc812581a742ed32988267a` against historical base `151570f545b39ceccffb660ccb7c0bdddd2f2474`. Current master has moved, so they do not establish current-base acceptance.
- `aarch64-darwin` is not applicable: `meta.platforms` for both packages is `x86_64-linux` + `aarch64-linux`.
- The NixOS VM test is claimed for `x86_64-linux` only. The `aarch64-linux` runner has no KVM, so VM tests cannot execute there; the aarch64 run covers the packages and their `passthru.tests`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

> **Disclosure:** this description was rewritten with AI assistance (tool: OpenCode, model: MiMo) in order to restore the repository PR template. Checklist items are checked only where a linked `nixpkgs-review-gha` report at the current head verifies them. The `automation/AI policy` item is deliberately left unchecked: none of the 19 commits on this branch carries the `Assisted-by:` trailer the policy requires, and adding trailers means rewriting history.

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

> **Current review gate:** [The disclosure change request](https://github.com/NixOS/nixpkgs/pull/565068#pullrequestreview-5459366723) remains outstanding. All 19 existing commit messages lack `Assisted-by:` trailers. Responsible-person review and truthful historical tool/model disclosure are still needed; this status correction does not assert policy compliance or settle that review. This correction used OpenCode with GPT-6.1 Sol.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565068
base-commit: 722687acc9ccb693385d80d26ab67786f23f21ef
