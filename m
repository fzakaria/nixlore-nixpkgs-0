From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ppp: fix build with gcc15
Date: Sat, 27 Sep 2025 12:32:20 +0000
Message-ID: <446631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446631
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream PR:
https://www.github.com/ppp-project/ppp/pull/548

Fixes build failure with gcc15:
```
pppdump.c:81:9: error: too many arguments to function 'dumplog'; expected 0, have 1
   81 |         dumplog(stdin);
      |         ^~~~~~~ ~~~~~
pppdump.c:45:6: note: declared here
   45 | void dumplog();
      |      ^~~~~~~
pppdump.c:90:17: error: too many arguments to function 'dumpppp'; expected 0, have 1
   90 |                 dumpppp(f);
      |                 ^~~~~~~ ~
pppdump.c:46:6: note: declared here
   46 | void dumpppp();
      |      ^~~~~~~
pppdump.c:92:17: error: too many arguments to function 'dumplog'; expected 0, have 1
   92 |                 dumplog(f);
      |                 ^~~~~~~ ~
pppdump.c:45:6: note: declared here
   45 | void dumplog();
      |      ^~~~~~~
pppdump.c: In function 'dumplog':
pppdump.c:102:1: error: number of arguments doesn't match prototype
  102 | {
      | ^
pppdump.c:45:6: error: prototype declaration
   45 | void dumplog();
      |      ^~~~~~~
pppdump.c:175:13: error: too many arguments to function 'show_time'; expected 0, have 2
  175 |             show_time(f, c);
      |             ^~~~~~~~~ ~
pppdump.c:47:6: note: declared here
   47 | void show_time();
      |      ^~~~~~~~~
pppdump.c: In function 'dumpppp':
pppdump.c:246:1: error: number of arguments doesn't match prototype
  246 | {
      | ^
pppdump.c:46:6: error: prototype declaration
   46 | void dumpppp();
      |      ^~~~~~~
pppdump.c:369:13: error: too many arguments to function 'show_time'; expected 0, have 2
  369 |             show_time(f, c);
      |             ^~~~~~~~~ ~
pppdump.c:47:6: note: declared here
   47 | void show_time();
      |      ^~~~~~~~~
pppdump.c: In function 'show_time':
pppdump.c:381:1: error: number of arguments doesn't match prototype
  381 | {
      | ^
pppdump.c:47:6: error: prototype declaration
   47 | void show_time();
      |      ^~~~~~~~~
```
---

Tested build with:
```bash
nix-build --expr 'with import ./. {}; ppp.override { stdenv = gcc15Stdenv; }'
```
Part of fixes for gcc15 update:
https://github.com/NixOS/nixpkgs/pull/440456

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446631
base-commit: cd57a7125df4fc594f1e295920141994848c98f7
