From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] [Backport release-26.05] claude-code: 2.1.148 -> 2.1.187
Date: Thu, 25 Jun 2026 06:42:20 +0000
Message-ID: <535156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535156
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Backports `claude-code` and `vscode-extensions.anthropic.claude-code` from `2.1.148` to `2.1.187` on `release-26.05`.

The 26.05 release branch is stuck at `2.1.148`, which is flagged by [NIXPKGS-2026-1974 / CVE-2026-54316](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1974) (#534936) — *Out-of-Band Data Exfiltration via Pre-Approved HuggingFace Domain in WebFetch*. This brings the stable branch up to the latest version currently on `master`.

### Backport details

- Cherry-picked (`-x`) every `claude-code` and `vscode-extensions.anthropic.claude-code` commit between `release-26.05` and `master`, in order. Resulting files are **byte-identical to `master`**.
- Includes the structural `claude-code: use baseUrl from official install script` commit (download host moved to `downloads.claude.ai`).
- `2.1.187` is the latest version present on `master`; the in-flight `2.1.191` bump is **not yet merged to master**, so per [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes) it is intentionally excluded. A follow-up can take it to `2.1.191` once that lands.
- The interleaved `maintainers/scripts/update.nix` commits were **not** ported: that change is already present on `release-26.05` (commit `91a9476`), so `update.nix` is identical on both branches.

### Verification

- `nix eval -f . claude-code.version` → `2.1.187`
- `nix eval -f . vscode-extensions.anthropic.claude-code.version` → `2.1.187`
- `git diff master HEAD` over both package paths is empty (identical to already-built-and-reviewed `master` artifacts).

> [!NOTE]
> Prepared with the assistance of Claude Code (Claude Opus 4.8). This is a backport of commits already merged to `master`; the cherry-picks carry `-x` provenance and the resulting files are byte-identical to `master`. Reviewed by a human (@markus1189) before being marked ready.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/535156
base-commit: 696eca4018c673f82379f6aa5a794341ff538bb5
