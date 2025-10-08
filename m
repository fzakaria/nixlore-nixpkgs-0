From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK+3: Fails to build on nix-darwin (Tahoe 26.0.1) with sincos() error
Date: Wed, 08 Oct 2025 19:55:43 +0000
Message-ID: <450042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450042
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When attempting to execute a darwin-rebuild with the latest unstable packages, gtk+3 fails to build with the following error:

[868/1158] Compiling C object docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
FAILED: [code=1] docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
clang -Idocs/tools/doc-shooter.p -Idocs/tools -I../docs/tools -I. -I.. -Igdk -I../gdk -Igtk -I../gtk -I../tests -Igdk/x11 -I../gdk/x11 -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/yhl8qmck6nmll6kcl83xsmw01ymlhwpb-glib-2.84.4/lib/glib-2.0/include -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/gio-unix-2.0 -I/nix/store/2wsfr9fm6xzy0nrmisxdb01si4d1lyd4-cairo-1.18.4-dev/include/cairo -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include -I/nix/store/ip3idsqcapp5yna11fm7ggvpvf8sw33n-pango-1.56.3-dev/include/pango-1.0 -I/nix/store/w8zf8vl7gbjgpjn8d30bv83ivdcpxm9m-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/jxw17p0zgbsl58qn711g6rsf8wgliclz-fontconfig-2.17.1-dev/include -I/nix/store/i9372zki5yqmsb16q1snlpi1sg064pm6-fribidi-1.0.16-dev/include/fribidi -I/nix/store/5r72p05mricmydc7n0srgkdj5z6lawxi-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/pmly14n540g9jw8zsbp6j48wqvbdq226-at-spi2-core-2.56.2-dev/include/atk-1.0 -I/nix/store/xvpzmlsn83jw0wkj4wkh1ldxx64s7n0f-libepoxy-1.5.10-dev/include -I/nix/store/51wg1n8kdlpyfb934yg609793c4ilsva-xorgproto-2024.1/include -I/nix/store/vz2145aibxnz34p1rn0k5anf7ymh147h-libXi-1.8.2-dev/include -I/nix/store/4k0bizp942g6ki03xr01d9w0w5m04406-libx11-1.8.12-dev/include -I/nix/store/pmly14n540g9jw8zsbp6j48wqvbdq226-at-spi2-core-2.56.2-dev/include/at-spi2-atk/2.0 -I/nix/store/82i2190vkjz9h3gl9kdmsc2vcdv9i4qs-libxrender-0.9.12-dev/include -I/nix/store/dffggwafgqzz0nb72hs448p22rq1zbij-libxext-1.3.6-dev/include -I/nix/store/1qn0i7v6djkqj1pb0cwhg9qs7kbxhijn-libxcursor-1.2.3-dev/include -I/nix/store/73dbqj4mq5dgrf3lcfswv9xqvb2q6917-libxfixes-6.0.1-dev/include -I/nix/store/hsywr8bmyr0aj0i8npx215nv0wfhx2bx-libXdamage-1.1.6-dev/include -I/nix/store/3611ab5a4i6rzqkn2s4c2yk5lk9l5cpy-libXcomposite-0.4.6-dev/include -I/nix/store/2qllrazs8hgcz40ik33ah3gxpq3jkza7-libxrandr-1.5.4-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -DG_LOG_USE_STRUCTURED=1 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_58 '-DGTK_VERSION="3.24.49"' -D_GNU_SOURCE -MD -MQ docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o -MF docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o.d -o docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o -c ../tests/gtkgears.c
../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  309 |     sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
      |     ^
../tests/gtkgears.c:309:5: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
1 error generated.
[869/1158] Generating gtk/sv_gresource with a custom command
[870/1158] Generating gtk/th_gresource with a custom command
[871/1158] Generating gtk/uk_gresource with a custom command
[872/1158] Generating gtk/zh_gresource with a custom command
[873/1158] Compiling C object docs/tools/doc-shooter.p/widgets.c.o
[874/1158] Linking target gtk/gtk-query-settings
[875/1158] Linking target gtk/gtk-builder-tool
[876/1158] Linking target gtk/gtk-update-icon-cache
[877/1158] Generating gtk/Gtk-3.0.typelib with a custom command
ninja: build stopped: subcommand failed.

### Steps to reproduce

Update to the latest unstable packages and run darwin-rebuild (I believe this is caused by the gtk+3 dependency from installing firefox-143.0.4).  The error will occur. I've verified this on three different nix-darwin installations on M1 machines.

### Expected behaviour

Build of gtk+3 should succeed

### Screenshots

_No response_

### Relevant log output
```console
[868/1158] Compiling C object docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
FAILED: [code=1] docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
clang -Idocs/tools/doc-shooter.p -Idocs/tools -I../docs/tools -I. -I.. -Igdk -I../gdk -Igtk -I../gtk -I../tests -Igdk/x11 -I../gdk/x11 -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/yhl8qmck6nmll6kcl83xsmw01ymlhwpb-glib-2.84.4/lib/glib-2.0/include -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/gio-unix-2.0 -I/nix/store/2wsfr9fm6xzy0nrmisxdb01si4d1lyd4-cairo-1.18.4-dev/include/cairo -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include -I/nix/store/ip3idsqcapp5yna11fm7ggvpvf8sw33n-pango-1.56.3-dev/include/pango-1.0 -I/nix/store/w8zf8vl7gbjgpjn8d30bv83ivdcpxm9m-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/jxw17p0zgbsl58qn711g6rsf8wgliclz-fontconfig-2.17.1-dev/include -I/nix/store/i9372zki5yqmsb16q1snlpi1sg064pm6-fribidi-1.0.16-dev/include/fribidi -I/nix/store/5r72p05mricmydc7n0srgkdj5z6lawxi-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/pmly14n540g9jw8zsbp6j48wqvbdq226-at-spi2-core-2.56.2-dev/include/atk-1.0 -I/nix/store/xvpzmlsn83jw0wkj4wkh1ldxx64s7n0f-libepoxy-1.5.10-dev/include -I/nix/store/51wg1n8kdlpyfb934yg609793c4ilsva-xorgproto-2024.1/include -I/nix/store/vz2145aibxnz34p1rn0k5anf7ymh147h-libXi-1.8.2-dev/include -I/nix/store/4k0bizp942g6ki03xr01d9w0w5m04406-libx11-1.8.12-dev/include -I/nix/store/pmly14n540g9jw8zsbp6j48wqvbdq226-at-spi2-core-2.56.2-dev/include/at-spi2-atk/2.0 -I/nix/store/82i2190vkjz9h3gl9kdmsc2vcdv9i4qs-libxrender-0.9.12-dev/include -I/nix/store/dffggwafgqzz0nb72hs448p22rq1zbij-libxext-1.3.6-dev/include -I/nix/store/1qn0i7v6djkqj1pb0cwhg9qs7kbxhijn-libxcursor-1.2.3-dev/include -I/nix/store/73dbqj4mq5dgrf3lcfswv9xqvb2q6917-libxfixes-6.0.1-dev/include -I/nix/store/hsywr8bmyr0aj0i8npx215nv0wfhx2bx-libXdamage-1.1.6-dev/include -I/nix/store/3611ab5a4i6rzqkn2s4c2yk5lk9l5cpy-libXcomposite-0.4.6-dev/include -I/nix/store/2qllrazs8hgcz40ik33ah3gxpq3jkza7-libxrandr-1.5.4-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -DG_LOG_USE_STRUCTURED=1 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_58 '-DGTK_VERSION="3.24.49"' -D_GNU_SOURCE -MD -MQ docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o -MF docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o.d -o docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o -c ../tests/gtkgears.c
../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  309 |     sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
      |     ^
../tests/gtkgears.c:309:5: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
1 error generated.
[869/1158] Generating gtk/sv_gresource with a custom command
[870/1158] Generating gtk/th_gresource with a custom command
[871/1158] Generating gtk/uk_gresource with a custom command
[872/1158] Generating gtk/zh_gresource with a custom command
[873/1158] Compiling C object docs/tools/doc-shooter.p/widgets.c.o
[874/1158] Linking target gtk/gtk-query-settings
[875/1158] Linking target gtk/gtk-builder-tool
[876/1158] Linking target gtk/gtk-update-icon-cache
[877/1158] Generating gtk/Gtk-3.0.typelib with a custom command
ninja: build stopped: subcommand failed.
```
### Additional context

Installing firefox-143.0.4 which has the gtk+3 dependency

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ybmnblw90230yl4p0l18ghwx9ry597bz-source`

### Notify maintainers

[Michael Raskin](https://github.com/7c6f434c) <[7c6f434c@mail.ru](mailto:7c6f434c@mail.ru)>
[Bobby Rong](https://github.com/bobby285271) <[rjl931189261@126.com](mailto:rjl931189261@126.com)>
[Tor Hedin Brønner](https://github.com/hedning) <[torhedinbronner@gmail.com](mailto:torhedinbronner@gmail.com)>
[Jan Tojnar](https://github.com/jtojnar) <[jtojnar@gmail.com](mailto:jtojnar@gmail.com)>
[Daniel Șerbănescu](https://github.com/dasj19) <[daniel@serbanescu.dk](mailto:daniel@serbanescu.dk)>

@NixOS/gnome
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450042
