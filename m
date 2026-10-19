From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] taskwarrior{2,3}: misc small changes
Date: Mon, 19 Oct 2026 12:10:33 +0000
Message-ID: <575978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575978
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Three~ Two changes here.  I've bundled them into a single PR since I think they should all be quick to review, but I'm happy to split them if anyone wants to go into more depth on any of them.

1.  ~Add libfaketime to the list of check-time inputs for taskwarrior3.  This is used for a test that is otherwise skipped.~ *Dropped per discussion*
2.  Use containers for the taskchampion-sync-server NixOS test.  This means the test now needs to be built on a system with the [uid-range feature](https://nix.dev/manual/nix/2.35/command-ref/conf-file.html#conf-system-features), however it no longer needs the kvm feature and runs significantly faster.  (Credit to @tfc for the excellent NixCon session that pointed me at this option!)
3.  Add myself as a maintainer for both taskwarrior2 and taskwarrior3.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran ~`nixpkgs-review`~ [`npb`](https://github.com/samestep/npb) on this PR.
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575978
base-commit: 232f4cb37ed1a420e47fa1ee6979ccdd2eda2134
