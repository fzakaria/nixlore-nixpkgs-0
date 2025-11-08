From: "nofishleft" <nofishleft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iceshelf: update 0-unstable-2019-07-03 -> 0-unstable-2025-06-30
Date: Sat, 08 Nov 2025 11:50:46 +0000
Message-ID: <459723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459723
X-GitHub-Login: nofishleft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated iceshelf from 2019-07-03 to 2025-06-30
  - Version was written for python2, but was packaged with python3, and so it did not run at all. New version was updated to python3.
  - Fixes #459073
  - Diff https://github.com/mrworf/iceshelf/compare/26768dde3fc54fa412e523eb8f8552e866b4853b..5380c49e3f7f3df04b61a494b2d94db2f2c65e25
  - Breaking changes:
    - py2 -> py3
    - Glacier vault -> different providers (glacier, s3, scp, etc.)
      - https://github.com/mrworf/iceshelf/blob/5380c49e3f7f3df04b61a494b2d94db2f2c65e25/README.md?plain=1#L55
- Added par2cmdline dependency
  - Optional dependency, needed for parity feature of iceshelf, will run fine without par2cmdline, as long as parity is not enabled in config
  - par2 dependency listed here https://github.com/mrworf/iceshelf/blob/5380c49e3f7f3df04b61a494b2d94db2f2c65e25/README.md?plain=1#L8
  - Depends on command line version of par2, not libpar2 https://github.com/mrworf/iceshelf/blob/5380c49e3f7f3df04b61a494b2d94db2f2c65e25/modules/fileutils.py#L30
- Added boto3 dependency
  - Listed here: https://github.com/mrworf/iceshelf/blob/5380c49e3f7f3df04b61a494b2d94db2f2c65e25/requirements.txt#L3
  - Imported here: https://github.com/mrworf/iceshelf/blob/5380c49e3f7f3df04b61a494b2d94db2f2c65e25/iceshelf-retrieve#L18
- Exported/exposed iceshelf-retrieve executable
  - Intended for async retrievals from aws glacier vaults
- Exported/exposed iceshelf-inspect executable
  - Intended for inspecting/querying current backups/stored metadata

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/459723
base-commit: f9908540b1316ede61e4c50f9c92de33bff77837
