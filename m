From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] foomatic-db: update / foomatic-db*: strictDeps
Date: Fri, 14 Aug 2026 13:41:00 +0000
Message-ID: <552653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552653
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*   fix cross-compilation issues by rebalancing `buildInputs` and `nativeBuildInputs`, and enable `strictDeps`
*   enable `__strucutredAttrs` (required adaption of `ppdFileCommands` environment variable)
*   update `foomatic-db` (only [one new commit](https://github.com/OpenPrinting/foomatic-db/commit/a8bdf5fbe1f736afabd188cbcacb95f459492e3f), **update** and [another one](https://github.com/OpenPrinting/foomatic-db/commit/b197a2bfbfb1a383cc557ede9d60f9f72a2f68e7))

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].  (*none*)
  - [ ] [Package tests] at `passthru.tests`.  (*none*)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.  (*none*)
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.  (*none*)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

More, tested on `x86_64-linux`:

- [x] `foomatic-db{,-nonfree,-ppds{,-withNonfreeDb}}` build
- [x] `pkgsCross.aarch64-multiplatform.foomatic-db{,-nonfree}` build
- [ ] `pkgsCross.aarch64-multiplatform.foomatic-db-ppds{,-withNonfreeDb}` fail to build, because the dependency `psutils` fails to build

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `c47cb6dd5654ab4b72218e08742c02d52d758327`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- foomatic-db
- foomatic-db-engine
- foomatic-db-nonfree
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- ptouch-driver

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552653
base-commit: 5c0900a607ef8a0621d4580e38794dc83f83e0ab
