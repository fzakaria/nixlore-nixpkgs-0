From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nemo: 6.6.4 -> 6.7.2, nemo-{emblems,fileroller,preview,python,seahorse}: 6.6.0 -> 6.7.0
Date: Wed, 10 Jun 2026 19:53:07 +0000
Message-ID: <530499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530499
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Nemo and the packaged Nemo extension set that is used by `nemo-with-extensions`.

Changes:
- `nemo`: 6.6.4 -> 6.7.2. Upstream tag `6.7.2-unstable` reports project version `6.7.2`.
- `nemo-emblems`: 6.6.0 -> 6.7.0.
- `nemo-fileroller`: 6.6.0 -> 6.7.0.
- `nemo-preview`: 6.6.0 -> 6.7.0.
- `nemo-python`: 6.6.0 -> 6.7.0.
- `nemo-seahorse`: 6.6.0 -> 6.7.0.

The extension packages above are sourced from `linuxmint/nemo-extensions`. Upstream tag `6.7.0-unstable` carries those subproject versions.

`nemo-with-extensions` has no independent version. It now resolves to `nemo-with-extensions-6.7.2` through `nemo.version`; this also switches its service-file substitution to `--replace-fail` so future upstream drift fails during the build instead of silently missing the replacement.

`nemo-fileroller` now patches `GNOMELOCALEDIR` in `meson.build` because the 6.7.0 source no longer has that token in `src/nemo-fileroller.c`.

`folder-color-switcher` is also part of the default `nemo-with-extensions` input set. It is unchanged because nixpkgs already pins upstream `HEAD` (`856f6f27dfa48ee1ac8d7ec40333e3f892458067`), version = `1.7.1`.

Upstream references:
- https://github.com/linuxmint/nemo/tree/6.7.2-unstable
- https://github.com/linuxmint/nemo-extensions/tree/6.7.0-unstable
- https://github.com/linuxmint/folder-color-switcher/commit/856f6f27dfa48ee1ac8d7ec40333e3f892458067

Validation (x86_64-linux):
- `nixfmt pkgs/by-name/ne/nemo/package.nix pkgs/by-name/ne/nemo-emblems/package.nix pkgs/by-name/ne/nemo-fileroller/package.nix pkgs/by-name/ne/nemo-python/package.nix pkgs/by-name/ne/nemo-preview/package.nix pkgs/by-name/ne/nemo-seahorse/package.nix pkgs/by-name/ne/nemo-with-extensions/package.nix`
- `git diff --check`
- `nix eval --impure --json --expr ...`
- `nix-build -A nemo -A nemo-with-extensions -A nemo-emblems -A nemo-fileroller -A nemo-python -A nemo-preview -A nemo-seahorse --no-out-link`
- `nix-build -A folder-color-switcher --no-out-link`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/530499
base-commit: 22d0bd3ea556e4fd548469b5ee4676dc39c3babf
