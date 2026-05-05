From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] codex-acp: co-build codex in passthru tests
Date: Tue, 05 May 2026 08:34:10 +0000
Message-ID: <516784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516784
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up to #516781 that starts co-validating `codex-acp` with the packaged OpenAI `codex` CLI.

`codex-acp` vendors the Codex Rust crates pinned by its upstream `Cargo.lock`, while nixpkgs also packages OpenAI Codex directly as `codex`. The previous 0.13.0 update showed why these should be validated together: an upstream Codex layout change broke `codex-acp`'s packaging before compilation.

This PR adds `codex` as `codex-acp.tests.codex`, which gives maintainers and review automation a stable target to build both packages together without forcing them to share the same upstream version.

Stacked on #516781 while that update is still pending.

Checks run:
- `nix fmt pkgs/by-name/co/codex-acp/package.nix`
- `nix eval --impure --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in builtins.attrNames pkgs.codex-acp.tests'`
- `git diff --check`
- `nix-build -A codex-acp`
- `nix-build -A codex-acp.tests.codex`

**Validation status at the current head:** the earlier `nixpkgs-review-gha` run(s) [25736381002](https://github.com/caniko/nixpkgs-review-gha/actions/runs/25736381002) still conclude `success`, but each of those runs now exposes zero artifacts — the report artifact expired and was removed (`GitHub artifact ... has expired or been removed`, HTTP 410) — so its `Commit:` line can no longer be re-verified against the current head. No new dispatch was attempted.  In addition this PR is currently `mergeable_state=dirty`, so `caniko/nixpkgs-review-gha` refuses to dispatch any review until the branch is rebased. This paragraph will be replaced once a run yields a report whose `Commit:` equals the current head.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

- [ ] Follows the [automation/AI policy].

> **Disclosure:** this description was rewritten with AI assistance (tool: OpenCode, model: MiMo) to restore the repository PR template. Checklist items are checked only where verified evidence supports them.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/516784
base-commit: d5d1e923880db047f0fbbcffe4c15c7b487196aa
