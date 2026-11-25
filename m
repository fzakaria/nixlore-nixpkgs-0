From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zstd: clean up outputs, simplify
Date: Wed, 25 Nov 2026 13:54:16 +0000
Message-ID: <593076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593076
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow-up to https://github.com/NixOS/nixpkgs/pull/592575. a series of largely-subjective changes that make this derivation easier to understand, in my view.

- let splicing handle taking cmakeMinimal from pkgsBuildHost
- sometimes include buildContrib even when build != host by conditioning on canExecute
- let cmakeFlags use the much more standard list-of-cmakeBool's instead of cooking up a new construct that prefixes ZSTD_ and whatnot. arguably the most subjective change here, but imo is much more *familiar* and makes it much more clear what is going on.
- let stdenv handle disabling doCheck if build can't execute host, i.e. set to true
- fix patching the paths in zstdless, which hasn't used zstdcat in years
- move pzstd into $bin instead of $out, where it was incorrectly being installed before
- move the html manual into a $doc output where applicable
- check versions, just to make sure binaries are being patched correctly
- specify the license using the correct combinators
- some other small & subjective style changes

happy to drop any of these changes, but personally i think these are all improvements to the overall legibility while being more correct.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (+ `pkgsStatic` + `pkgsCross.aarch64-multiplatform`)
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/593076
base-commit: 1f89fdd22c08e8a6d7a502739a9968151d4e1aef
