From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crossmacro{,-daemon}, nixos/crossmacro: sync 0.9.7 packaging and canonical polkit IDs
Date: Sun, 22 Feb 2026 06:41:23 +0000
Message-ID: <492958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492958
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

• This PR syncs CrossMacro packaging with upstream `v0.9.7` and aligns NixOS module/polkit naming with the canonical namespace introduced between `0.9.6` and `0.9.7`.

  ## What changed

  - `pkgs/by-name/cr/crossmacro/package.nix`
    - update `src.hash` to current `v0.9.7` tarball hash
    - switch `projectFile` to Linux host entrypoint:
      `src/CrossMacro.UI.Linux/CrossMacro.UI.Linux.csproj`
  - `pkgs/by-name/cr/crossmacro/deps.json`
    - regenerate NuGet lockfile for the updated source/project graph
  - `pkgs/by-name/cr/crossmacro-daemon/package.nix`
    - update `src.hash`
    - install canonical policy file only:
      `io.github.alper_han.crossmacro.policy`
  - `pkgs/by-name/cr/crossmacro-daemon/deps.json`
    - regenerate NuGet lockfile
  - `nixos/modules/services/desktops/crossmacro.nix`
    - switch policy source path to canonical filename:
      `io.github.alper_han.crossmacro.policy`

  ## Why this is needed

  - Existing `0.9.7` packaging used an outdated source hash and pre-host-split UI project path.
  - Upstream `0.9.6 -> 0.9.7` moved policy/action naming from `org.crossmacro.*` to `io.github.alper_han.crossmacro.*`; nixpkgs now matches that canonical naming.

  ## Upstream references

  - Release: https://github.com/alper-han/CrossMacro/releases/tag/v0.9.7
  - Changelog diff: https://github.com/alper-han/CrossMacro/compare/v0.9.6...v0.9.7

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
GitHub: https://github.com/NixOS/nixpkgs/pull/492958
base-commit: 02bdf00ccdf1b232c9c80c2d3c4d86a13e21b396
