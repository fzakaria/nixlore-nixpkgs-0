From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pd-else: 1.0-rc13 -> 1.0-rc14
Date: Sat, 07 Nov 2026 03:15:10 +0000
Message-ID: <584257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584257
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `pd-else` from 1.0-rc13 to 1.0-rc14.

Changelog: https://github.com/porres/pd-else/releases/tag/v.1.0-rc14

This is the follow-up promised in #567538. With puredata 0.56, rc13 fails to build because `pdlua.c` calls `glist_findrtext`, which puredata renamed to `glist_getrtext`, so that PR marked `pd-else` as `broken`. rc14 fixes this upstream, so this drops the unconditional `broken = true` and restores the Darwin-only `broken` that was there before.

Also reworks `postFixup`:

- The old one ran `patchelf --set-interpreter ... --set-rpath ...` on every executable file in `$out`. The externals are shared objects with no interpreter, so `patchelf` failed on all of them (and on the patches and other non-ELF files that have the executable bit set) before it reached `--set-rpath`. It never changed anything for the externals, and it printed hundreds of `patchelf:` errors in the build log. The externals find their libraries through the RUNPATH set at link time, and I checked that all 332 of them resolve every `NEEDED` library with the same `ldd` results as before.
- The only files that really needed patching are the prebuilt `tkdnd` libraries bundled with ELSE. They need `libXcursor` (and `libXext` on aarch64) and were left unresolved. The new `postFixup` runs `autoPatchelf` on `$out/else/tkdnd` only, so the externals keep their RUNPATH (a global `autoPatchelf` replaces it and drops `$ORIGIN`, which breaks `else` finding `lua`). `libxcursor` and `libxext` are added as inputs.

Nothing else in nixpkgs depends on `pd-else`.

cc @magnetophon @pbsds, as suggested in #567538.

This PR was drafted with the assistance of Claude Code (claude-sonnet-5-5); the change was reviewed by me and the resulting package was built and smoke-tested before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (under QEMU/binfmt)
  - [ ] aarch64-darwin (still `broken` there, as before)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  (`nixpkgs-review rev HEAD` on x86_64-linux: 1 package built, `pd-else`.)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  (There are no binaries. On both architectures I loaded the `lua` and `else`
  externals in puredata 0.56, and `pdlua` and ELSE report their versions.
  The bundled `tkdnd` libraries now resolve `libXcursor`/`libX11`, plus
  `libXext` on aarch64.)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584257
base-commit: e83904700e12cbfbb0979d9f9a321873f9eda107
