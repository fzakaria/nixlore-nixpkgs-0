From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnat{,13,14,15,16}Packages: 25.0.0 -> 26.0.0, fix build
Date: Mon, 18 May 2026 12:16:52 +0000
Message-ID: <521558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521558
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A general project to update the various gnat packages and fix their build. Also hopefully bump the default gnat version to match the default gcc version. Draft because there's still things to fix, including:
- [x] `gnat15Packages.gnatprove` doesn't build right now. This is a regression, but I'm not sure why. Need to investigate.
  - My current hypothesis is a mismatch between the gprbuild and gpr2 versions, but I'm still investigating
  - We need to use gpr2 v25 to build the fsf-15 branch, as the API changed
  - And we need gnatcoll 25 because of a mismatch of hashes between gpr2 and gnatcoll
- [x] `gnat` fails building on `x86_64-darwin` without the apple xcode command line tools installed. (see #522847)
  - This is because the precompiled gnat binaries we use set default sysroots that I can't seem to override
  - That, and the assembler doesn't support `--sysroot` overrides.
  - Need to figure out how to properly wrap the precompiled binary to make it find all the libraries.
- [x] upstream alire project provides prebuilt gnat13 and 14 binaries for aarch64-linux, but not gnat15. (see #522847)
  - Might be possible to download these and use them to bootstrap gnat on aarch64-linux
  - Testing shows that it has the same problem as `x86_64-darwin` right now, so need to fix that before testing can be done

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521558
base-commit: 2ca7882b70c99695f89d033870976d2880363674
