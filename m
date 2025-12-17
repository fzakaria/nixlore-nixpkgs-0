From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtkwave: 3.3.121 -> 3.3.125
Date: Wed, 17 Dec 2025 19:59:00 +0000
Message-ID: <471784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471784
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version includes fix for build errors with gcc15:
https://www.github.com/gtkwave/gtkwave/pull/406
https://github.com/gtkwave/gtkwave/commit/b8ff75c9aeed8b5f9190e3f61a6e84d07bc3f10f

Fixes build failure with gcc15:
```
menu.c:7725:56: error: initialization of 'void (*)(void)'
from incompatible pointer type 'void (*)(void *, guint,  GtkWidget *)'
{aka 'void (*)(void *, unsigned int,  struct _GtkWidget *)'} [-Wincompatible-pointer-types]
 7725 |     WAVE_GTKIFE("/File/Open New Window", "<Control>N", menu_new_viewer, WV_MENU_FONV, "<Item>"),
      |                                                        ^~~~~~~~~~~~~~~
gtk23compat.h:55:37: note: in definition of macro 'WAVE_GTKIFE'
   55 | #define WAVE_GTKIFE(a,b,c,d,e) {a,b,c,d,e,NULL}
      |                                     ^
menu.c:7725:56: note: (near initialization for 'menu_items[0].callback')
 7725 |     WAVE_GTKIFE("/File/Open New Window", "<Control>N", menu_new_viewer, WV_MENU_FONV, "<Item>"),
      |                                                        ^~~~~~~~~~~~~~~
gtk23compat.h:55:37: note: in definition of macro 'WAVE_GTKIFE'
   55 | #define WAVE_GTKIFE(a,b,c,d,e) {a,b,c,d,e,NULL}
      |                                     ^
menu.c:3610:1: note: 'menu_new_viewer' declared here
 3610 | menu_new_viewer(gpointer null_data, guint callback_action, GtkWidget *widget)
      | ^~~~~~~~~~~~~~~
...
menu.c:7726:53: error: initialization of 'void (*)(void)'
from incompatible pointer type 'void (*)(void *, guint,  GtkWidget *)'
{aka 'void (*)(void *, unsigned int,  struct _GtkWidget *)'} [-Wincompatible-pointer-types]
 7726 |     WAVE_GTKIFE("/File/Open New Tab", "<Control>T", menu_new_viewer_tab, WV_MENU_FONVT, "<Item>"),
      |                                                     ^~~~~~~~~~~~~~~~~~~
...
menu.c:7727:63: error: initialization of 'void (*)(void)'
from incompatible pointer type 'void (*)(void *, guint,  GtkWidget *)'
{aka 'void (*)(void *, unsigned int,  struct _GtkWidget *)'} [-Wincompatible-pointer-types]
 7727 |     WAVE_GTKIFE("/File/Reload Waveform", "<Shift><Control>R", menu_reload_waveform, WV_MENU_FRW, "<Item>"),
      |                                                               ^~~~~~~~~~~~~~~~~~~~
...
```
---

Part of fixes for gcc15 update:
https://github.com/NixOS/nixpkgs/pull/440456

Fixes build failure of `gtkwave` on current `staging-next`: https://github.com/NixOS/nixpkgs/pull/471587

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
GitHub: https://github.com/NixOS/nixpkgs/pull/471784
base-commit: 704c236d0a9a838d90c963adf1e9ee61652ae82f
