From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Mon, 16 Feb 2026 21:15:56 +0000
Message-ID: <491160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__curPos` is a Nix language builtin that returns `{ file, line, column }` for the source location where it appears. Most Nix users never encounter it. It's obscure and its presence in nixpkgs was almost always a workaround for something else.

The main culprit was `lib.recursiveUpdate`. When you use `recursiveUpdate` to merge attrsets, the result is a dynamically constructed attrset that loses source position metadata. Nix's `builtins.unsafeGetAttrPos` (which `mkDerivation` uses internally to figure out where a package was defined, powering `nix edit` and error messages) returns `null` for these dynamic attrsets. So package authors reached for `pos = __curPos` to manually re-inject the position that `recursiveUpdate` destroyed.

The fix is straightforward: replace `recursiveUpdate` with the `//` merge operator (which preserves source positions) plus explicit merging of nested attrsets like `meta` and `passthru`. This is what the `beats`, `hadoop`, and `openra_2019` changes do.

The remaining uses fell into a few other categories:

- **Corretto** had a stale `pos = __curPos` left over from when OpenJDK set `pos` explicitly; that was removed during OpenJDK's deduplication into `generic.nix`, making Corretto's workaround unnecessary.
- **nix-builder-vm** used `overrideAttrs` on a `writeShellScriptBin` output, which preserved `writeTextFile`'s explicit `pos` and prevented `mkDerivation`'s fallback from ever running. Rewriting to use `writeTextFile` directly eliminated both `overrideAttrs` and `__curPos`.
- **Wine and mir** used `__curPos.file` in update scripts to locate their own `.nix` file for `sed -i`. Other update scripts just hardcode the path (they already assume running from the nixpkgs root), so these were replaced with hardcoded paths.
- **NixOS modules** (`all-tests.nix`, `modular-services.nix`, `nixos-containers.nix`, `portable/test.nix`) used `__curPos` to set `_file` on inline module attrsets. Most NixOS modules don't do this — the module system has its own fallback. Where possible, we extracted the inline module to its own file (so `_file` is set automatically); where the closure dependencies made extraction impractical, we just dropped the `_file` line.

After this PR, the only remaining `__curPos` uses are 17 occurrences in 3 files under `lib/tests/modules/`. Here, I feel they're genuinely the right tool, since they're testing that the module system correctly tracks source positions and laziness.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491160
base-commit: dadf0ec5a2e8594dac4cad32839a6a24c33ef994
