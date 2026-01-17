From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freerdp: 3.20.0 -> 3.20.2
Date: Sat, 17 Jan 2026 12:40:06 +0000
Message-ID: <481013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481013
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2026-22851
* CVE-2026-22852
* CVE-2026-22853
* CVE-2026-22854
* CVE-2026-22855
* CVE-2026-22856
* CVE-2026-22857
* CVE-2026-22858
* CVE-2026-22859

Fixes #481006
Fixes #481005

Changes:
https://www.freerdp.com/2026/01/14/3_20_1-release
https://www.freerdp.com/2026/01/14/3_20_2-release

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481013`
Commit: `5f5f4c6a7c9dfdff26f1c237224aa1ad6e8e2380`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- brutespray
- medusa
- medusa.man

  :white_check_mark: 25 packages built:

- budgie-control-center
- budgie-control-center.debug
- crowbar
- crowbar.dist
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- phosh
- phosh-mobile-settings
- remmina
- weston
- x11docker
- xwayland-run
- xwayland-run.man

---

Error logs: `aarch64-linux`

medusa
<pre>  442 |   pResponseCallback = response_callback;
      |                     ^
ssh.c:398:6: note: &#x27;response_callback&#x27; declared here
  398 | void response_callback(const char* name, int name_len, const char* instruction, int instruction_len, int num_prompts, const LIBSSH2_USERAUTH_KBDINT_PROMPT* prompts, LIBSSH2_USERAUTH_KBDINT_RESPONSE* responses, void **abstract)
      |      ^~~~~~~~~~~~~~~~~
ssh.c:495:11: error: passing argument 4 of &#x27;libssh2_userauth_keyboard_interactive_ex&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  495 |       if (libssh2_userauth_keyboard_interactive(session, szLogin, pResponseCallback) )
      |           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |           |
      |           void (*)(void)
/nix/store/6j229civb2i7421ckla3zns5h77z14cd-libssh2-1.11.1-dev/include/libssh2.h:798:42: note: expected &#x27;void (*)(const char *, int,  const char *, int,  int,  const LIBSSH2_USERAUTH_KBDINT_PROMPT *, LIBSSH2_USERAUTH_KBDINT_RESPONSE *, void **)&#x27; but argument is of type &#x27;void (*)(void)&#x27;
  798 |                                          LIBSSH2_USERAUTH_KBDINT_RESPONSE_FUNC
      |                                          ^
make[3]: *** [Makefile:781: ssh.o] Error 1
make[3]: Leaving directory &#x27;/build/source/src/modsrc&#x27;
make[2]: *** [Makefile:418: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:446: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:344: all] Error 2</pre>

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481013
base-commit: 61412055423a205df43e19eb72b0039ac49c1f9c
