From: "kaichaosun" <kaichaosun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt6.wrapQtAppsHook: preset LANG to avoid bash 5.3 fixup-loop segfault on Darwin
Date: Thu, 16 Jul 2026 06:26:43 +0000
Message-ID: <542479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542479
X-GitHub-Login: kaichaosun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presets `LANG="${LANG:-C}"` in `wrapQtAppsHook` before its fixup loop, to work
around a bash 5.3 segfault on macOS (see #431934).

Downstream issue https://github.com/logos-co/logos-cpp-sdk/issues/101

`wrapQtAppsHook` (and its `wrapQtAppsNoGuiHook` variant) wraps output
executables via a `find … -executable -print0 | while read … isELF || isMachO`
loop. On some macOS versions (reproduced on macOS 14.5 / aarch64 with the bash
5.3 in current nixpkgs), bash segfaults when a **forked subshell** performs a
transient locale assignment with **no locale set** in the environment — exactly
what stdenv's `isELF`/`isMachO` do with `LANG=C read`, run inside that pipe's
subshell in the scrubbed nix builder env. The builder dies with exit 139:
```
> wrapping Qt applications in .../bin ...
>   Segmentation fault: 11     | while IFS= read -r -d '' file; do ...
error: builder failed with exit code 139
```
Any Qt derivation that installs an executable is affected. Minimal repro (any
bash 5.3, incl. 5.3p9):
```sh
<nix-bash-5.3>/bin/bash \
  -c 'echo x | while read l; do LANG=C true; echo ok; done'
# prints "ok" on a healthy setup; segfaults (exit 139) on the affected combo
```
Presetting `LANG` makes the transient `LANG=C` a no-op (no `setlocale`
transition from unset → C), which avoids the crash. The change is unconditional
and harmless elsewhere: `${LANG:-C}` leaves an already-set `LANG` untouched and
otherwise pins the POSIX default the fixup helpers already assume.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/542479
base-commit: 0b70dd4a2ccf6b04ffde6a2d1b4a72f2604b9025
