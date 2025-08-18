From: "hannahfluch" <hannahfluch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkminer: fix desktop file
Date: Mon, 18 Aug 2025 18:12:01 +0000
Message-ID: <434781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434781
X-GitHub-Login: hannahfluch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NetworkMiner.desktop file of the official NetworkMiner package contains three corrupted bytes. With this fix they are removed, making the desktop file work as intended.

Edit: the "corrupted" bytes are a UTF Byter Order Mark. In order for the .desktop file to be recognised, they have to be removed.

Before:
```
00000000: efbb bf5b 4465 736b 746f 7020 456e 7472  ...[Desktop Entr
00000010: 795d 0a4e 616d 653d 4e65 7477 6f72 6b4d  y].Name=NetworkM
00000020: 696e 6572 0a43 6f6d 6d65 6e74 3d45 7874  iner.Comment=Ext
```
After (with the fix):
```
00000000: 5b44 6573 6b74 6f70 2045 6e74 7279 5d0a  [Desktop Entry].
00000010: 4e61 6d65 3d4e 6574 776f 726b 4d69 6e65  Name=NetworkMine
00000020: 720a 436f 6d6d 656e 743d 4578 7472 6163  r.Comment=Extrac
```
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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/434781
base-commit: f1964ee4c0f7c57a11ba77b0cf30965eac69755e
