From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive.bin.core{,-big}: fix build with gcc15
Date: Tue, 02 Dec 2025 07:39:54 +0000
Message-ID: <467049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467049
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add `"CFLAGS=-std=gnu17"` to `configureFlags`

Fixes build failure with gcc15:
```
euptex0.c:13216:11: error: two or more data types in declaration specifiers
13216 |   boolean bool  ;
      |           ^~~~
euptex0.c:13216:3: warning: useless type name in empty declaration
13216 |   boolean bool  ;
      |   ^~~~~~~
euptex0.c:13370:12: error: expected identifier or '(' before '=' token
13370 |       bool = scankeyword ( 876 ) ;
      |            ^
euptex0.c:13372:17: error: expected identifier or '(' before ')' token
13372 |       if ( bool )
      |                 ^
euptex0.c:13372:12: error: declaration in the controlling expression
must have an initializer
13372 |       if ( bool )
      |            ^~~~
euptex0.c:13385:23: error: expected expression before 'bool'
13385 |       getmd5sum ( s , bool ) ;
      |                       ^~~~
```
---

Tested on top of gcc15 default from https://github.com/NixOS/nixpkgs/pull/440456
(have not figured out how to change `stdenv` to `gcc15Stdenv` otherwise)

Part of fixes for gcc15 update:
https://github.com/NixOS/nixpkgs/pull/440456

---

Upstream has commits with fixes, but first one does not apply and I assume more errors will come up after that:
https://github.com/TeX-Live/texlive-source/commit/1f193bcb73ae24a580bcbf5fad0ff097e477e242
https://github.com/TeX-Live/texlive-source/commit/c2ac1c5758a4c56e4386036d711fc7effa35a983
https://github.com/TeX-Live/texlive-source/commit/cc687b6c0ae8c6a4b566646282a7bc702d822e6d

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
GitHub: https://github.com/NixOS/nixpkgs/pull/467049
base-commit: 982b4c005eb2feea0ae636ff0d5bb7fbec856d75
