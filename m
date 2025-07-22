From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gjs: Skip umlaut test that fails on ZFS
Date: Tue, 22 Jul 2025 22:11:44 +0000
Message-ID: <427579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427579
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying a larger rebuild, discovered a test failure of gjs that doesn't appear on Hydra, likely related to my use of ZFS with `utf8only=on` and `normalization=formD`, though the actual strings being tested are valid UTF-8, so I don't quite get the problem..

Logs
```
▶ 24/78 Filename tests various types of path existing  FAIL          08 subtests passed
24/78 gjs:JS / GIMarshalling                           FAIL            0.59s   726/727 subtests passed
>>> GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/girepository-1.0:/nix/store/w93ihwyi75bv8f69rkrdkhf3wi2sjfh1-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/pz3kcrcicssx56mw876q68b4gdgl8mz3-at-spi2-core-2.56.2/lib/girepository-1.0:/nix/store/56lrk83ayp4x9dm7i94nz59f6gzhqghk-gdk-pixbuf-2.42.12/lib/girepository-1.0:/nix/store/dhad7psywld7fav6r6bk94m1sywi0148-gsettings-desktop-schemas-48.0/lib/girepository-1.0:/nix/store/4grh04r663f9dsa8pahh6r7d40dnkff1-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/p2imx8gg3rb6p0b60sr0gf3m65drr7i1-pango-1.56.3/lib/girepository-1.0:/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/girepository-1.0:/nix/store/3yxrds884rfpj64kdx0swg7mxzbbq4qm-graphene-1.10.8/lib/girepository-1.0:/nix/store/5i4zzby5lx0krpzj0i4zy1ammpx4dyda-gtk4-4.18.6/lib/girepository-1.0:/nix/store/fmysbpr5007k5fywqmpq80pqkax59iyn-gobject-introspection-1.84.0/lib/girepository-1.0 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 G_FILENAME_ENCODING=latin1 LD_LIBRARY_PATH=/build/gjs-1.84.2/build/:/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools ENABLE_GTK=yes UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GJS_DEBUG_OUTPUT=stderr TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp GJS_USE_UNINSTALLED_FILES=1 MALLOC_PERTURB_=92 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp GSETTINGS_BACKEND=memory ASAN_OPTIONS=intercept_tls_get_addr=0 DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools MESON_TEST_ITERATION=1 GJS_PATH='' GJS_DEBUG_TOPICS='' TOP_BUILDDIR=/build/gjs-1.84.2/build G_DEBUG=fatal-warnings,fatal-criticals G_SLICE=always-malloc NO_AT_BRIDGE=1 LC_ALL=C.utf8 /build/gjs-1.84.2/build/installed-tests/js/minijasmine /build/gjs-1.84.2/build/../installed-tests/js/testGIMarshalling.js
```
```
ok 795 Filename tests various types of paths in GLib encoding
not ok 796 Filename tests various types of path existing
# Message: Error opening file “/build/.UGHEA3/öäü-3”: Invalid or incomplete multibyte or wide character in /build/gjs-1.84.2/build/../installed-tests/js/testGIMarshalling.js (line 2937)
# Stack:
#   error properties: has-invalid-toString-method
#   @/build/gjs-1.84.2/build/../installed-tests/js/testGIMarshalling.js:2937:33
#   <Jasmine>
#   setTimeout/source<@resource:///org/gnome/gjs/modules/esm/_timers.js:72:9
#   _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
ok 797 Array of enum extra tests marshals a C array of enum values as a return value # SKIP https://gitlab.gnome.org/GNOME/gjs/-/issues/603
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/427579
base-commit: cfe19034eba3b744e8d6724ca57de14b8be5dfcf
