From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rcu: 5.1.0 -> 5.1.1
Date: Mon, 24 Aug 2026 11:04:02 +0000
Message-ID: <556039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556039
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update rcu from 5.1.0 to 5.1.1.

## Upstream changes

- Adds compatibility for newer versions of reMarkable tablet system software (in preparation for the 3.28 release)
- Improves speed for Markdown exports
- Resolves various other minor issues

Full release notes: https://www.davisr.me/projects/rcu/

## Packaging changes

This update includes three distinct patches to fix runtime crashes and warnings that arise from the modern nixpkgs environment (specifically Paramiko 5.x and Python 3.12+):

- **Replaced `Port-to-paramiko-4.x.patch` with `Port-to-paramiko-5.x.patch`:** The `rcu` source still vendors an old `transport.py` from `paramiko`. Since Nixpkgs recently bumped `paramiko` to 5.0.0, the package crashed on launch (`ImportError`). This updated patch strips out all GSSAPI support, DSS key support, SHA-1 key exchange algorithms (`KexGroup1`, `KexGroup14`, `KexGex`), and `py3compat` references; all of which were removed upstream in paramiko 4.x and 5.0.
- **Added `Fix-urllib-cafile.patch`:** Fixes the "Check for Updates" and "Fetch Compatibility" buttons, which previously failed silently. Python 3.10+ removed the `cafile` kwarg from `urllib.request.urlopen()`. This patch switches the implementation to use `ssl.create_default_context(cafile=...)`.
- **Added `Fix-Python-SyntaxWarnings.patch`:** Python 3.12+ emits `SyntaxWarning`s for invalid escape sequences (e.g. `\.`, `\*`), which will become hard `SyntaxError`s in future Python releases. This patch converts the offending regex strings across the codebase (e.g. `text_handler.py`, `rcu.py`, `document.py`) into raw strings (`r"..."`) for a perfectly clean launch.

Paramiko Changelog: https://www.paramiko.org/changelog.html
Python 3.12 Release Notes: https://docs.python.org/3/whatsnew/3.12.html#other-language-changes (and the github issue in question that implemented the changes - https://github.com/python/cpython/issues/98401)

https://github.com/user-attachments/assets/b3dd0c3d-3c42-431f-995c-fa993f12c866

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556039
base-commit: a85fa68917424bb39b04786b21386e854c7983b1
