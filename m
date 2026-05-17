From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fastfetchMinimal: allow downstream overrides
Date: Sun, 17 May 2026 02:49:31 +0000
Message-ID: <521148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521148
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move `fastfetchMinimal` to `fastfetch.minimal` to avoid `callPackage` restriction.

Thanks to @Defelo for the idea.

Before
```
➜ nix eval --impure --expr 'let pkgs = import <nixpkgs> { }; in pkgs.fastfetchMinimal.override {waylandSupport = true;}'
       error: function 'anonymous lambda' called with unexpected argument 'waylandSupport'
       at /nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source/pkgs/by-name/fa/fastfetchMinimal/package.nix:1:1:
            1| { fastfetch }:
             | ^
            2| fastfetch.override {
```
After
```
➜ nix eval --impure --expr 'let pkgs = import ./. { }; in pkgs.fastfetchMinimal.override {waylandSupport = true;}'
evaluation warning: 'fastfetchMinimal' has been renamed to 'fastfetch.minimal'
«derivation /nix/store/jg6m8pgb2927hsgv8iy2fvcy3w6vdzl9-fastfetch-2.63.1.drv»
➜ nix eval --impure --expr 'let pkgs = import ./. { }; in pkgs.fastfetch.minimal.override {waylandSupport = true;}'
«derivation /nix/store/jg6m8pgb2927hsgv8iy2fvcy3w6vdzl9-fastfetch-2.63.1.drv»
```
The drv is unchanged.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/521148
base-commit: 040d4ddeb626feb77f9c432b3d51583a7cc53e5e
