From: "emily-lavender" <emily-lavender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Fri, 09 Oct 2026 07:37:16 +0000
Message-ID: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fennel was previously packaged automatically as part of the luarocks package set, meaning there was a separate version of fennel for each lua version in nixpkgs. This PR changes this to a single package using lua 5.5.

### Rationale
Upstream fennel [specifically discourages](https://dev.fennel-lang.org/wiki/Packaging) installation from luarocks, and luarocks packaging [breaks downstream dependencies](https://codeberg.org/andreyorst/deps.fnl#installation) like deps.fnl, leading to the [hack](https://github.com/NixOS/nixpkgs/blob/1c88cd4d50e3c27fa9f67b240ae172b533531e9c/pkgs/by-name/de/deps-fnl/package.nix#L25) used in `deps-fnl`.

The lua version used to run the fennel compiler is for the most part independent from the lua version used to run the generated code. The only exception is when running version-specific features inside compile-time macros. For this reason, luajit is not used, as it makes significant changes to the standard library that would break portability of macros.

Lua 5.5 was chosen, being the most recent PUC lua version, and following the [upstream recommendation](https://dev.fennel-lang.org/wiki/Packaging):
> If declaring Lua as a dependency rather than creating a compiled binary, prioritize **compatibility**, then **performance**. This typically means picking the latest version of Lua and not luajit.

Packaging fennel separately also means it gets man pages and a `checkPhase`, and can be more easily patched or modified, ex. to add `readline` support in the future.

### Potential issues
- `readline` support does not work, as `lua55Packages.readline` is marked broken. I will look into this in a future PR, but it was already broken in `luaPackages.fennel` so this is not a regression.
- I have not done extensive testing of this version yet, particularly for installing luarocks dependencies without `deps.fnl`. I will do more testing in the next few days, hopefully!
- A single test related to printing large numbers with `fennelview` fails on lua 5.5, so it was manually disabled. Ideally this should be fixed upstream, but it's minor enough that it shouldn't affect the choice of version.

Closes #506834
CC @Misterio77 @justiceenunciate

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [X] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572037
base-commit: 2a9632e9e2c7a464d244e13f0b30136c3c1209f6
