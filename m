From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: add missing meta.homepage with source git repository
Date: Thu, 23 Apr 2026 20:22:44 +0000
Message-ID: <512901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512901
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added homepage where missing, where the sources are pulled from:
- https://github.com
- https://git.sr.ht
- https://gitlab.com
- https://invent.kde.org
- https://codeberg.org
- https://gitlab.gnome.org
- https://gitlab.freedesktop.org
- https://git.freebsd.org
- https://salsa.debian.org
- https://git.tvdr.de
- https://git.suckless.org

Got inspired by #512551
```nix
{
  pkgs ? import ./.. { },
}:

let
  inherit (pkgs) lib;

  packagesWith =
    cond: return: prefix: set:
    (lib.flatten (
      lib.mapAttrsToList (
        name: pkg:
        let
          result = builtins.tryEval (
            if lib.isDerivation pkg && cond name pkg then
              [ (return pkg "${prefix}${name}") ]
            else if pkg.recurseForDerivations or false || pkg.recurseForRelease or false then
              packagesWith cond return "${name}." pkg
            else
              [ ]
          );
        in
        if result.success then result.value else [ ]
      ) set
    ));

  packages =
    packagesWith
      (
        name: pkg:
        (
          (builtins.hasAttr "meta" pkg)
          && !(builtins.hasAttr "homepage" pkg.meta)
          && (builtins.hasAttr "src" pkg)
          && !(builtins.isNull pkg.src)
          && !(builtins.isPath pkg.src)
          && !(builtins.isString pkg.src)
          && !(builtins.isList pkg.src)
          && (builtins.hasAttr "gitRepoUrl" pkg.src)
          # && (
          #   (lib.strings.hasPrefix "https://github.com" pkg.src.gitRepoUrl)
          #   || (lib.strings.hasPrefix "https://git.sr.ht" pkg.src.gitRepoUrl)
          #   || (lib.strings.hasPrefix "https://gitlab.com" pkg.src.gitRepoUrl)
          #   || (lib.strings.hasPrefix "https://invent.kde.org" pkg.src.gitRepoUrl)
          #   || (lib.strings.hasPrefix "https://codeberg.org" pkg.src.gitRepoUrl)
          #   || (lib.strings.hasPrefix "https://gitlab.gnome.org" pkg.src.gitRepoUrl)
          #   || (lib.strings.hasPrefix "https://gitlab.freedesktop.org" pkg.src.gitRepoUrl)
          #   || (lib.strings.hasPrefix "https://git.FreeBSD.org" pkg.src.gitRepoUrl)
          #   || (lib.strings.hasPrefix "https://salsa.debian.org" pkg.src.gitRepoUrl)
          # )
        )
      )
      (pkg: name: {
        inherit name;
        repoUrl = lib.strings.removeSuffix ".git" pkg.src.gitRepoUrl;
        position = lib.last (lib.splitString "nixpkgs/" pkg.meta.position);
      })
      ""
      pkgs;

in
packages
```
Added the `meta.homepage` attribute for the 378 out of 382 packages caught.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512901
base-commit: 7f865aee5bc310a233eb4dc1da7e5c27dac98953
