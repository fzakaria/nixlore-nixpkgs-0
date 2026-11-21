From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fsuae-launcher: 3.1.70 -> 3.2.35
Date: Sat, 21 Nov 2026 20:06:54 +0000
Message-ID: <591446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591446
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update fsuae-launcher from 3.1.70 to 3.2.35. `fsuae` itself is already at 3.2.35 on master, so this brings the launcher in line with it.

Changelog: https://github.com/FrodeSolheim/fs-uae-launcher/releases/tag/v3.2.35

Closes #440934

- Switch from Qt5/PyQt5 to Qt6/PyQt6 (`kdePackages.wrapQtAppsHook`, `pyqt6`)
- Add `pyopengl`
- Fetch the source with fetchFromGitHub (tag v3.2.35) instead of fetchurl from fs-uae.net

Tested on x86_64-linux: the launcher starts and emulation works.

Note: `fsuae` 3.2.35 currently fails to build on master (GCC 16.2.0) with
`reference to 'numbers' is ambiguous` in `src/statusline.cpp`. This is
unrelated to this change. I tested the launcher against `fsuae` 3.2.35
from 26.05 (built with GCC 15.3.0), which is the same version as on master:
```
nix-build -E 'with import ./. {}; fsuae-launcher.override { fsuae = (import <nixpkgs> {}).fsuae; }'
```
AI disclosure: fixes to two errors in my initial version and the text of
this description were prepared with the help of Claude (Sonnet 5.5). I
reviewed and tested the result myself.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591446
base-commit: 750ca7ab04c7d67ef5c652df970f937aefb81df1
