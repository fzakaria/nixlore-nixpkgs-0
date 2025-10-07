From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtk3: fix clang builds
Date: Tue, 07 Oct 2025 22:40:00 +0000
Message-ID: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## gtk3: fix sincos detection with clang

Backports [GTK MR 5531](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531) to fix sincos detection with clang on all platforms.

### Problem

GTK 3's meson build system fails to properly detect the `sincos()` function when using clang because it doesn't include the necessary headers or `-D_GNU_SOURCE` flag during function detection. This causes build failures in `tests/gtkgears.c` which attempts to use `sincos()`:
```
../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
sincos (angle, &s, &c);
^
```
### Solution (thanks @jtojnar !)

This PR backports the fix from GTK 4's [MR 5531](https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531), which was merged in February 2023 but **never backported to the gtk-3-24 stable branch**.

The patch:
1. Adds proper headers (`stdlib.h`, `unistd.h`, `sys/mman.h`, `fcntl.h`, `math.h`) and `-D_GNU_SOURCE` to meson's function detection
2. Updates `tests/gtkgears.c` to use a `_sincos()` wrapper that conditionally uses the native `sincos()` only when `HAVE_SINCOS` is properly detected

This fixes build failures on Darwin platforms (https://hydra.nixos.org/build/308984944)

### References

- Upstream MR: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531
- Closes #450132

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/449689
base-commit: 3b8241a463b1c347ea2c3ba7676ef39112b5fa88
