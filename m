From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Fri, 27 Mar 2026 14:26:53 +0000
Message-ID: <504118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- supercedes: https://github.com/NixOS/nixpkgs/pull/311463

The database is not downloaded as part of the package build.

Users **must** download the database separately by themselves using the `--db_dir` parameter. If they do not use this parameter, and just install it with `metaphlan --install` then it will fail because it tries to download it into `/nix/store` which is read-only.

There is a commit https://github.com/NixOS/nixpkgs/pull/311463/changes/45dec256b8079efff621623cfabc4b3838a6d6b0 that downloads the database, but I frankly do not think it's a good idea to include 50GB of database together with the package. Also because it's possible to download different versions of the database for different purposes.

Pinging @Pandapip1 for feedback.

The package will build successfully once https://github.com/NixOS/nixpkgs/pull/504016, https://github.com/NixOS/nixpkgs/pull/503688, https://github.com/NixOS/nixpkgs/pull/503851 are merged.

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

edit: bowtie2db --> db_dir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504118
base-commit: 42b6c9dcfc912918101d29cd6d327d780aa008a7
