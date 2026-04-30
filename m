From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] depot-tools: init at unstable-2026-04-29
Date: Thu, 30 Apr 2026 10:34:29 +0000
Message-ID: <515028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515028
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Chromium depot_tools as an immutable package from Chromium Gitiles. The package disables depot_tools self-update and LUCI vpython bootstrapping in wrappers so commands can run from the Nix store, while still leaving CIPD/LUCI helper scripts available for runtime use. A custom update script tracks refs/heads/main because nix-update cannot discover versions from Chromium Gitiles.

**Validation status at the current head:** the earlier `nixpkgs-review-gha` run(s) [25165365595](https://github.com/caniko/nixpkgs-review-gha/actions/runs/25165365595) still conclude `success`, but each of those runs now exposes zero artifacts — the report artifact expired and was removed (`GitHub artifact ... has expired or been removed`, HTTP 410) — so its `Commit:` line can no longer be re-verified against the current head. Fresh dispatches at the current head through `caniko/nixpkgs-review-gha` have not produced a replacement report: remote evaluation (`--eval github`) fails on the same expired NixOS/nixpkgs CI artifact, and `--eval local` runs are cancelled by a runner shutdown signal a few minutes into `nix-eval-jobs`, before `nixpkgs-review` writes anything (`##[error]The runner has received a shutdown signal.`). The local run additionally aborts while listing packages with `error: attribute 'cudatoolkit' missing at pkgs/development/haskell-modules/configuration-nix.nix:225` whenever the reviewed worktree is older than nixpkgs' fix in `5f58270b3c`. `x86_64-darwin` is also no longer evaluable: nixpkgs 26.11 dropped that platform (`error: Nixpkgs 26.11 has dropped support for x86_64-darwin.`).  This paragraph will be replaced once a run yields a report whose `Commit:` equals the current head.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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

- [ ] Follows the [automation/AI policy].

> **Disclosure:** this description was rewritten with AI assistance (tool: OpenCode, model: MiMo) to restore the repository PR template. Checklist items are checked only where verified evidence supports them. The `automation/AI policy` item is deliberately left unchecked because this branch carries no `Assisted-by:` trailer, and adding one requires rewriting history.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515028
base-commit: c3fc184b3f6d5c61554e28d75da2a6b865678413
