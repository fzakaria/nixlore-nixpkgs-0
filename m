From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] treewide: rename NAHO developer identity to Noah Biewesch and add email
Date: Tue, 12 May 2026 21:55:26 +0000
Message-ID: <519557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519557
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
commit 62c088642e96e9d7df69036b6ece3e52eed2cd6c
Author: Noah Biewesch
Date:   2026-05-12 22:38:03 +0200

    maintainers: canonicalize naho's name to Noah Biewesch

 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

commit b14a0b6fe8d86013b1c57bd1b62ceaee7dab202c
Author: Noah Biewesch
Date:   2026-05-12 22:46:04 +0200

    maintainers: add naho's email address

 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

commit f5bd4a2a331e68c7bf3af44e20f86be1197c4f48
Author: Noah Biewesch
Date:   2026-05-12 22:31:42 +0200

    mailmap: map NAHO developer identity to Noah Biewesch

 .mailmap | 1 +
 1 file changed, 1 insertion(+)

commit c3ecc39c7c4114b423fff5a6f67b7d6af82d96bd
Author: Noah Biewesch
Date:   2026-05-12 22:50:55 +0200

    maintainers: rename naho to noahbiewesch

 maintainers/maintainer-list.nix                   | 14 +++++++-------
 pkgs/by-name/an/antora-lunr-extension/package.nix |  2 +-
 pkgs/by-name/an/antora-ui-default/package.nix     |  6 +++---
 pkgs/by-name/an/antora/package.nix                |  2 +-
 pkgs/by-name/an/antora/test/default.nix           |  2 +-
 pkgs/by-name/mp/mpv/scripts/twitch-chat.nix       |  2 +-
 6 files changed, 14 insertions(+), 14 deletions(-)
```
This PR is part of a coordinated effort to canonicalize my developer identity:

- https://github.com/NixOS/nixpkgs/pull/519557
- https://github.com/nix-community/home-manager/pull/9308
- https://github.com/nix-community/nixvim/pull/4287
- https://github.com/nix-community/stylix/pull/2309

---

Although this is out of the scope of this PR, I would like to point out that it would be valuable to support deprecation phases when making breaking changes inside `lib.maintainers`, which happens surprisingly often, as implied by:
```
git log --oneline maintainers/maintainer-list.nix | grep rename
```
For example, `[PATCH 4/4] maintainers: rename naho to noahbiewesch` causes downstream breaking changes when accessing `lib.maintainers.naho`. [AFAIK](https://github.com/nix-community/stylix/pull/1676), `builtins.warn` cannot be used to prevent incompatibilities with other Nix runtimes, and `lib.warn` is inaccessible in this scope as it probably requires changing callers of `/maintainers/maintainer-list.nix`.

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
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519557
base-commit: 00bbc8eb00d9f2cfd918776ec3b996cc4f3f326b
