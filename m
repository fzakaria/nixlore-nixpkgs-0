From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.pyfaidx: 0.9.0.3 -> 0.9.0.4; python3Packages.cnvkit: 0.9.12 -> 0.9.13
Date: Wed, 06 May 2026 21:12:03 +0000
Message-ID: <517438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517438
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #516381

**python3Packages.pyfaidx**
https://github.com/mdshw5/pyfaidx/releases/tag/v0.9.0.4

The files that were tested (`Anomala_cuprea_entomopoxvirus.faa.gz`, `genes.fasta`, `genes.fasta.lower` and `issue_141.fasta`) are not in the repo anymore and must be downloaded via a script (require network access).

We can either:
- Disable the tests
- Add them to Nixpkgs, but I'm not a fan of adding 183Ki just for tests.
- Add the main one (`genes.fasta`, 47Ki) and skip the tests for the others (4 tests)

I went for the first one, but I'm open to other opinions.

**python3Packages.cnvkit**
Removed the old (now merged) patch
A new fetchpatch was required for another more recent patch fixing a testing issue
Opened https://github.com/etal/cnvkit/pull/1048 upstream regarding `pyparsing` dependency relaxation (our version is `>3.3.0`)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517438
base-commit: 49527453febe254463c7f1d2a43c3e17d681a954
