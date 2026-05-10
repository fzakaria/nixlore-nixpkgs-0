From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] luaPackages.luarocks_bootstrap: configure luarocks so it can set LUA_LIBDIR
Date: Sun, 10 May 2026 22:54:59 +0000
Message-ID: <518874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518874
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luarocks/luarocks/blob/main/docs/creating_a_makefile_that_plays_nice_with_luarocks.md#creating-a-makefile-that-plays-nice-with-luarocks

It cannot set LUA_LIBDIR as it says that it should be able to.

This is because we are not providing the correct configureFlags https://github.com/luarocks/luarocks/blob/fc402072fca856f05e8ae09799cd6c2a2352dd17/configure#L131

I cannot figure out how to get it to set LUALIB either, but it says that LUALIB is not always provided, and there is no such configure flag, or makefile directive to include it in the bootstrap config like there is for LUA_LIBDIR https://github.com/luarocks/luarocks/blob/fc402072fca856f05e8ae09799cd6c2a2352dd17/GNUmakefile#L55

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518874
base-commit: 41e3cd9cdbe338fc70bae684db7385695c343c3d
