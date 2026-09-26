From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sat, 26 Sep 2026 21:00:27 +0000
Message-ID: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds the native Paperclip package, independent `services.paperclip.instances`, managed PostgreSQL roles, runtime credential-file declarations, and a split-controller/worker NixOS test. Supports **x86_64-linux**.

## Validation — 2026-10-22

Packaging head: `3794754d8fe83551e4e93e45976e87870a90b39a`. Application pin: `d45237efab0e25515ab961f3abf88d4e83902a6b`. The runner now builds from the full source tree (its tests read repository-root fixtures). The VM fixture now satisfies the application's hire verification and owned-admission recovery contract: loopback gateway transport, `/health`, the `runs_recovery` capability and admission-proving lineage Stop receipts.

- [Native nixpkgs CI](https://github.com/NixOS/nixpkgs/pull/567242/checks) passed on this head, and [hosted nixpkgs-review](https://github.com/caniko/nixpkgs-review-gha/actions/runs/39808637524) (merge `db744345865832e2ea7c36e966b87df39808bf80`) passed: `paperclip` built, `nixosTests.paperclip` passed, no failures.
- The VM verifies PostgreSQL restore, revoked callback credentials returning HTTP 401 before ownership release, lease fencing, cancellation and successor settlement.
- Source archive and lockfiles were independently verified. The Cargo lock matches the pinned source byte for byte; the pnpm lock changes only patch hashes and yamlfmt serialization, preserving dependency resolution.

These results apply to the tested candidate/review merge. The VM uses a fake Hermes gateway and restores on the same controller.

## Remaining blockers

- **Upstream source:** The contributor-fork pin requires a qualified paperclipai release or an explicit [[maintainer source-policy decision](https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6078926799)](https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6078926799) before merging. The cited release, [`[v2026.1005.0](https://github.com/paperclipai/paperclip/releases/tag/v2026.1005.0)`](https://github.com/paperclipai/paperclip/releases/tag/v2026.1005.0), lacks `server/src/deployment-entry.ts`, required by this package and module.
- **Runtime repair:** The pinned application retains the [[wake-promotion/no-reentry defect](https://github.com/caniko/paperclip/pull/1#discussion_r4211195528)](https://github.com/caniko/paperclip/pull/1#discussion_r4211195528). Fixes in [[producer PR #4](https://github.com/caniko/paperclip/pull/4)](https://github.com/caniko/paperclip/pull/4) await qualified adoption.
- **Producer qualification:** At the latest October 9 observation, producer `b5c85c6a7` has 188 focused passes but remains `qualified=false`. [[Full-suite and retention gates failed](https://github.com/caniko/paperclip/actions/runs/37907355928)](https://github.com/caniko/paperclip/actions/runs/37907355928), with 58 skipped cases and 625 duplicate testcase identity groups. Kernel-PID, Native Stop and committed-lockfile policy/Review App failures remain; the proposed kernel-PID repair is unpublished.
- **Deployment evidence:** Signed full-closure substitution, real-Hermes dispatch, fresh-controller/off-host recovery and complete trusted runtime/rollout qualification remain outstanding.
- **Review:** [[Consumer Codex review](https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6055971452)](https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6055971452), human self-review and maintainer disposition remain pending. Earlier clean producer reviews do not qualify this candidate.

Automation disclosure: OpenCode with GPT-6.1 Sol xhigh assisted draft maintenance and receipt auditing; ChatGPT condensed this description. Human self-review is required before marking the contribution ready for merge.

## Things done
- Built on platform:
  - [x] x86_64-linux — package/VM run 39808637524, raw reports and source binding verified
  - [ ] aarch64-linux — unsupported by `meta.platforms`
  - [ ] aarch64-darwin — unsupported by `meta.platforms`
  - [ ] x86_64-darwin — unsupported by `meta.platforms`
- Tested, as applicable:
  - [x] [[NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)] in [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)] — `nixosTests.paperclip` passed in run 39808637524
  - [ ] [[Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)] at `passthru.tests`.
  - [ ] Tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)] or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)] for functions and core functionality.
- [x] Ran `nixpkgs-review` on this head — hosted run 39808637524
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)], [[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)], [[maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)] and other READMEs.
- [x] Follows the [[automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)] for this draft.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567242
base-commit: 7b038c5449c32634a8d615928fb79e41c3f17923
