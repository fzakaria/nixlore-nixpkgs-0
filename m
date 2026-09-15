From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotifast: rename from fastpotify, 0.7.1 -> 0.8.0
Date: Tue, 15 Sep 2026 07:58:16 +0000
Message-ID: <563503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563503
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Upstream renamed the project (and its GitHub repository) from `fastpotify` to **Spotifast** as of the [v0.8.0 release](https://github.com/crmne/spotifast/releases/tag/v0.8.0), with a new homepage at https://spotifast.rocks. The repository moved from `crmne/fastpotify` to `crmne/spotifast`.

- Move `pkgs/by-name/fa/fastpotify` -> `pkgs/by-name/sp/spotifast`, bump `0.7.1` -> `0.8.0`, update source/cargo hashes.
- The 0.8.0 build ships two binaries: `spotifast` (new main entrypoint, now `mainProgram`) and `fastpotify` (kept upstream for script/updater compatibility) - both are wrapped and installed.
- Add `dbus` as a `nativeCheckInput`: the 0.8.0 test suite needs `dbus-run-session`, which isn't available in the build sandbox otherwise.
- Update `meta.homepage`/`meta.changelog` to the new repo/site.
- Add a `fastpotify -> spotifast` alias in `pkgs/top-level/aliases.nix` for users of the old attribute name.

cc maintainer @DmitrySkibitsky (myself)

## Pull request template

- [x] Tested using sandboxing (nix.conf: `sandbox = true` on Linux, on by default)
- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests) - not applicable, no NixOS test for this package
- [x] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
  - `nixpkgs-review rev HEAD` reports: `1 package built: spotifast`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - `./result/bin/spotifast --version` -> `spotifast 0.8.0`
  - `./result/bin/fastpotify --version` -> `fastpotify 0.8.0`
- [x] Meets Nixpkgs contribution standards

## AI disclosure

This PR was prepared with the assistance of Claude Code (Claude Sonnet 5). All changes (package rename, hash updates, build fixes, testing via `nixpkgs-review`, and this PR description) were reviewed and are understood by me before submission. See the `Assisted-by:` trailer on the commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563503
base-commit: f2544b9673a6467eb1944b2e3643f91c211d1de9
