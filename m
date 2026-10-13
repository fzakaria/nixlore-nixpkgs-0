From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sqlite: set soname to libsqlite3.so.0
Date: Tue, 13 Oct 2026 11:23:12 +0000
Message-ID: <573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573565
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first time contributing something significant (in the sense that it is low in the dependencies tree) like this, so I'm not sure if I am doing it right. In particular:

- Should I target `master` or maybe some branch for things that would cause a rebuild of a lot of other packages?
- Would such a thing require release notes? (That is of course if such a change is even welcome.)

---

Since sqlite 3.48.0, the default build of sqlite with autosetup does not set the soname of the runtime library, so linkers record `libsqlite3.so`, without a version. In Nix, this works fine, but outside Nix, `libsqlite3.so` tends to be shipped only by development packages of sqlite. For instance, on Debian, `libsqlite3-0` only ships the `.so.0` variant, and it is `libsqlite3-dev`, which production machines would usually not have, that ships the `.so` symbolic link.

The code of sqlite contains various references to this mechanism, as it seems to have sparked quite a lot of discussions in the past, eg.:

- https://sqlite.org/src/forumpost/5a3b44f510df8ded
- https://github.com/sqlite/sqlite/blob/4226522153ecdf8a18c9498e0f12cee469398965/autosetup/sqlite-config.tcl#L356-L363
- https://github.com/sqlite/sqlite/blob/4226522153ecdf8a18c9498e0f12cee469398965/autosetup/sqlite-config.tcl#L901-L904

The last link, in particular, quotes:

> Enabling soname breaks linking for the --dynlink-tools feature, and this project has no direct use for soname, so default to none. Package maintainers, on the other hand, like to have an soname.

As the package maintainers this quote refers to, I believe we would like to have a proper soname indeed, and this commit is what adds it back. We add it only to ELF targets to avoid situations where configure aborts because the linker cannot set it, eg. on Darwin.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573565
base-commit: e6b2a4f222b1424dc2c6ee9ef7056e860ab4c4ca
