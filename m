From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tmux: 3.7c -> 3.8; python3Packages.libtmux: 0.61.0 -> 0.62.0
Date: Mon, 12 Oct 2026 00:38:21 +0000
Message-ID: <573028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573028
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #573003. That PR's tmux bump is carried over with @jmbaur's authorship. Instead of disabling the libtmux tests that fail with tmux 3.8, this updates libtmux and backports the upstream fixes so its whole test suite runs.

- **tmux 3.7c → 3.8** ([changelog](https://github.com/tmux/tmux/raw/3.8/CHANGES)). 3.8 changes some user-facing defaults (`mouse` is now on, new default colour themes, `display-panes -b` removed), so this adds a release note.
- **python3Packages.libtmux 0.61.0 → 0.62.0** ([changelog](https://github.com/tmux-python/libtmux/blob/v0.62.0/CHANGES)). 0.62.0 has no tmux 3.8 fixes, so three commits from tmux-python/libtmux#758 are backported as patches:
  - decode the new tmux 3.8 hooks: `Hooks` itself breaks on 3.8's `show-hooks` output, so this is a library fix, not only a test fix;
  - run the display-popup tests through a terminal client, since control-mode clients no longer execute popup commands;
  - account for borders in floating pane geometry.
- **tmuxp**: relax the `libtmux~=0.61.0` pin. The PyPI sdist has no tests, so I ran tmuxp's upstream v1.74.0 test suite separately. It gives the same results (738 passed, the same 11 sandbox-only failures) against libtmux 0.62.0 with tmux 3.8 as against master's libtmux 0.61.0 with tmux 3.7c.

Commits are ordered so each one builds: libtmux 0.62.0 with the patches passes on both tmux 3.7c (1061 passed, 23 skipped) and 3.8 (1083 passed, 1 skipped).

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
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

I used Claude Code (Claude Opus 5.5) to help write the libtmux backport, the commits and this description. I reviewed all of it, and the results above come from builds and test runs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573028
base-commit: 2f35024137dc7c9c247d12f073790c65daaf85f7
