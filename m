From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 20:40:23 +0000
Message-ID: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a Darwin Steam bootstrap package under the existing `steam` attr using Valve's public macOS client manifest and the versioned content-addressed archive it points to.

The Darwin payload now lives in `steam-unwrapped`, while `steam` remains the thin user-facing wrapper to match existing nixpkgs wrapped/unwrapped patterns. The PR also adds a Darwin-specific updater and keeps the package source pinned to versionable upstream URLs only.

I would especially appreciate feedback on whether this is the preferred nixpkgs structure for macOS Steam: `steam-unwrapped` as the bootstrap payload, and `steam` as the wrapper.

Validation performed locally:
- `nix fmt`
- `env NIXPKGS_ALLOW_UNFREE=1 nix build .#steam --impure -L`
- `env NIXPKGS_ALLOW_UNFREE=1 nix build .#steam-unwrapped --impure -L`
- `codesign -vv --verify /nix/store/9lli7dbjvy8133qwjblnjlmzh2zs4ggq-steam-unwrapped-6.1-1773426488/Applications/Steam.app`
- `file /nix/store/9lli7dbjvy8133qwjblnjlmzh2zs4ggq-steam-unwrapped-6.1-1773426488/Applications/Steam.app/Contents/MacOS/steam_osx`
- `./pkgs/by-name/st/steam-unwrapped/update-darwin.py`
- `ruff check pkgs/by-name/st/steam-unwrapped/update-darwin.py`
- `ty check pkgs/by-name/st/steam-unwrapped/update-darwin.py`

Closes: #411274
Closes: #272016

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499915
base-commit: f59e980846fe86cd831899cd032fdbd1d6054086
