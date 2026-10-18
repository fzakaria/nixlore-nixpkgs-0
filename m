From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: fix python makeWrapperArgs with __structuredAttrs
Date: Sun, 18 Oct 2026 23:54:30 +0000
Message-ID: <575801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575801
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #571813, Python packages are built with `__structuredAttrs = true` by default, so `makeWrapperArgs` is passed to `wrapPythonPrograms` as a native bash array (`wrap.sh` takes the `declare -a` branch). Elements are no longer word-split or shell-expanded.

This breaks three patterns that worked with the old string path:

| Pattern | Effect |
|---|---|
| `"--prefix PATH : ${...}"` (several args in one string) | build fails: `makeWrapper doesn't understand the arg --prefix PATH : /nix/store/...` |
| `"\${gappsWrapperArgs[@]}"` / `"\${qtWrapperArgs[@]}"` as a list element | build fails: `makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}` |
| `"$out/..."`, `"$PYTHONPATH"`, `"$GI_TYPELIB_PATH"`, `"'python'"`, ... | **builds fine but is wrong at runtime**: the values end up literally in the wrapper |

Verified on master:
- beets' `bin/beet` contains `export GI_TYPELIB_PATH='$GI_TYPELIB_PATH'` and `export GST_PLUGIN_SYSTEM_PATH_1_0='$GST_PLUGIN_SYSTEM_PATH_1_0'`
- tauon's wrapper prefixes `PYTHONPATH` with a literal `'$out/share/tauon'`; maestral with `'$out/lib/python3.14/site-packages'`
- `gam version` fails with `export GAMCFGDIR="${XDG_CONFIG_HOME:-$HOME/.config}/gam": No such file or directory`
- rednotebook, pince and morphosis fail to build in fixupPhase

Fixes:
- split packed strings into one list element per argument
- `makeWrapperArgs+=("${gappsWrapperArgs[@]}")` (or `qtWrapperArgs`) in `preFixup`, the idiom already used by e.g. aw-qt
- `$out` → `placeholder "out"`; other build-time env vars → `makeWrapperArgs+=(...)` in `preFixup`
- remove shell quotes that are now literal (esphome, gam `--run`)
- fix the `makeWrapperArgs` example in the propagated-inputs warning in `mk-python-derivation.nix`

#574819 (beets) and #570341 (esphome) fixed the build failures, but they kept `"$GI_TYPELIB_PATH"` / `"$out/..."` as elements, so those values were still literal. This PR fixes those as well. better-adb-sync (#575273), alpaca (#576500), voicevox-engine (#576120), pywal16 (#578146), open-webui, mailman-web and lxd-image-server were fixed separately in the meantime.

Fixes #577587

Fixes #576478

Related: #205690

Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575801
base-commit: baa6930c38d6dbbafc19c7916bb8fe9ca4b80b7c
