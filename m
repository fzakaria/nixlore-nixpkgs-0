From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: Recognise linux-gnuabielfv{1,2}
Date: Tue, 22 Jul 2025 16:23:17 +0000
Message-ID: <427495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427495
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ncurses has a list of GNU-ish targets](https://github.com/mirror/ncurses/blob/87c2c84cbd2332d6d94b12a1dcaf12ad1a51a938/aclocal.m4#L9991), for deciding which flags need to be set to get certain POSIX features. `linux-gnuabielfv{1,2}` fails to match that list, so certain defines don't get set.

This causes the build to fail for such targets, due to `wcwidth` being gated in the system headers behind an `_XOPEN_SOURCE` check:
```
In file included from ../ncurses/./base/lib_addch.c:37:
../ncurses/./base/lib_addch.c: In function 'waddch_literal':
../ncurses/curses.priv.h:1941:28: error: implicit declaration of function 'wcwidth' [-Wimplicit-function-declaration]
 1941 | #define _nc_wacs_width(ch) wcwidth(ch)
      |                            ^~~~~~~
../ncurses/curses.priv.h:1474:25: note: in definition of macro 'if_WIDEC'
 1474 | #define if_WIDEC(code)  code
      |                         ^~~~
../ncurses/./base/lib_addch.c:321:19: note: in expansion of macro '_nc_wacs_width'
  321 |         int len = _nc_wacs_width(CharOf(ch));
      |                   ^~~~~~~~~~~~~~
```
Fix this issue by adding the pattern `linux*gnuabielfv*` to the list.

This makes (cross-)compiling `ncurses` for `powerpc64-unknown-linux-gnuabielfv1` work.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (cross)
  - [x] powerpc64-linux (ELFv1, native & cross)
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427495
base-commit: 11152d28cf9282c5a8159cea3d1c84f380999f7d
