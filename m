From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xcur2png: fix build with gcc15
Date: Thu, 18 Dec 2025 09:56:48 +0000
Message-ID: <471944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471944
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change `malloc` declaration in `malloc.diff` patch from `void *malloc()` to `void *malloc(size_t __size)`

PR for that patch is still unmerged upstream:
https://www.github.com/eworm-de/xcur2png/pull/3

Fixes build failure with gcc15:
```
xcur2png.c:41:7: error: conflicting types for 'malloc';
have 'void *(void)'
   41 | void *malloc ();
      |       ^~~~~~
In file included from xcur2png.c:26:
/nix/store/i1qha7him4faq593wwl1zmhg2pc6lz98-glibc-2.40-66-dev/include/stdlib.h:672:14:
note: previous declaration of 'malloc' with type 'void *(long unsigned int)'
  672 | extern void *malloc (size_t __size) __THROW __attribute_malloc__
      |              ^~~~~~
xcur2png.c: In function 'rpl_malloc':
xcur2png.c:50:10: error: too many arguments to function 'malloc';
expected 0, have 1
   50 |   return malloc (n);
      |          ^~~~~~  ~
xcur2png.c:41:7: note: declared here
   41 | void *malloc ();
      |       ^~~~~~
xcur2png.c: In function 'makeConfPath':
xcur2png.c:246:11: error: too many arguments to function 'malloc';
expected 0, have 1
  246 |     ret = malloc ((strlen (rawname) + 6) * sizeof (char)); /* rawname + ".conf\0" */
      |           ^~~~~~  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
---

Tested build with:
```bash
nix-build -A pkgsCross.aarch64-multiplatform.xcur2png
nix-build -A pkgsCross.riscv64.xcur2png
```
(examples from #343074 that added this patch)

Part of fixes for gcc15 update:
https://github.com/NixOS/nixpkgs/pull/440456

Fixes build failure of `xcur2png` on current `staging-next`: https://github.com/NixOS/nixpkgs/pull/471587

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
GitHub: https://github.com/NixOS/nixpkgs/pull/471944
base-commit: 7a656d7c52dc21acb87c157554c4ce9e2aede65f
