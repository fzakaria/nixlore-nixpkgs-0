From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] go-mtpfs: 1.0.0 -> 1.0.1
Date: Mon, 09 Nov 2026 06:04:10 +0000
Message-ID: <585277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585277
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hanwen/go-mtpfs/compare/v1.0.0...v1.0.1 (upstream has no release notes): fixes an EBADF problem in the FUSE layer, uses MTP object handles as inode numbers, checks that directories are empty before rmdir, removes debug traces, runs gopls modernize, and bumps the Go version and dependencies.

Second commit: adds me as maintainer (the package had none).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. nix-build -A go-mtpfs on x86_64-linux (about 21 s, the package's own tests run: encoding tests); ran the binary: `go-mtpfs --help` prints its usage (flags -allow-other, -android, -debug, ...). No device attached, so no mount test.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. Result on x86_64-linux: 1 built, 0 failed (go-mtpfs).
  - [ ] Version check: not added, go-mtpfs has no --version flag (`-version` is rejected as an undefined flag) and --help does not print the version.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

This change was prepared with help from an AI assistant (Claude Code); I reviewed and tested it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/585277
base-commit: f8ff9897c56316226bbbb69542ddc50dc4eea63c
