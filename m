From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] _7zz: fix static Linux build
Date: Sat, 03 Oct 2026 02:00:50 +0000
Message-ID: <569640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569640
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static Linux stdenvs inject `-static` into linker flags, while `_7zz` also builds Format7zF as a shared library with `-shared`. With GCC 16 this makes the linker select `crtbeginT.o` and fail with a relocation error against `__TMC_END__`.

Skip building and installing Format7zF only for static Linux targets. The standalone `7zz` executable remains available, while non-static targets continue to provide `7z.so`. The `lib` output is intentionally retained for interface stability, but is empty on static Linux.

Validation:
- reproduced the stock x86_64 musl-static failure with GCC 16
- built `pkgsCross.musl64.pkgsStatic._7zz` from scratch
- cross-built `pkgsCross.aarch64-multiplatform-musl.pkgsStatic._7zz`
- verified both executables are static ELF files with no dynamic section or `/nix/store` references
- passed the x86_64 static `passthru.tests.version` test
- passed a `.7z` create/extract round-trip smoke test
- passed the standalone-binaries x86_64 artifact validation
- verified the native Linux derivation is unchanged and still installs `7z.so`
- ran targeted `nixpkgs-review --pkgs pkgsStatic -p _7zz` successfully

Automation disclosure: TraeCode (GPT-5) assisted with diagnosis, implementation, validation, and drafting this pull request. The changes and generated text were reviewed before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569640
base-commit: 86b713c6f31378300e43d6e07455f1a5dcd43ed1
