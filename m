From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.libtmux: 0.62.0 -> 0.70.0; tmuxp: drop libtmux version relax
Date: Tue, 01 Dec 2026 17:10:36 +0000
Message-ID: <596184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596184
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update python3Packages.libtmux from 0.62.0 to 0.70.0, and remove the libtmux `pythonRelaxDeps` from tmuxp. tmuxp 1.84.0 requires `libtmux~=0.70.0`.

Changelog: https://github.com/tmux-python/libtmux/blob/v0.70.0/CHANGES

- The four tmux 3.8 backport patches are removed. 0.63.0 has the tmux 3.8 fixes (tmux-python/libtmux#825).
- `tests/test_session.py` runs `exec /bin/cat`, which the sandbox does not have; `postPatch` changes it to `exec cat`.
- `tests/test_docs_capabilities.py` is disabled. It needs sphinx and the `docs._ext` extension.

API breaks between 0.62 and 0.70 (see CHANGES): Python 3.11 and tmux 3.3a minimum, literal `#` in names unless wrapped in `Format(...)`, `TmuxObjectDoesNotExist` for closed objects, empty fields read as `""`, and `with Server()` no longer kills the server. I checked the in-tree consumers (arsenal, presenterm-export, tmuxPlugins.tmux-window-name); they do not use the changed calls, and they build.

Tests: libtmux 1704 passed, 1 skipped. `tmuxp --version` prints `tmuxp 1.84.0, libtmux 0.70.0`. `tmuxp load` of a 2-window, 3-pane workspace on a separate tmux socket works.

Not for backport as is: release-26.11 has tmuxp 1.76.0, which requires `libtmux~=0.62.0`.

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the update, the tests, and drafted this description. The commit has an `Assisted-by:` trailer.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596184
base-commit: 5fbc9af3e076edcee4c6817cac3e255ac6c6a534
