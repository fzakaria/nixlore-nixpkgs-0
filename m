From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] chatgpt: repair incomplete bundled plugin caches
Date: Mon, 12 Oct 2026 23:45:37 +0000
Message-ID: <573417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573417
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Check resource links and shipped plugin-file presence even when the bundled-resource cache has a completion marker. Restore missing files while preserving edited manifests, runtime aliases and added files. Repair requires a nonblocking exclusive directory lock; if a running app holds the cache, exit with a request to close it and retry. Recheck directory identity after lock conversions before repairing or launching.

Keep the existing initialization lock, inherited directory lock and tmpfiles cleanup protocol. Declare findutils as a launcher runtime dependency. Mark completion only after validation and synchronization.

## Related discussion

- [Original Linux cache review](https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5394773607) identifies weaknesses in relying on a completion marker and deleting active resources. The final merged package already fixed active-cache deletion; this patch adds bounded missing-file/link recovery.
- [Wrapper simplification review](https://github.com/NixOS/nixpkgs/pull/551713#discussion_r4174682355) and [the resulting directory-lock protocol](https://github.com/NixOS/nixpkgs/pull/551713#discussion_r4177887340) support retaining the current cleanup design.
- [flock documentation](https://man7.org/linux/man-pages/man2/flock.2.html) explains why lock conversion requires a fresh directory identity check.
- [Local Work copied-plugin permissions](https://github.com/numtide/llm-agents.nix/issues/10105) and [missing CODEX_HOME plugin skills](https://github.com/openai/codex/issues/34321) concern separate application-owned caches. This patch changes only the Nix launcher's bundled-resource copy.

## Validation

- Nine tests pass against the packaged launcher in its aarch64-linux Nix passthru check with an empty caller PATH and a disposable fake app.
- Tests cover writable initialization, arguments, missing files, edited manifests, broken helper links, interrupted initialization, Wayland selection, concurrent launch, runtime aliases and added files, refusing repair while an app holds a shared lock, repair after that app exits, and the inherited cleanup lock.
- The original launcher fails missing-file and broken-link recovery. The new launcher passes both regressions.
- Presence checks deliberately do not hash or replace existing mutable manifests. They do not detect same-size corruption or truncation of existing files. Full Electron/browser workflows remain untested.

## nixpkgs-review

`nixpkgs-review 4.0.0` passed at PR head `87307ba875bd` using GitHub Actions evaluation, the PR merge checkout, `--tests`, and an explicit additional `chatgpt` target. The full default-backend package builds on x86_64-linux, aarch64-linux and aarch64-darwin. Both Linux architectures pass `chatgpt.tests.launcher`. No package overrides, skipped packages, ignored failures, approval or merge options were used. Authenticated GUI workflows remain untested.

## Merge danger

Incomplete caches used by a running app now require closing that app before repair. Presence checking adds a filesystem walk on cache hits. Recovery preserves existing files and rejects incompatible existing file types instead of deleting them.

Prepared with Codex using GPT-6.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573417
base-commit: 3fdf4e5357f3b04bc60315ff60e706f364aca951
