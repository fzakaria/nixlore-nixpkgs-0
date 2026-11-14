From: "kdchaires" <kdchaires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openonload: Fix build -Wno-error=unused-but-set-variable
Date: Sat, 14 Nov 2026 14:23:50 +0000
Message-ID: <588197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588197
X-GitHub-Login: kdchaires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


openonload failed to compile because newer versions of the compiler issued `unused but variable-set` warnings in upstream sources and the build treats warnings as errors (`-Werror`).

This PR adds `-Wno-error=unused-but-set-variable` to `NIX_CFLAGS_COMPILE` So the warning no longer breaks the build.

Made during #ZurichZHF

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588197
base-commit: 3e168f8abe63d4575695c145c12db899a21a1970
