From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] switch-to-configuration-ng: derive user GID/runtime from filesystem
Date: Sat, 08 Aug 2026 01:33:14 +0000
Message-ID: <550361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550361
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

`logind.list_users()` returns a snapshot of logind's internal user hashmap, which is garbage-collected asynchronously. Between that snapshot and the subsequent `Properties::get` for each user's GID and RuntimePath, the user's D-Bus object may already be gone, causing `Unknown object` errors that abort the entire switch mid-flight — after services have been stopped but before they are restarted, leaving the system in a half-switched state.

The race fires whenever a short-lived system user (UID < 1000, e.g. `gitea`, `forgejo`) briefly appears in logind and disappears again while `switch-to-configuration` is running — typically a `git pull` over SSH that opens a PAM session under the service account, which logind tracks as a user session for the ~10 seconds the git operation takes.

## What

Instead of querying logind for GID and RuntimePath via D-Bus (which races against logind GC), derive them from the filesystem:

- `/run/user/<uid>` is created/removed atomically by `user-runtime-dir@.service`; `user@.service` has `BindsTo=user-runtime-dir@.service`, so the path exists **iff** the user manager is active.
- GID: `stat(/run/user/<uid>).st_gid` — the runtime dir is owned by uid:gid.

A single `stat()` syscall is an atomic, race-free liveness check that also yields the GID. If the path is already gone, the user manager has stopped and there are no user units to reload, so we skip silently.

We keep `list_users()` for the uid+name mapping (avoids an extra round-trip to list `user@*.service` units via `ListUnitsByPatterns` and parse UIDs out of unit names); the local `stat()` is cheaper than any D-Bus call.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. (`switchTest`, `activation-template-dropin`)
- [x] Ran `nix-build -A switch-to-configuration-ng` on this PR (includes clippy `preCheck` with `-Dwarnings`)
- [x] Tested basic functionality of all binary files (`./result/bin/switch-to-configuration --help`)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Relates: #429884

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550361
base-commit: 8e6019ecac8849c168151e8ea11723411b382ae9
