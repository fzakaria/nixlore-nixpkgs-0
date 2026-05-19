From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] tfenv: fix darwin `ggrep` lookup and writable config dir
Date: Tue, 19 May 2026 09:10:48 +0000
Message-ID: <521878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521878
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Fixes

- Darwin: `lib/helpers.sh::check_dependencies` prefers `ggrep` when present. The wrapper only shipped `grep`, so users on PATHs without Homebrew's `grep` formula hit inconsistent failures. Now symlinks `${gnugrep}/bin/grep` to a private `bin-extra/ggrep` on the wrapped PATH (no `$out/bin` pollution).
- `tfenv install` writes to `$TFENV_ROOT/versions`, which resolved to the read-only nix store. Wrapper now defaults `TFENV_CONFIG_DIR` to `${XDG_DATA_HOME:-$HOME/.local/share}/tfenv` if unset. Upstream already honors `TFENV_CONFIG_DIR` for state.
- Adds `findutils` to the wrapper PATH; `tfenv use`, `tfenv-list`, and `tfenv-version-name.sh` shell out to `\find`, which is missing from `coreutils` and breaks on clean Nix-only PATHs (both platforms).

## Polish

- Hoist `lib.makeBinPath` into a `let` binding, alphabetize inputs.
- Add `passthru.tests.version` so the wrapper is exercised on refresh.

## Verified

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521878
base-commit: 781f6839007e2c2a8a741c05d7e7ce7818fa097c
