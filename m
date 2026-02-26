From: "singron" <singron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tlaplus-toolbox: fix crash when opening file dialog
Date: Thu, 26 Feb 2026 21:33:33 +0000
Message-ID: <494491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494491
X-GitHub-Login: singron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is re-applying the fix from https://github.com/NixOS/nixpkgs/pull/129042, which I think was accidentally partially reverted in https://github.com/NixOS/nixpkgs/pull/441183.

In particular, the application can't find gsettings schemas to open the file dialog and prints this error message:

    No GSettings schemas are installed on the system

The search paths for these schemas is normally set up by gappsWrapperArgsHook in a preFixupPhase, but this package creates the wrapper in the installPhase, so gappsWrapperArgs isn't fully initialized yet. I believe this hook normally runs after install so the glib postInstall hook can also detect schemas in $out, but this package doesn't have any.

It's sufficient to just call gappsWrapperArgsHook and not call fixupPhase like in the original PR. gappsWrapperArgsHook is one of the preFixupPhases, not part of preFixup, so calling fixupPhase won't run it.

@svalaskevicius
@kyehn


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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/494491
base-commit: 8cf7deedb6b996928ea2c2ab3728fa074078812c
