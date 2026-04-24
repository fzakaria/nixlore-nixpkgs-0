From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchPnpmDeps: deprecate fetcherVersion = 1, schedule removal for 26.11
Date: Fri, 24 Apr 2026 22:52:00 +0000
Message-ID: <513215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513215
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #513204. Please review diff with whitespaces off.

`fetcherVersion = 1` was kept around for backwards compatibility while callers migrated to `2`/`3`. With #494402 merged, only #513204 remains on master.

This PR emits a `lib.warnIf` warning whenever `fetchPnpmDeps` is called with `fetcherVersion = 1`, giving callers advance notice before the planned removal in 26.11. Per @Scrumplex's review the warning fires immediately on merge rather than being gated by `lib.oldestSupportedReleaseIsAtLeast`, since 26.05 will not include any packages with `fetcherVersion = 1` once #513204 lands.

After 26.11 ships, a follow-up PR should drop `1` from `supportedFetcherVersions` and clean up the dead v1 branches in `default.nix`, `pnpm-config-hook.sh`, and `serve.nix`.

## Things done
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513215
base-commit: 9299b730c28bdc537bf8fe53d933a6e754db474f
