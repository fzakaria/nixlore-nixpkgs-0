From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdm: fix build with gcc15
Date: Fri, 26 Sep 2025 16:31:03 +0000
Message-ID: <446392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446392
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream MR:
https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/273

Fixes build failure with gcc15:
```
FAILED: [code=1] common/libgdmcommon.a.p/gdm-settings-utils.c.o
In file included from ../common/gdm-settings-utils.c:38:
../common/gdm-settings-utils.h:47:77: error: expected ';', ',' or ')' before 'bool'
   47 |                                                                 gboolean   *bool);
      |                                                                             ^~~~
../common/gdm-settings-utils.c:290:50: error: expected ';', ',' or ')' before 'bool'
  290 |                                      gboolean   *bool)
      |                                                  ^~~~
...
FAILED: [code=1] common/libgdmcommon.a.p/gdm-settings-direct.c.o
In file included from ../common/gdm-settings-direct.c:38:
../common/gdm-settings-utils.h:47:77: error: expected ';', ',' or ')' before 'bool'
   47 |                                                                 gboolean   *bool);
      |                                                                             ^~~~
../common/gdm-settings-direct.c: In function 'gdm_settings_direct_get_boolean':
../common/gdm-settings-direct.c:159:15: error: implicit declaration of function
'gdm_settings_parse_value_as_boolean'; did you mean
'gdm_settings_parse_value_as_double'? [-Wimplicit-function-declaration]
  159 |         ret = gdm_settings_parse_value_as_boolean  (str, value);
      |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |               gdm_settings_parse_value_as_double
```
---

Tested build with:
```bash
nix-build --expr 'with import ./. {}; gdm.override { stdenv = gcc15Stdenv; }'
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
GitHub: https://github.com/NixOS/nixpkgs/pull/446392
base-commit: 6a80b293e7acc5c78a0a82752e221fe646a98b4e
