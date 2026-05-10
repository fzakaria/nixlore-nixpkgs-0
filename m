From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plover: provide `wrapPloverExes` and `withPlugins`
Date: Sun, 10 May 2026 19:56:05 +0000
Message-ID: <518828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518828
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR provides a build helper `python3Packages.plover.wrapPloverExes` which exposes only Plover executables from a Python environment package containing Plover and plugins.
This allows clean installation of Plover with plugins while preserving the flexibility of `python3`'s `packageOverrides` package set extensibility.
```nix
{ python3 }:
let
  python3Overridden = python3.override {
    packageOverrides =
      final: previous:
      {
        plover = final.plover_5;
        plover-lapwing-aio = previous.plover-lapwing-aio.overrideAttrs { };
      };
  };
in
python3Overridden.pkgs.plover.wrapPloverExes (
  python3Overridden.withPackages (ps: with ps; [
    plover
    plover-lapwing-aio
  ])
)
```
This PR also provides `plover.withPlugins` for users who don't need custom overriding:
```nix
plover.withPlugins (ps: with ps; [ plover-lapwing-aio ])
```
> [!NOTE]
> The `plover.withPlugins` is independent to the main `plover` package and depends only on `python3` injected via a separate `callPackage` call.
> Overriding applied to the main package won't get propagated to the `withPlugins`-constructed package.
> In case downstream users need custom overriding, override the `python3` argument of `<plover-with-plugins>.override`.

Closes #89341

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/518828
base-commit: eeedd0f66ca320520c56074715947bd4df605010
