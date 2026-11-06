From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] root: 6.40.04 -> 6.42.00
Date: Fri, 06 Nov 2026 14:40:46 +0000
Message-ID: <584038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584038
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Draft PR until ROOT 6.42 is released**

FYI @veprbl

Changes required by the new release series:

* ROOT 6.42 is based on LLVM 22. Update clang-root to the corresponding tag of the ROOT fork of LLVM, and dropping the LLVM_LINK_LLVM_DYLIB patch thanks to https://github.com/root-project/root/commit/4de3462b8ded3b2d7ad2aae7ecff292002e2f095.

* JSROOT, openui5, and mathjax are no longer bundled in the ROOT sources. Like Clad, they are downloaded as an archive at build time.

* As of https://github.com/root-project/root/commit/c34962099b338423f1e1f39809d61cdd332c476a, the Darwin std modulemap is generated from the libc++ of the compiler instead of the one in the SDK now, which was the reason for disabling runtime_cxxmodules on Darwin. Drop that workaround.

Cleanups that are made possible by the update or were overdue:

* Drop the preConfigure workarounds. ROOT only uses the bundled third-party sources when the corresponding builtin_* option is enabled explicitly, and a missing system package is a configure error, so removing them did not protect against anything anymore. The compiledata.sh shebang and the lcgpackages substitution are not needed anymore either, thanks to https://github.com/root-project/root/commit/1b6d33beb8261075bf9b8cd78b0a022e029e12e4.

* Drop the MACOSX_DEPLOYMENT_TARGET override. It was added for ROOT 6.26, whose bundled clang 9 rejected macOS deployment targets with a major version other than 10.

* Remove the -Dsqlite=OFF and -Dfitsio=OFF flags that date back to the first Darwin build in 2016, so that the defaults of ROOT apply, and add the corresponding dependencies. Use civetweb from nixpkgs.

* Fix the license (ROOT is LGPL 2.1 or later), add mainProgram and changelog, and drop the unused writeText input.

* For clang-root, fetch the tarball from GitHub instead of cloning, remove the duplicated C_INCLUDE_DIRS flag and the unneeded git and pkg-config inputs, move python3 to nativeBuildInputs, add meta, and use finalAttrs.

* Link the Python package from passthru.tests and add ROOT.RDF to its import checks.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584038
base-commit: 0f83dd8e3fe7c80210e6ae98de8fd893ee039d2f
