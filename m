From: "overby-me" <overby-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: re-export missing pure builtins in lib
Date: Fri, 23 Jan 2026 10:34:33 +0000
Message-ID: <483020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483020
X-GitHub-Login: overby-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to expose the last missing pure builtins considering @infinisil comments in https://github.com/NixOS/nixpkgs/issues/369215:

> hink would fit:
>
>     * `langVersion`, `nixVersion`, `nixPath`, `currentSystem`, `import`, `scopedImport`, `storeDir` (impure)
>
>     * `abort`/`throw`, `null`/`true`/`false`, `builtins` (effectively language features, accessible without `builtins.`)
>
>     * `toPath` (deprecated)
>
>     * `derivation`/`derivationStrict`, `fetchGit`/`fetchTarball`/... (complex behavior, probably doesn't fit into `lib`, confusable with `pkgs.fetch*`)
>
>     * `findFile` (bad name)
>
>     * (maybe others)

The flake functions have been added to a new `flakes` attribute set.

If we also want to add impure builtins, then those can be added in a new PR.

EDIT: I have also removed a non-existent `hasFile` function from https://github.com/NixOS/nixpkgs/pull/482743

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
GitHub: https://github.com/NixOS/nixpkgs/pull/483020
base-commit: a6f2518a272a75a6f392a6fd98ff6cf8aa454e69
