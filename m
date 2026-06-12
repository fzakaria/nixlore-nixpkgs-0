From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] iperf{2,3}: migrate to by-name, use finalAttrs, strictDeps, and structuredAttrs
Date: Fri, 12 Jun 2026 16:27:02 +0000
Message-ID: <531077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531077
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `iperf2` and `iperf3` by moving their Nix expressions to a new directory structure and updates their derivation style to use structured attributes. It also updates some minor attributes for improved package consistency and correctness.

**Refactoring and directory restructuring:**
- Renamed `pkgs/tools/networking/iperf/2.nix` to `pkgs/by-name/ip/iperf2/package.nix` and `pkgs/tools/networking/iperf/3.nix` to `pkgs/by-name/ip/iperf3/package.nix` for better organization and discoverability. [[1]](diffhunk://#diff-d0638257ff8a1d217af33f01593d7e22e192daaf425042b9bf9132f1324b80c0R11-R13) [[2]](diffhunk://#diff-4af5fbfc7b7c4d08995345a822c34a6c48659803a3c3c3876e814b4d9bc33bc6L10-R18)

**Derivation improvements:**
- Migrated both `iperf2` and `iperf3` derivations to use the `finalAttrs` argument style and enabled `strictDeps` and `__structuredAttrs` for improved build reliability and attribute structure. [[1]](diffhunk://#diff-d0638257ff8a1d217af33f01593d7e22e192daaf425042b9bf9132f1324b80c0R11-R13) [[2]](diffhunk://#diff-4af5fbfc7b7c4d08995345a822c34a6c48659803a3c3c3876e814b4d9bc33bc6L10-R18) [[3]](diffhunk://#diff-4af5fbfc7b7c4d08995345a822c34a6c48659803a3c3c3876e814b4d9bc33bc6L50-R53)
- Updated the `src` URL in `iperf3` to use `finalAttrs.version` for consistency.
- Changed the patch attribute from `sha256` to `hash` in `iperf3` for Nixpkgs style consistency.

**Top-level package list updates:**
- Removed old references to `iperf2` and `iperf3` in `pkgs/top-level/all-packages.nix` since their definitions have moved.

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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/531077
base-commit: b92da2f2657ac53385da92d40c5f0b0d13640507
