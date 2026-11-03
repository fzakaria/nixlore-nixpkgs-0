From: "mocchii2" <mocchii2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] separan, separan-gw: init at 1.1.2
Date: Tue, 03 Nov 2026 04:03:19 +0000
Message-ID: <582537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582537
X-GitHub-Login: mocchii2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds two new packages for the [Separan](https://github.com/mocchii2/Separan) programming language (Apache-2.0):

- `separan` — native C core CLI runtime (init at 1.1.2)
- `separan-gw` — FastCGI / stdio / Unix+TCP socket gateway worker for the same runtime (init at 1.1.2)

Both build from the upstream source release tarball (plain C11 + Makefile, no dependencies beyond libm), and each package builds only its own binary via `buildFlags`. `--version` output is verified in `installCheckPhase`.

Also adds myself (upstream author) to the maintainer list.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Note: submitted from a non-Nix environment, so I could not run a local build; relying on CI / ofborg for build verification. Happy to iterate on any review feedback.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582537
base-commit: 726becdefa58c7fa73e8ed6d2bec27401dbad574
