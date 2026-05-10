From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Sun, 10 May 2026 08:15:59 +0000
Message-ID: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #518449 [at @fsnkty's request](https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4414090198). Fixes #516998.

qBittorrent v4.3.0 (Oct 2020) flipped `QueueingSystemEnabled`'s default from `true` to `false` but added a [legacy-defaults mechanism](https://github.com/qbittorrent/qBittorrent/pull/11847) so existing users keep the old behavior. The check is purely whether qBittorrent sees a non-empty on-disk config at first launch: any entry triggers the legacy path and writes legacy values for missing entries in the [`changedDefaults[]` table](https://github.com/qbittorrent/qBittorrent/blob/master/src/app/upgrade.cpp). The NixOS module's `ExecStartPre` always populates the config when `serverConfig` is non-empty, so every declarative install gets the legacy `true`, silently enabling torrent queueing.

- Pre-seed the legacy-defaults table into the generated config via `lib.recursiveUpdate` (rather than as a module-merge contribution to `serverConfig`, which would self-reference and error at evaluation). qBittorrent's `hasKey` check in `handleChangedDefaults` then skips its legacy override.
- Users can override by setting the value in their own `serverConfig`; `recursiveUpdate` puts user values second so they win.
- Imperative users (empty `serverConfig`, no `ExecStartPre`) are unaffected. The seed only reaches disk when ExecStartPre runs.
- Adds a differential subtest that compares fresh vs seeded confs by parsing each on-disk INI. Since `handleChangedDefaults` runs in both fresh and seeded code paths, any future entry upstream adds to `changedDefaults[]` that the seed doesn't mirror surfaces as a value mismatch on a shared key, no key-list enumeration required. Verified by temporarily emptying the seed: failed with the expected `QueueingSystemEnabled: fresh='false', seeded='true'` mismatch.

Users with non-empty `serverConfig` who currently have torrent queueing enabled (intentionally or through this bug) will see queueing turn off on next rebuild. Release notes entry added.

cc @fsnkty @undefined-landmark

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] NixOS test (`nix build .#nixosTests.qbittorrent`)
- NixOS Release Notes
  - [x] Module update
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518616
base-commit: 39dcf00433b5570bad46bb11ee8d67f752a578cf
