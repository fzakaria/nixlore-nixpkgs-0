From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] {rust-bindgen,rustPlatform.bindgenHook}: Reuse clangCompatibleConfig & explicitAbiValue from Clang cc-wrapper
Date: Fri, 23 Oct 2026 20:57:40 +0000
Message-ID: <578047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578047
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #473862.

Built on #577654, otherwise cross-compiling GCC is borked (needed for cross via clang).

For `ppc64-elfv1` and `ppc64-elfv2`, we use the triplets `powerpc64-unknown-linux-gnuabielfv1` and `powerpc64-unknown-linux-gnuabielfv2` respectively. Clang doesn't understand those `gnuabielfv*` suffixes, so in the `cc-wrapper` for Clang, we have a check if one of the triplets would be the compilation target, and inject `--target=powerpc64-unknown-linux-gnu -mabi=elfv{1,2}` into the flags passed to clang.

`rust-bindgen` is calling the unwrapped clang, so it needs to pass these flags as well, otherwise bindgen calls fail.

Fixes `flaca` on powerpc64-linux, `pkgsCross.ppc64-elfv1.flaca`, and with #493084 `pkgsCross.ppc64-elfv2.flaca`. Needed to eventually get `pkgsCross.ppc64-elfv{1,2}.mesa` working (IIRC, been awhile since I tried it).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  Everything I do is 100% Human :green_heart:, `#NoAI`
- Built on platform:
  - [x] x86_64-linux
    `pkgsCross.ppc64-elfv1.flaca`, `pkgsCross.ppc64-elfv2.flaca`
  - [ ] aarch64-linux
  - [x] powerpc64-linux
    `flaca` on ELFv1
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    `flaca` built natively on powerpc64-linux ELFv1, as well as `pkgsCross.ppc64-elfv1.flaca` and `pkgsCross.ppc64-elfv2.flaca` `nix-copy-closure`'d onto the machine
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578047
base-commit: ac245ae4f62ceed44a4ff4704d2cb24ba900c400
