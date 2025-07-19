From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libunwind: fix dangling symlink errors
Date: Sat, 19 Jul 2025 15:42:15 +0000
Message-ID: <426695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426695
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Windows ucrt for aarch64 crossPkgs fail building because of the dangling
symlinks this code introduces

`nix build "nixpkgs#pkgsCross.ucrtAarch64.stdenv.cc"` fails with the error
```
libunwind-aarch64-w64-mingw32> ERROR: noBrokenSymlinks: the symlink /nix/store/da98flhxpxlhbx435bairwr65kkss8bs-libunwind-aarch64-w64-mingw32-19.1.7/lib/libgcc_s.so points to a missing target: /nix/store/da98flhxpxlhbx435bairwr65kkss8bs-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind.so
libunwind-aarch64-w64-mingw32> ERROR: noBrokenSymlinks: the symlink /nix/store/da98flhxpxlhbx435bairwr65kkss8bs-libunwind-aarch64-w64-mingw32-19.1.7/lib/libgcc_s.so.1 points to a missing target: /nix/store/da98flhxpxlhbx435bairwr65kkss8bs-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind.so
libunwind-aarch64-w64-mingw32> ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```
This fixes it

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/426695
base-commit: 301923ef11bb9d22f0089d809692ea7ed798d82c
