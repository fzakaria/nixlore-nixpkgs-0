From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autosubst2: use justStaticExecutables
Date: Fri, 06 Nov 2026 13:46:38 +0000
Message-ID: <584024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584024
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dynamic linking kept ghc and all the haskell libraries in the closure. wrapped it in justStaticExecutables, so closure goes from 3.3 GiB to 74 MiB. most of the diff is reindenting, it's 7 lines without whitespace. callPackage is there because justStaticExecutables doesn't evaluate on a bare mkDerivation.

tested on x86_64-linux: ran it on all 18 example signatures in the repo, with -p Coq and -p UCoq, against the current build. all 36 runs match: 30 output files are byte-identical, the other 6 are combinations it doesn't support and print the same message. 27 of the 30 compile with coq 8.20. the other 3 fail the same way on the current build since the files are identical: two need header_extensible.v, which doesn't compile on 8.20, and fol_param UCoq has an illegal application error.

not tested on darwin. justStaticExecutables turns a leftover ghc reference into a build failure, and that's been a problem on aarch64-darwin before, so it'd be good if someone with a mac could check.

`nixpkgs-review` on x86_64-linux: autosubst2 builds.

Parts of this were done with AI assistance (Claude Code), including the testing. I reviewed all of the changes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584024
base-commit: 1b2f02d71ddf907621523fb4bd34c2780fdeff57
