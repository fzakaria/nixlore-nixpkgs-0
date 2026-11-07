From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] paxtest: 0.9.15 -> 0.10.0
Date: Sat, 07 Nov 2026 05:57:58 +0000
Message-ID: <584293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584293
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates paxtest to 0.10.0, which also fixes the build failure on hydra:
- x86_64-linux: https://hydra.nixos.org/build/349506896/log
- aarch64-linux: https://hydra.nixos.org/build/349506896/log
```
file rettofunc2x does not have a PT_PAX_FLAGS program header, try conversion
make: *** [Makefile.psm:238: rettofunc2x] Error 1
```
Release post: https://grsecurity.net/paxtest_release
Changelog: https://github.com/opensrcsec/paxtest/blob/paxtest-0.10.0/ChangeLog

Changes:
- Switch to `fetchFromGitHub`, upstream moved to https://github.com/opensrcsec/paxtest
- Drop `paxctl` and `PAXBIN`, 0.10.0 sets the flags with `contrib/setpaxflags` which tolerates failures
- Add `which`, `setpaxflags` needs it to find `chpax`
- Build from `src` (`-C src`), the makefile moved there
- Add a `postPatch` for a bug in upstream's `src/Makefile.psm`, the `chmod` of the `../paxtest` symlink points to `../../paxtest`, which only works when the source dir is called `paxtest`, so it breaks in the nix build dir, proposed upstream in https://github.com/opensrcsec/paxtest/pull/1
- Second commit updates `meta`: license `gpl2Only` -> `gpl2Plus` (readme and sources say "version 2 or later"), add `homepage` and `changelog`, description from the readme, add myself as maintainer

## Things done
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584293
base-commit: 8c9f07d4500241b16264519a35a5b02d78e86bfc
