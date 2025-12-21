From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nexusmods-app: fetch `games.json` from the Internet Archive
Date: Sun, 21 Dec 2025 22:21:27 +0000
Message-ID: <473097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473097
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Use Internet Archive for `games.json` in nexusmods-app

Several packages in Nixpkgs already use the Internet Archive to obtain a pinned URL when upstream sources don’t provide one. `games.json` falls into exactly this category.

While there are *many* sources in Nixpkgs using the Internet Archive, the only *update script* I could find using it is Spotify’s:
https://github.com/NixOS/nixpkgs/blob/aaa372803ce426658480e94ad59062c9af60e191/pkgs/by-name/sp/spotify/update.sh#L101-L103

## Summary

1. **Outer update script improvement**
   * Only updates vendored files and the game hashes DB if the main package version has changed.
   * Prevents unnecessary updates when nothing upstream changed.
   * Reduces unnecessary load on the Internet Archive when update scripts run automatically.

2. **Fetch `games.json` from the Internet Archive**
   * Replaces the old vendored subset of `games.json` with a pinned snapshot from the Wayback Machine.
   * Uses `id_` "raw" replay mode to avoid the Wayback Machine rewriting URLs as archived links.
   * Introduces a new `update-games-json.sh` script to request a snapshot from IA, capture its URL, compute its hash, and update the nix expression.
   * Removes the old vendored files and scripts.

## Things done

- Built on platform:
  - [x] x86_64-linux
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
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473097
base-commit: 38b89516da88cb478524a04149d5041a919c50f1
