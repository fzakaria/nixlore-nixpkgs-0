From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bintools-wrapper: fix rpath handling with symlinks in the store
Date: Sat, 20 Dec 2025 09:46:45 +0000
Message-ID: <472652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472652
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When nix store path containing pattern `/.` (e.g., `/data/.nix/store`), bootstrapping failed.

To reproduce the issue:
```bash
# This works
sudo nix --store 'local?store=/data/gpfs01/wlin/nix/store&state=/data/gpfs01/wlin/nix/state&log=/data/gpfs01/wlin/nix/log' build github:NixOS/nixpkgs/b634edb1a4223649e85da5cdad3176cc9e379e0c#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.python3Minimal
# This does not work
sudo nix --store 'local?store=/data/gpfs01/wlin/.nix/store&state=/data/gpfs01/wlin/.nix/state&log=/data/gpfs01/wlin/.nix/log' build github:NixOS/nixpkgs/b634edb1a4223649e85da5cdad3176cc9e379e0c#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.python3Minimal
```
This issue is caused by the following steps:

1. When the nix store path contains `/.`, the binutils wrapper would try to canonicalize the path and follow the symlinks, which is not the case when nix store does not contain `/.` .
   https://github.com/NixOS/nixpkgs/blob/b634edb1a4223649e85da5cdad3176cc9e379e0c/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L205
2. `${bootstrap-stage0-glibc-bootstrapFiles}/lib` is a symlink to `${bootstrap-tools}/lib` . When nix store path contains `/.`, the symlink will be followed and `${bootstrap-tools}/lib` will be added to rpath.
   https://github.com/NixOS/nixpkgs/blob/b634edb1a4223649e85da5cdad3176cc9e379e0c/pkgs/stdenv/linux/default.nix#L279
3. This makes `python3Minimal` linked against `bootstrap-tools` instead of `bootstrap-stage0-glibc-bootstrapFiles`. However, it is not allowed (and should not) link against `bootstrap-tools`, and then the build fails.
   https://github.com/NixOS/nixpkgs/blob/b634edb1a4223649e85da5cdad3176cc9e379e0c/pkgs/development/interpreters/python/default.nix#L137

This pr fixed the issue, but also changed some behavior of the wrapper:

1. **Canonicalizing**: Before this pr, the path was only canonicalized if it matched `[/.][/.]`; now it is always canonicalized. This should not break anything.
2. **Following symlink**: Before this pr, whether the symlink was followed or not, depending on whether the path matched `[/.][/.]` or not, which will change between different store paths and even different packages. After this pr, the symlink already in the store will never be followed, and the symlink outside the store will always be followed, which is more deterministic. This might break something. I am still rebuilding my system and have not found any breakage currently.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/472652
base-commit: 13624ce975c50f9830579c0dce9ac066ca788a6c
