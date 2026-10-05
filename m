From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libraw: meta additions (specify CPE identifier, pkgConfigModules and changelog)
Date: Mon, 05 Oct 2026 11:23:21 +0000
Message-ID: <570475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570475
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of my usual refactoring these days:
- specify and test meta.pkgConfigModules
- specify CPE
- specify meta.changelog

Based on current master/staging merge base which does not include #542495, but since this PR doesn't change the build there is no difference except the added pkg-config test. I've locally cherry-picked 26381a2f21e565e93ae8c93297f9f76e3fb07b24 and `libraw.tests.pkg-config` still works fine with that commit.

Example invocation for the CPE identifier:
```shell
$ nix-instantiate --raw --eval -A libraw.meta.identifiers.cpe
cpe:2.3:a:libraw:libraw:0.22.1:*:*:*:*:*:*:*
```
NIST NVD CPE entry: https://nvd.nist.gov/products/cpe/detail/D10ABAF3-0228-4BB7-9FA9-6F85CED24D92
search-vulns.com link: https://search-vulns.com/?query=cpe%3A2.3%3Aa%3Alibraw%3Alibraw%3A0.22.1%3A*%3A*%3A*%3A*%3A*%3A*%3A*&is-good-product-id=false

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570475
base-commit: 3083577807ab374ec345b338b319349da443e68d
