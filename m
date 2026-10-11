From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wine: use makeBinaryWrapper, so bin/wine stays an ELF file
Date: Sun, 11 Oct 2026 10:35:40 +0000
Message-ID: <572765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572765
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #338367.

wine's `*Full` variants (`gstreamerSupport`) move `bin/wine` to `bin/.wine` and put a makeWrapper script in its place. In a 64-bit prefix, winetricks detects the WoW64 style by comparing the architecture in the ELF headers of `wine` and `wineserver`. The script has no such header, so with `wineWow64Packages.full` every winetricks verb fails before it runs (`Unknown file arch`, `WoW64 type could not be detected`).

As @thunze [suggested in the issue](https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-6084406702), this builds that wrapper with makeBinaryWrapper instead, with the same flags. The wrapper is then an ELF file itself, and winetricks detects the WoW64 style again without any change to winetricks.

This also covers what #431117 by @bendlas set out to do. In [my review there](https://github.com/NixOS/nixpkgs/pull/431117#pullrequestreview-5359457942) I suggested a winetricks-side fix (pointing `WINE_BIN` at `.wine` at run time). Fixing the wrapper removes the cause instead. It assumes no system-wide wine, as @booxter's review there asks, and winetricks' own derivation stays unchanged: wine appears only in its new `passthru.tests`.

The second commit adds `winetricks.tests.wow64-minimal` and `winetricks.tests.wow64-full` (x86_64-linux only). Each runs `winetricks win7` in a fresh 64-bit prefix inside the build sandbox, then checks that winetricks detected the new WoW64 style and that `CurrentBuild` became 7601. A fresh wine 11 prefix already reports Windows 10, hence `win7`.

Checked locally on x86_64-linux, on base 6adce641b5:
- Both tests pass, with `wineWow64Packages.full` and `.minimal` built locally from this branch.
- The same tests against the base's `wineWow64Packages`: `wow64-full` fails with `Unknown file arch` and `WoW64 type could not be detected`, and `wow64-minimal` passes.
- In the new `wineWow64Packages.full`, `bin/wine` is an x86_64 ELF. `makeBinaryWrapper.extractCmd` shows it runs `bin/.wine` with the same three flags the script had: `--inherit-argv0`, `--set WINELOADER` and `--prefix GST_PLUGIN_SYSTEM_PATH_1_0`. `winecfg -v win7` through the `winecfg -> wine` link still works: wine picks the tool from `argv[0]`, which `--inherit-argv0` passes on.
- The 32-bit `winePackages.full` (the default `wine`) by emulation only: the cached package with just `bin/wine` replaced by a wrapper from `pkgsi686Linux.makeBinaryWrapper`, with the same flags. That wrapper is an i386 ELF, and `winecfg -v win7` and `winetricks win7` work through it in a 32-bit prefix.
- `nix-build ci -A fmt.check` passes.

Every wine variant rebuilds, because `makeBinaryWrapper` replaces `makeWrapper` in `nativeBuildInputs`; only the `*Full` variants call it. Not built: the other `*Full` variants (`stagingFull`, the 32-bit `winePackages.full` beyond the emulation above, and so on). Not tested: darwin and the GUI. I did not run nixpkgs-review, since it would rebuild every wine variant.

I offered to maintain winetricks in #568434. It touches winetricks' `meta`, and the two merge without conflicts.

Disclosure: written, tested and drafted with help from Claude Code (Claude Opus 5.5).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572765
base-commit: ec675977f237965d004b993848d4840ecc618054
