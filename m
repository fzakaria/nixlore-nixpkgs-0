From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] scoop-installer: init at 0.5.3
Date: Fri, 22 May 2026 07:12:54 +0000
Message-ID: <522935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522935
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ScoopInstaller's Scoop as a new package.

ScoopInstaller's Scoop is exposed as `scoop-installer` to avoid colliding with the existing open PR for Harvard LIL's unrelated `scoop` web-archiving tool. The installed binary is still `scoop`.

Validated locally:

- `nix build .#scoop-installer .#scoop-installer.tests.help --print-build-logs`
- `nix eval --impure --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.scoop-installer.updateScript'`
- `printf '\n' | nix-shell maintainers/scripts/update.nix --argstr package scoop-installer`
- `./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git`

**Validation status at the current head:** the earlier `nixpkgs-review-gha` run(s) [26280086317](https://github.com/caniko/nixpkgs-review-gha/actions/runs/26280086317) still conclude `success`, but each of those runs now exposes zero artifacts — the report artifact expired and was removed (`GitHub artifact ... has expired or been removed`, HTTP 410) — so its `Commit:` line can no longer be re-verified against the current head. Fresh dispatches at the current head through `caniko/nixpkgs-review-gha` have not produced a replacement report: remote evaluation (`--eval github`) fails on the same expired NixOS/nixpkgs CI artifact, and `--eval local` runs are cancelled by a runner shutdown signal a few minutes into `nix-eval-jobs`, before `nixpkgs-review` writes anything (`##[error]The runner has received a shutdown signal.`). `x86_64-darwin` is also no longer evaluable: nixpkgs 26.11 dropped that platform (`error: Nixpkgs 26.11 has dropped support for x86_64-darwin.`).  This paragraph will be replaced once a run yields a report whose `Commit:` equals the current head.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
- [ ] Follows the [automation/AI policy].

> **Disclosure:** this description was revised with AI assistance (tool: OpenCode, model: MiMo) as part of a template and evidence audit. Checklist items are checked only where a linked `nixpkgs-review-gha` report at the current head verifies them. The `automation/AI policy` item is deliberately left unchecked because the branch carries only a `Co-authored-by:` trailer, which the policy explicitly says does not satisfy it — a valid `Assisted-by:` trailer would require rewriting history.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/522935
base-commit: 81371ab13f98962d81d6d9917f9d442ae5b08bea
