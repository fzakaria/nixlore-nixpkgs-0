From: "mina86" <mina86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] urxvt-tabbedex: update to latest 26.15 version
Date: Tue, 07 Apr 2026 16:24:53 +0000
Message-ID: <507650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507650
X-GitHub-Login: mina86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the urxvt-tabbedex package to the latest release.  The `sha256` value obtained with `nix-prefetch-github` (see below).  No other changes to the package so things should work as they did in the past:

    $ docker run --rm nixos/nix nix-shell -p nix-prefetch-github --run "
          nix-prefetch-github mina86 urxvt-tabbedex --rev v26.15"
    …
    {
        "owner": "mina86",
        "repo": "urxvt-tabbedex",
        "rev": "17a3e0ff07729f24a00e4f5d624caa6e934b39c2",
        "hash": "sha256-Jo6pldGffeT4WHXzult0IfYBkXiZXcPTYh4dxV5boZU="
    }

## Things done

Tested with `docker run --rm -v $(pwd):/work -w /work nixos/nix   nix^Cuild -E 'with import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") {}; callPackage ./default.nix {}'` which terminated successfully and whose output looks correct.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507650
base-commit: 6770f13d582723bfdcea07e9146632065bcfe766
