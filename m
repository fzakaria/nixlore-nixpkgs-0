From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] edbrowse: init at 3.8.15
Date: Sat, 28 Feb 2026 06:44:03 +0000
Message-ID: <495108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495108
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restores [edbrowse](https://edbrowse.org/), a command line editor, browser, and mail client, which was dropped in #408351.

The removal stated "Unmaintained browser in Nixpkgs for 3 years," but the upstream project has been actively developed throughout — the old nixpkgs package pointed to `CMB/edbrowse`, while development had silently moved to [edbrowse/edbrowse](https://github.com/edbrowse/edbrowse) under the original author Karl Dahlke. The previous maintainer CMB had been dealing with medical issues, and the transition was not widely noticed.

### Changes from the previously packaged v3.8.0

- **Source repo**: `CMB/edbrowse` → `edbrowse/edbrowse`
- **JS engine**: duktape + quickjs → quickjs-ng
- **Regex library**: pcre → pcre2
- **html-tidy**: no longer needed
- **Patches**: the old `0001-small-fixes.patch` (for hardcoded `gcc`/`g++` paths) is no longer needed — upstream fixed the makefile
- **ODBC**: always built (was optional via `withODBC`)
- **Update script**: added `passthru.updateScript` to prevent the package from going stale again

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- Nixpkgs Release Notes
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- NixOS Release Notes
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Module update) Added a release notes entry if the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/495108
base-commit: 80a2a42850c02e7b77bc8889b2f5ea261637c737
