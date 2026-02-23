From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] various: migrate from pcre to pcre2
Date: Mon, 23 Feb 2026 15:07:15 +0000
Message-ID: <493357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493357
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates multiple package update scripts across the codebase to use `pcre2` and `pcre2grep` instead of the older `pcre` and `pcregrep` utilities. This change ensures compatibility with newer systems and aligns with current best practices, as `pcre2` is the actively maintained version of the Perl Compatible Regular Expressions library.

**Migration from pcre/pcregrep to pcre2/pcre2grep:**

* Updated the shebang lines and package lists in update scripts across numerous package definitions (e.g., `mpg123`, `argyllcms`, `diffoscope`, `ethtool`, `gdb`, `mc`, `mpfr`, `mutt`, `poke`, `serd`, `sgt-puzzles`, `slang`, `sratom`, `valgrind`, `guile`, `xz`, and more) to use `pcre2` and `pcre2grep` instead of `pcre` and `pcregrep`.

* Replaced all instances of `pcregrep` with `pcre2grep` in the commands that extract the latest version numbers from upstream sources in the update scripts.

No other functional or logic changes were made—this is a straightforward dependency and tool migration.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/493357
base-commit: d3a4e93b79c969fa07313250cbde152e758b1c40
