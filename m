From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libretro.uzem: init at 0-unstable-2026-04-20
Date: Mon, 20 Jul 2026 09:54:25 +0000
Message-ID: <543789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543789
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addition of the Uzem core for libretro to support emulating Uzebox in RetroArch.

## Packaging notes

- The source is the canonical `libretro/libretro-uzem` repository, pinned to its latest revision dated 2026-04-20.
- The core declares itself MIT-licensed in `uzem_libretro.info`, and the Uzem sources compiled by `Makefile.common` carry MIT license headers. The repository also contains GPL-2.0-or-later GDB server sources, but those files are not part of the libretro source list and the core is compiled with `NOGDB`.
- `GIT_VERSION` is supplied from the pinned revision so the upstream Makefile does not attempt to invoke Git in the isolated build environment.
- `mkLibretroCore` supplies the supported platforms and Libretro team ownership metadata and installs the resulting `uzem_libretro` shared library in RetroArch's core directory.
- On x86_64-linux, the packaged core was loaded in RetroArch with the official Uzebox repository's `tools/packrom/Test/arkanoid.uze`, ran for 180 frames, saved SRAM, unloaded cleanly, and exited successfully.
- `nixpkgs-review` was not completed and is intentionally left unchecked below.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

The package and this pull request description were prepared with assistance from OpenAI Codex (GPT-5) and reviewed through a successful x86_64-linux package build, formatting checks, and a RetroArch smoke test running the official Uzebox repository's `arkanoid.uze` for 180 frames.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/543789
base-commit: bac0e633198f0a59364cf28efb1f6debd1c21ac0
