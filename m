From: "gffranco" <gffranco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.desktop-entry-lib: 3.1 -> 5.0
Date: Thu, 26 Nov 2026 00:02:31 +0000
Message-ID: <593350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593350
X-GitHub-Login: gffranco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Aleksanaa (gearlever maintainer) since this is to fix an issue with GearLever nixpkgs requirement drift.

## Why:

- `desktop-entry-lib` 2.3–4.0 serialises `StartupWMClass` as a second
  `TryExec=` line in `get_text()`. Upstream fixed this in 4.1.
- Gear Lever rebuilds `Exec` from the `TryExec` it reads back. Any AppImage
  whose desktop file sets `StartupWMClass` therefore gets a launcher pointing
  at a bare command and drops out of Gear Lever's list.
- Gear Lever upstream pins `desktop-entry-lib == 5.0`; nixpkgs ships 3.1.
- Gear Lever is the only consumer of `desktop-entry-lib` in nixpkgs.

## Notes

- 5.0 still provides everything Gear Lever calls: `DesktopEntry.from_file`,
  `write_file`, `get_text`, `Name.default_text`, `TryExec`, `Exec`, `Icon`,
  `Actions`, and `CustomKeys`. It writes `StartupWMClass=` correctly.
- pytest 9 has subtests built in; nixpkgs removed `pytest-subtests` as an
  error alias. 5.0's tests still import `pytest_subtests`, so the package
  patches the four affected test modules to use `pytest.Subtests`.
- Added `pyfakefs`, `jeepney`, and `pytest-cov` to `nativeCheckInputs`.
  `pytest-cov` is required because 5.0's `pyproject.toml` sets `--cov` in
  `addopts`.
- `pytestFlags = [ "--capture=no" "--no-cov" ]` works around a
  pyfakefs/pytest capture conflict and a coverage SQLite error on Python 3.14.

## Testing

- `nix-build -A python3Packages.desktop-entry-lib`: tests pass
  (44 passed, 52 subtests passed).
- `nix-build -A gearlever -o result-gearlever`: builds successfully.
- `nixpkgs-review rev HEAD`: 3 packages built — `gearlever`,
  `python313Packages.desktop-entry-lib`, and
  `python314Packages.desktop-entry-lib`.

## Upstream references

- **desktop-entry-lib 4.1 release note (the fix):**
  https://codeberg.org/JakobDev/desktop-entry-lib/releases/tag/4.1
- **Gear Lever `requirements.txt` pinning 5.0:**
  https://github.com/mijorus/gearlever/blob/4.6.2/requirements.txt#L5
- **Gear Lever `python3-requirements.json` pinning 5.0:**
  https://github.com/mijorus/gearlever/blob/4.6.2/python3-requirements.json#L86


## AI Policy Disclaimer

 AI assistance: I used OpenCode (DeepSeek-V4.1-Flash-1017) to prepare this change. I reviewed the diff, ran the builds/tests, and verified the result.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593350
base-commit: 18e9bc704d344bf0b763b1c92ee45420c53a12e4
