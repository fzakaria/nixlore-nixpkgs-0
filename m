From: "arconyx" <arconyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lix: add clang for build machine to fix cross builds
Date: Mon, 07 Dec 2026 09:51:19 +0000
Message-ID: <598687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598687
X-GitHub-Login: arconyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #598256.

As of the meson 1.10 -> 1.12 version bump (003cd784470ca9593df86f72b407dc4ee4865fe2) lix cross compilation fails due to meson not detecting compilers for the build system. This fixes that by adding `buildPackages.clangStdenv.cc` to nativeBuildInputs when cross-compiling.

I've used this fix on a couple of aarch64 nixos systems, with no glaring issues.

### Implementation Notes
- Should we be making it conditional on the `isLLVMOnly` flag in addition to the host != build check?
- Added `buildPackages.clangStdenv.cc` to disallowedReferences out of an abundance of caution, given the other compilers already in there.
- `lixStatic` errors in the same place with or without this change, but with slightly different error messages. I'm inclined to ignore it because I don't think it makes the situation any worse but I could add a check to exclude static builds.
- `nixpkgs-review` shows a pile of failures for various thing in `lixPackageSets` but a quick scan of the build logs suggests they are independently broken during cross-compilation in an exciting pile of ways.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] x86_64-linux.pkgsCross.aarch64-multiplatform
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598687
base-commit: dddbb500632cd71d41f2464f665e80ee49f65629
