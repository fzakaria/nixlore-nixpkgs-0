From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] perl, buildPerlPackage, perlPackages.JSON: fix canExecute cross builds
Date: Sat, 28 Nov 2026 18:28:38 +0000
Message-ID: <594667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594667
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes cross-compilation when `buildPlatform != hostPlatform` and `buildPlatform.canExecute hostPlatform` (e.g. `x86_64-linux` glibc -> `x86_64-unknown-linux-musl`):

- `perl` (`interpreter.nix`): With `canExecute`, `crossCompiling` is `false`, so `Cwd.pm`, `Config_heavy.pl`, and `CORE/config.h` end up referencing buildPlatform `coreutils` and pull build `glibc` into the runtime closure. Use host `coreutils` for `Cwd.pm` whenever `buildPlatform != hostPlatform`, and rewrite `buildPackages.coreutils` references in `postInstall`.
- `buildPerlPackage` (`generic/default.nix`): Using spliced `perl` in `nativeBuildInputs` runs the buildPlatform glibc `perl` for `Makefile.PL` and tests. This breaks XS modules (like `PadWalker`, `XML::LibXML`, `Module::Build`), which compile against build `CORE/perl.h` (`off64_t` errors) and fail to `dlopen()` host musl `.so` files. Switch `nativeBuildInputs` and `fullperl` to `perl.__spliced.hostTarget or perl` when `buildPlatform.canExecute hostPlatform`. Also fixes the root cause of #452642.
- `perlPackages.JSON` (`perl-packages.nix`): Check `!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform` instead, and keep `$ENV{PERL_JSON_BACKEND}` in the `preConfigure` substitution (defaulting to `"JSON::PP"`), which fixes `t/00_load_backport_pp.t`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/594667
base-commit: f1d8de6509278844f855fa0fcbded35e559bb1c5
