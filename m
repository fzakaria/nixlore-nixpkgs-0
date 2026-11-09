From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] linuxPackages.rtl88x2bu: unstable-2026-08-18 -> 0-unstable-2026-10-27, install via modules_install, use unstableGitUpdater
Date: Mon, 09 Nov 2026 09:06:41 +0000
Message-ID: <585321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585321
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `linuxPackages.rtl88x2bu`: unstable-2026-08-18 -> 0-unstable-2026-10-27, install via modules_install, use unstableGitUpdater

Fourteen variants of this driver are currently failing to build on [Hydra](https://hydra.nixos.org/eval/1831147?filter=rtl88x2bu&compare=1831139&full=#tabs-still-fail).

The update includes:
- Backport of `drvwrap` removal to older kernels, which is currently causing build failures.
- Removal of `strncpy` on Linux 7.2 and later, which is currently causing build failures.

These updates fix some (all?[^1]) of the failing builds.
[^1]: Building `xanmod` and `zen` kernels for all variants takes too long to test.

I have also updated the installation method of the kernel objects. The [upstream makefile](https://github.com/RinCat/RTL88x2BU-Linux-Driver/blob/465ae7cb522a382adc85ea5c31f228af8d172148/Makefile#L2475-L2476) does not use the Kbuild module_install so the kernel object files are not compressed or signed.

I have also updated the `updateScript` to use the `unstableGitUpdater` as this package should track the head of the master branch.

I have also updated the version number to be in-accordance with the contribution guidance.

Tracking:
- https://github.com/NixOS/nixpkgs/issues/584347
- https://github.com/NixOS/nixpkgs/issues/575192

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585321
base-commit: d4a9b807d93dfc3b3e9b6daa806c8d281c59f51d
