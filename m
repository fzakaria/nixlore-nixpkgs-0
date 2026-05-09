From: "Sandesh282" <Sandesh282@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sat, 09 May 2026 17:31:22 +0000
Message-ID: <518449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449
X-GitHub-Login: Sandesh282
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #516998

## Problem

When `services.qbittorrent.serverConfig` is non-empty, qBittorrent reads
a non-empty on-disk config at first start and activates its "legacy default
mode". This silently sets `BitTorrent/Session/QueueingSystemEnabled=true`
regardless of the current upstream default (`false` since qBittorrent 4.3.0,
[upstream PR](https://github.com/qbittorrent/qBittorrent/pull/11847),
merged 2020-02-11, shipped in release-4.3.0 on 2020-10-18).

The root cause: qBittorrent checks whether the in-memory config is empty on
load — if non-empty → old user → legacy defaults. The NixOS module writes
the config file *before* qBittorrent starts via `ExecStartPre`, so qBittorrent
always sees a non-empty config and applies legacy defaults.

## Fix

Pre-seed `BitTorrent/Session/QueueingSystemEnabled = lib.mkDefault false`
when `serverConfig != {}`. This mirrors the current upstream default and
prevents the legacy-mode override. Users who want queueing enabled must set
it explicitly.

Only applied when `serverConfig` is non-empty (users who do not use
declarative config are unaffected).

## Changes

- `nixos/modules/services/torrent/qbittorrent.nix`: `mkIf cfg.enable (mkMerge
  [...])` structure with a `mkIf (serverConfig != {})` block pre-seeding
  `QueueingSystemEnabled = mkDefault false`; comment links upstream
  `changedDefaults[]` table in `upgrade.cpp`; option description updated
- `nixos/tests/qbittorrent.nix`: differential `legacyDefaultsBlocked`
  subtest — restarts `simple` (no serverConfig) to get a fresh-install
  baseline config, then switches `declarative` to a non-empty serverConfig,
  and asserts `QueueingSystemEnabled=true` is absent in both
- `nixos/doc/manual/release-notes/rl-2605.section.md`: backward
  incompatibility note

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518449
base-commit: af1a8d62234447807bf1f56149fa3d71d0a5c98e
