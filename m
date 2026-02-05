From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 16:45:03 +0000
Message-ID: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes changes from and supersedes #482447 (separate PR for 9.2.197 so we can drop unicorn-angr).

There are a few things that still need to be addressed:
- pyxdia: Does not run on aarch64-darwin (using blink) due to incompatible page sizes (likely an issue with 16K page sizes on Apple Silicon). Also not thrilled about downloading xdia.exe instead of building it, but that would require getting icu to build with pkgsCross.mingwW64
- Some tests in angr test suite are OOM killed but the same ones don't consistently trigger this behavior
- I ran into issues running the tests in the cwd due to Python finding the "raw" version of angr as opposed to the version we just compiled. Changing directories fixes this issue, but I'm sure there has to be a better way

Nevertheless it builds and on preliminary inspection it works ok, so I think this is ready for a first pass review.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Closes #501379

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487341
base-commit: 287a35fdb8f9c3b8d01519fcb1528a4998917efd
