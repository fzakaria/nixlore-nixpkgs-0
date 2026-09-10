From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] or1k-newlib: 0-unstable-2018-11-05 -> 4.5.0-20250328
Date: Thu, 10 Sep 2026 19:14:44 +0000
Message-ID: <561976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561976
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'or1k-newlib' was pinned to an untagged 2018 commit of 'openrisc/newlib', had
no maintainer, and its 'meta' only contained the homepage.

Update it to the upstream 'or1k-4.5.0-20250328' tag, move it to 'pkgs/by-name',
fill in the missing metadata, and adopt the package.

The newer libgloss tree also needs 'texinfo' to build 'libgloss/doc/porting.info',
without it the build fails with 'makeinfo: command not found'. The regular
'newlib' package already has 'texinfo' for the same reason.

I used 'gpl2Plus' for the license, matching 'pkgs/by-name/ne/newlib'. The source
tree contains the same five COPYING files.

The newlib snapshot also includes the \_\_OR1K\_MULTICORE\_\_ compilation fix.

### Testing

- 'nix-build -A pkgsCross.or1k.stdenv.cc' succeeds on x86_64-linux, and the
  resulting compiler links against 'or1k-newlib-or1k-elf-4.5.0-20250328'
- Compiled a small printf program with or1k-elf-gcc -O2, and again with
  '-mboard=or1ksim', both produce ELF 32-bit MSB executable, OpenRISC 1000
- '_newlib_version.h' reports version 4.5.0
- 'nixfmt --check' is clean

'pkgsCross.or1k' is included in the 'embedded' cross jobset in
'pkgs/top-level/release-cross.nix', so Hydra covers the package.

cc @samueldr

## Things done

- Built on platform:

  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:

  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at 'passthru.tests'.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran 'nixpkgs-review' on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in './result/bin/'.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561976
base-commit: bd9326274b99a087d554057e76312fe93be8bfbb
