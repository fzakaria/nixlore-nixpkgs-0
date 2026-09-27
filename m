From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dosbox-staging: 0.82.2 -> 0.83.1
Date: Sun, 27 Sep 2026 03:16:13 +0000
Message-ID: <567324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567324
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to [v0.83.0](https://github.com/dosbox-staging/dosbox-staging/releases/tag/v0.83.0).
Updated to hotfix [v0.83.1](https://github.com/dosbox-staging/dosbox-staging/releases/tag/v0.83.1).

Switched from meson and ninja to their new cmake build process.
Added newly required dependencies.
Also needed to manually move the resources folders.

~~It looks like they migrated from SDL2_net to asio for their IPX code. Apparently they tested it and it's supposed to work, but it immediately did not function when I tried testing ipxnet multiplayer functionality with Warcraft 1 (also tried with their official binaries). The ipxnet command also only works if dosbox-staging is launched with it enabled; no dynamically setting `ipx on`. 0.82.2 still works, of course.
I tested some games, and this version theoretically works, but I was also getting weird graphical glitches at some points that I'm not getting in the last version. I found these regressions after only a few minutes of testing, so I don't know if this update should be merged before any fixes in 0.83.1.~~

^ v0.83.1 should mostly fix this.

Fixes #567169.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567324
base-commit: 63531214add079b1341b6e4f2d341d076a3e2203
