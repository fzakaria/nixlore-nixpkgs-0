From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Drop `resholve` to unblock Python 2.7 removal
Date: Thu, 30 Apr 2026 20:57:29 +0000
Message-ID: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context

Parent: #479927 (removing python2 leftovers). I used Claude to help me write this.

Python 2.7 became EOL in 2020 and still exists in nixpkgs. The remaining substantive blocker is `resholve`, a Python 2.7 application that depends on a vendored Python-2 build of the Oil/OSH parser (`oildev`). Everything else — `pip`, `setuptools`, `wheel`, `cpython/2.7`, the top-level `python2*` aliases — is plumbing that exists to keep `resholve` building.

#479927 explores **internalizing** `setuptools`/`buildPythonPackage` into `resholve` so `python2*` stops being publicly exposed. @abathur agrees with that direction; @Sigmanificient is working on it but is currently stuck.

This issue tracks the alternative: **drop `resholve` entirely**, migrating its consumers to `stdenv.mkDerivation` + `makeWrapper`. The two approaches are compatible — even if `resholve` ultimately stays for the hard tier, shrinking the consumer count from 20 → 3 makes the internalization work substantially smaller.

## Why drop rather than internalize

Internalizing keeps an EOL interpreter alive in-tree indefinitely. Upstream Oil is migrating to C++ via `mycpp`, not to Python 3 — there is no Python-3 `oildev` to migrate to, now or in the future. The current `oildev` is a fork of pre-C++-translation Oil source, frozen at `release/0.20.0` (Feb 2024) with a custom patch series in `abathur/nix-py-dev-oil`. `oils-for-unix` (the C++ build, already in nixpkgs) does not expose a programmatic parsing API, so reworking `resholve` to subprocess it is not viable today. Internalizing removes `python2*` from the public package set, but the cpython-2.7 derivation still has to be built and maintained as `resholve`'s private dep, and that cost lands on the Python team.

## Why `makeWrapper` and not `writeShellApplication`

The initial plan was `writeShellApplication` for script-only consumers. It's terser than `stdenv.mkDerivation` + `makeWrapper`, and the build-time `shellcheck` partially recovers the unresolvable-command validation that `resholve` was providing.

It doesn't work in practice for this migration. `writeShellApplication`'s `text` parameter must be a Nix string at evaluation time. To embed an upstream script fetched via `fetchFromGitHub`, you have to do `builtins.readFile (src + "/script")`, which forces the source derivation to be built during evaluation — that's Import From Derivation. Nixpkgs policy disallows IFD in package definitions because package-set evaluation must complete without running builds. IFD pauses evaluation to realize derivation outputs; since Nix evaluation is sequential, this makes whole-package-set evaluation impractically slow.

The IFD-free workaround is vendoring: commit a local copy of the script next to `package.nix` and use `text = builtins.readFile ./script.sh`. nixpkgs does this for hand-written helpers (`kanata`'s `update.sh`, `dokieli`'s `updateDeps.sh`, `edido`'s `edido.sh`). Vendoring an upstream script is materially different: it means committing to maintain a local copy that drifts from upstream over time. For a 50-line maintained script (wsl-vpnkit) it's a small cost; for a 400-line dead-upstream script (pdfmm) it's essentially zero; but as a default strategy for 20 packages it's not justifiable, and it introduces a divergence from upstream that the affected maintainers haven't asked for.

`stdenv.mkDerivation` + `makeWrapper` runs the upstream script unmodified through `wrapProgram` to set `PATH`, with `substituteInPlace` patching the few literal hardcoded paths that need it (shunit2's `/usr/bin/od`, mons's `command -p[v] xrandr` lookups). It has no IFD problem and doesn't require vendoring. The boilerplate is real but bounded, and it's the convention the rest of nixpkgs uses for `PATH`-wrapping at build time.

For some consumers `writeShellApplication` would have been particularly clean — wsl-vpnkit's script uses `${VMEXEC_PATH:-/app/wsl-vm}` patterns that map exactly to `runtimeEnv`, and pdfmm is a single upstream file. Even there, the vendoring requirement nullified the simplicity win. The decision is `makeWrapper` uniformly across the migration.

## Acknowledged: complex consumers

@SuperSandro2000 raised a real point in #479927 about `xdg-utils`/`xdg-open` (~1200 lines): for very complex scripts, resholve's symbol resolution and unresolvable-command-failing behavior is meaningfully stronger than `wrapProgram` setting `PATH`. The hard tier (`xdg-utils`, `pihole`, `arch-install-scripts`) needs per-package discussion, and it's plausible that one or two genuinely warrant keeping a resolver. The bulk of the migration is the trivial and moderate cases, where `wrapProgram` is adequate.

## Inventory

`grep -rln 'resholve\.\(mkDerivation\|writeScript\|writeScriptBin\|phraseSolution\)' pkgs --include='*.nix'` finds 20 consumers, all build-time only.

Trivial — single script, simple `inputs`:
- `locate-dominating-file`, `shunit2`, `dgoss`, `wgnord`, `pdfmm`, `pdf2odt`, `mons`

Moderate — multi-script or non-trivial `fix`/`keep`/`fake`/`execer`:
- `bats`, `lesspipe`, `git-ftp`, `aaxtomp3`, `unix-privesc-check`, `yadm`, `nix-direnv`, `msmtp` (scripts subset), `wsl-vpnkit`, `zxfer`

Hard — multi-file frameworks with deep substitution logic:
- `pihole`, `arch-install-scripts`, `xdg-utils`

## Progress

1. Trivial / unmaintained, `makeWrapper`:
	1. https://github.com/NixOS/nixpkgs/pull/515189
	2. https://github.com/NixOS/nixpkgs/pull/515197
	3. https://github.com/NixOS/nixpkgs/pull/515199
	4. https://github.com/NixOS/nixpkgs/pull/515200
	5. https://github.com/NixOS/nixpkgs/pull/515201
	6. https://github.com/NixOS/nixpkgs/pull/515203
2. Trivial / maintained, `makeWrapper`:
	1. https://github.com/NixOS/nixpkgs/pull/515213
	2. https://github.com/NixOS/nixpkgs/pull/515214
	3. https://github.com/NixOS/nixpkgs/pull/515215
	4. https://github.com/NixOS/nixpkgs/pull/515216
	5. https://github.com/NixOS/nixpkgs/pull/515217
3. Moderate (`bats`, `lesspipe`, `git-ftp`, `nix-direnv`, `msmtp`, `yadm`) — PRs to follow.
4. Hard (`pihole`, `arch-install-scripts`, `xdg-utils`)
5. Drop `resholve` itself once consumer count reaches zero.
6. Drop `python2`/`python27` under #479927.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515180
