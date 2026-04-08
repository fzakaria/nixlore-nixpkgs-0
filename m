From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: galculator
Date: Wed, 08 Apr 2026 17:29:50 +0000
Message-ID: <508011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508011
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Add `galculator` to `environment.systemPackages`, or install it with any other Nix-way of installing a package. The build fails.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322112317

### Relevant log output

```console
Running phase: buildPhase
build flags: SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in src
make[2]: Entering directory '/build/source/src'
gcc -DHAVE_CONFIG_H -I. -I..  -DPACKAGE_LOCALE_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/locale"\" -DPACKAGE_UI_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/galculator/ui"\" -DPACKAGE_PIXMAPS_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/pixmaps"\" -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGSEAL_ENABLE  -I/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0 -I/nix/store/xs67a36cap3rxv5rjx4vcy3mh7h2r5qm-at-spi2-core-2.58.3-dev/include/atk-1.0 -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/bfbb982lzrfzbvs5v9jwlnz0rbjvl8i9-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -I/nix/store/99l5iv6m6qzhq6mgfsn3zl74hil4wady-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/x6y6khsf313j6sa6pjcv9ar0k4rkdph1-harfbuzz-12.3.0-dev/include/harfbuzz -g -O2 -Wall -c -o galculator-main.o `test -f 'main.c' || echo './'`main.c
In file included from /nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include/glibconfig.h:9,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gtypes.h:34,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/galloca.h:34,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib.h:32,
                 from calc_basic.h:40,
                 from main.c:31:
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1301:33: warning: Deprecated pre-processor symbol: replace with "const"
 1301 | #define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
      |                                 ^~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1304:3: note: in expansion of macro '_GLIB_GNUC_DO_PRAGMA'
 1304 |   _GLIB_GNUC_DO_PRAGMA(GCC warning G_STRINGIFY (Deprecated pre-processor symbol: replace with #f))
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:108:46: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_FOR'
  108 | #define GLIB_DEPRECATED_MACRO_IN_2_30_FOR(f) GLIB_DEPRECATED_MACRO_FOR (f)
      |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1052:30: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_IN_2_30_FOR'
 1052 | #define G_CONST_RETURN const GLIB_DEPRECATED_MACRO_IN_2_30_FOR(const)
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ui.h:74:28: note: in expansion of macro 'G_CONST_RETURN'
   74 | void ui_formula_entry_set (G_CONST_RETURN gchar *text);
      |                            ^~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1301:33: warning: Deprecated pre-processor symbol: replace with "const"
 1301 | #define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
      |                                 ^~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1304:3: note: in expansion of macro '_GLIB_GNUC_DO_PRAGMA'
 1304 |   _GLIB_GNUC_DO_PRAGMA(GCC warning G_STRINGIFY (Deprecated pre-processor symbol: replace with #f))
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:108:46: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_FOR'
  108 | #define GLIB_DEPRECATED_MACRO_IN_2_30_FOR(f) GLIB_DEPRECATED_MACRO_FOR (f)
      |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1052:30: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_IN_2_30_FOR'
 1052 | #define G_CONST_RETURN const GLIB_DEPRECATED_MACRO_IN_2_30_FOR(const)
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ui.h:75:31: note: in expansion of macro 'G_CONST_RETURN'
   75 | void ui_formula_entry_insert (G_CONST_RETURN gchar *text);
      |                               ^~~~~~~~~~~~~~
gcc -DHAVE_CONFIG_H -I. -I..  -DPACKAGE_LOCALE_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/locale"\" -DPACKAGE_UI_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/galculator/ui"\" -DPACKAGE_PIXMAPS_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/pixmaps"\" -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGSEAL_ENABLE  -I/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0 -I/nix/store/xs67a36cap3rxv5rjx4vcy3mh7h2r5qm-at-spi2-core-2.58.3-dev/include/atk-1.0 -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/bfbb982lzrfzbvs5v9jwlnz0rbjvl8i9-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -I/nix/store/99l5iv6m6qzhq6mgfsn3zl74hil4wady-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/x6y6khsf313j6sa6pjcv9ar0k4rkdph1-harfbuzz-12.3.0-dev/include/harfbuzz -g -O2 -Wall -c -o galculator-math_functions.o `test -f 'math_functions.c' || echo './'`math_functions.c
gcc -DHAVE_CONFIG_H -I. -I..  -DPACKAGE_LOCALE_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/locale"\" -DPACKAGE_UI_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/galculator/ui"\" -DPACKAGE_PIXMAPS_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/pixmaps"\" -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGSEAL_ENABLE  -I/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0 -I/nix/store/xs67a36cap3rxv5rjx4vcy3mh7h2r5qm-at-spi2-core-2.58.3-dev/include/atk-1.0 -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/bfbb982lzrfzbvs5v9jwlnz0rbjvl8i9-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -I/nix/store/99l5iv6m6qzhq6mgfsn3zl74hil4wady-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/x6y6khsf313j6sa6pjcv9ar0k4rkdph1-harfbuzz-12.3.0-dev/include/harfbuzz -g -O2 -Wall -c -o galculator-display.o `test -f 'display.c' || echo './'`display.c
In file included from /nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include/glibconfig.h:9,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gtypes.h:34,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/galloca.h:34,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib.h:32,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdkconfig.h:8,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdk.h:30,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from galculator.h:24,
                 from display.c:27:
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1301:33: warning: Deprecated pre-processor symbol: replace with "const"
 1301 | #define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
      |                                 ^~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1304:3: note: in expansion of macro '_GLIB_GNUC_DO_PRAGMA'
 1304 |   _GLIB_GNUC_DO_PRAGMA(GCC warning G_STRINGIFY (Deprecated pre-processor symbol: replace with #f))
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:108:46: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_FOR'
  108 | #define GLIB_DEPRECATED_MACRO_IN_2_30_FOR(f) GLIB_DEPRECATED_MACRO_FOR (f)
      |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1052:30: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_IN_2_30_FOR'
 1052 | #define G_CONST_RETURN const GLIB_DEPRECATED_MACRO_IN_2_30_FOR(const)
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ui.h:74:28: note: in expansion of macro 'G_CONST_RETURN'
   74 | void ui_formula_entry_set (G_CONST_RETURN gchar *text);
      |                            ^~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1301:33: warning: Deprecated pre-processor symbol: replace with "const"
 1301 | #define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
      |                                 ^~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1304:3: note: in expansion of macro '_GLIB_GNUC_DO_PRAGMA'
 1304 |   _GLIB_GNUC_DO_PRAGMA(GCC warning G_STRINGIFY (Deprecated pre-processor symbol: replace with #f))
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:108:46: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_FOR'
  108 | #define GLIB_DEPRECATED_MACRO_IN_2_30_FOR(f) GLIB_DEPRECATED_MACRO_FOR (f)
      |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1052:30: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_IN_2_30_FOR'
 1052 | #define G_CONST_RETURN const GLIB_DEPRECATED_MACRO_IN_2_30_FOR(const)
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ui.h:75:31: note: in expansion of macro 'G_CONST_RETURN'
   75 | void ui_formula_entry_insert (G_CONST_RETURN gchar *text);
      |                               ^~~~~~~~~~~~~~
display.c: In function 'display_set_bkg_color':
display.c:613:9: warning: 'gtk_widget_override_background_color' is deprecated [-Wdeprecated-declarations]
  613 |         gtk_widget_override_background_color(GTK_WIDGET(view),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkapplication.h:27,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkwindow.h:33,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkdialog.h:32,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkaboutdialog.h:30,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtk.h:31:
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkwidget.h:1148:14: note: declared here
 1148 | void         gtk_widget_override_background_color (GtkWidget     *widget,
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gcc -DHAVE_CONFIG_H -I. -I..  -DPACKAGE_LOCALE_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/locale"\" -DPACKAGE_UI_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/galculator/ui"\" -DPACKAGE_PIXMAPS_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/pixmaps"\" -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGSEAL_ENABLE  -I/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0 -I/nix/store/xs67a36cap3rxv5rjx4vcy3mh7h2r5qm-at-spi2-core-2.58.3-dev/include/atk-1.0 -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/bfbb982lzrfzbvs5v9jwlnz0rbjvl8i9-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -I/nix/store/99l5iv6m6qzhq6mgfsn3zl74hil4wady-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/x6y6khsf313j6sa6pjcv9ar0k4rkdph1-harfbuzz-12.3.0-dev/include/harfbuzz -g -O2 -Wall -c -o galculator-general_functions.o `test -f 'general_functions.c' || echo './'`general_functions.c
In file included from /nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include/glibconfig.h:9,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gtypes.h:34,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/galloca.h:34,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib.h:32,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdkconfig.h:8,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdk.h:30,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from galculator.h:24,
                 from general_functions.c:29:
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1301:33: warning: Deprecated pre-processor symbol: replace with "const"
 1301 | #define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
      |                                 ^~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1304:3: note: in expansion of macro '_GLIB_GNUC_DO_PRAGMA'
 1304 |   _GLIB_GNUC_DO_PRAGMA(GCC warning G_STRINGIFY (Deprecated pre-processor symbol: replace with #f))
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:108:46: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_FOR'
  108 | #define GLIB_DEPRECATED_MACRO_IN_2_30_FOR(f) GLIB_DEPRECATED_MACRO_FOR (f)
      |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1052:30: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_IN_2_30_FOR'
 1052 | #define G_CONST_RETURN const GLIB_DEPRECATED_MACRO_IN_2_30_FOR(const)
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ui.h:74:28: note: in expansion of macro 'G_CONST_RETURN'
   74 | void ui_formula_entry_set (G_CONST_RETURN gchar *text);
      |                            ^~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1301:33: warning: Deprecated pre-processor symbol: replace with "const"
 1301 | #define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
      |                                 ^~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1304:3: note: in expansion of macro '_GLIB_GNUC_DO_PRAGMA'
 1304 |   _GLIB_GNUC_DO_PRAGMA(GCC warning G_STRINGIFY (Deprecated pre-processor symbol: replace with #f))
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:108:46: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_FOR'
  108 | #define GLIB_DEPRECATED_MACRO_IN_2_30_FOR(f) GLIB_DEPRECATED_MACRO_FOR (f)
      |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1052:30: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_IN_2_30_FOR'
 1052 | #define G_CONST_RETURN const GLIB_DEPRECATED_MACRO_IN_2_30_FOR(const)
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ui.h:75:31: note: in expansion of macro 'G_CONST_RETURN'
   75 | void ui_formula_entry_insert (G_CONST_RETURN gchar *text);
      |                               ^~~~~~~~~~~~~~
general_functions.c: In function 'set_button_font':
general_functions.c:233:9: warning: 'gtk_font_button_set_font_name' is deprecated [-Wdeprecated-declarations]
  233 |         if (button) gtk_font_button_set_font_name (GTK_FONT_BUTTON(button), *string_var);
      |         ^~
In file included from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtk.h:109:
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkfontbutton.h:98:23: note: declared here
   98 | gboolean              gtk_font_button_set_font_name  (GtkFontButton *font_button,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gcc -DHAVE_CONFIG_H -I. -I..  -DPACKAGE_LOCALE_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/locale"\" -DPACKAGE_UI_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/galculator/ui"\" -DPACKAGE_PIXMAPS_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/pixmaps"\" -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGSEAL_ENABLE  -I/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0 -I/nix/store/xs67a36cap3rxv5rjx4vcy3mh7h2r5qm-at-spi2-core-2.58.3-dev/include/atk-1.0 -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/bfbb982lzrfzbvs5v9jwlnz0rbjvl8i9-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -I/nix/store/99l5iv6m6qzhq6mgfsn3zl74hil4wady-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/x6y6khsf313j6sa6pjcv9ar0k4rkdph1-harfbuzz-12.3.0-dev/include/harfbuzz -g -O2 -Wall -c -o galculator-calc_basic.o `test -f 'calc_basic.c' || echo './'`calc_basic.c
gcc -DHAVE_CONFIG_H -I. -I..  -DPACKAGE_LOCALE_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/locale"\" -DPACKAGE_UI_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/galculator/ui"\" -DPACKAGE_PIXMAPS_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/pixmaps"\" -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGSEAL_ENABLE  -I/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0 -I/nix/store/xs67a36cap3rxv5rjx4vcy3mh7h2r5qm-at-spi2-core-2.58.3-dev/include/atk-1.0 -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/bfbb982lzrfzbvs5v9jwlnz0rbjvl8i9-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -I/nix/store/99l5iv6m6qzhq6mgfsn3zl74hil4wady-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/x6y6khsf313j6sa6pjcv9ar0k4rkdph1-harfbuzz-12.3.0-dev/include/harfbuzz -g -O2 -Wall -c -o galculator-config_file.o `test -f 'config_file.c' || echo './'`config_file.c
gcc -DHAVE_CONFIG_H -I. -I..  -DPACKAGE_LOCALE_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/locale"\" -DPACKAGE_UI_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/galculator/ui"\" -DPACKAGE_PIXMAPS_DIR=\""/nix/store/jhfbp3zmd395mi05bdp1cmzwxpmax1v7-galculator-2.1.4/share/pixmaps"\" -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_DEPRECATED -DGSEAL_ENABLE  -I/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0 -I/nix/store/xs67a36cap3rxv5rjx4vcy3mh7h2r5qm-at-spi2-core-2.58.3-dev/include/atk-1.0 -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/bfbb982lzrfzbvs5v9jwlnz0rbjvl8i9-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -I/nix/store/99l5iv6m6qzhq6mgfsn3zl74hil4wady-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/x6y6khsf313j6sa6pjcv9ar0k4rkdph1-harfbuzz-12.3.0-dev/include/harfbuzz -g -O2 -Wall -c -o galculator-callbacks.o `test -f 'callbacks.c' || echo './'`callbacks.c
In file included from /nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include/glibconfig.h:9,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gtypes.h:34,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/galloca.h:34,
                 from /nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib.h:32,
                 from calc_basic.h:40,
                 from callbacks.c:26:
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1301:33: warning: Deprecated pre-processor symbol: replace with "const"
 1301 | #define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
      |                                 ^~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1304:3: note: in expansion of macro '_GLIB_GNUC_DO_PRAGMA'
 1304 |   _GLIB_GNUC_DO_PRAGMA(GCC warning G_STRINGIFY (Deprecated pre-processor symbol: replace with #f))
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:108:46: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_FOR'
  108 | #define GLIB_DEPRECATED_MACRO_IN_2_30_FOR(f) GLIB_DEPRECATED_MACRO_FOR (f)
      |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1052:30: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_IN_2_30_FOR'
 1052 | #define G_CONST_RETURN const GLIB_DEPRECATED_MACRO_IN_2_30_FOR(const)
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ui.h:74:28: note: in expansion of macro 'G_CONST_RETURN'
   74 | void ui_formula_entry_set (G_CONST_RETURN gchar *text);
      |                            ^~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1301:33: warning: Deprecated pre-processor symbol: replace with "const"
 1301 | #define _GLIB_GNUC_DO_PRAGMA(x) _Pragma(G_STRINGIFY (x))
      |                                 ^~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1304:3: note: in expansion of macro '_GLIB_GNUC_DO_PRAGMA'
 1304 |   _GLIB_GNUC_DO_PRAGMA(GCC warning G_STRINGIFY (Deprecated pre-processor symbol: replace with #f))
      |   ^~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:108:46: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_FOR'
  108 | #define GLIB_DEPRECATED_MACRO_IN_2_30_FOR(f) GLIB_DEPRECATED_MACRO_FOR (f)
      |                                              ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1052:30: note: in expansion of macro 'GLIB_DEPRECATED_MACRO_IN_2_30_FOR'
 1052 | #define G_CONST_RETURN const GLIB_DEPRECATED_MACRO_IN_2_30_FOR(const)
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ui.h:75:31: note: in expansion of macro 'G_CONST_RETURN'
   75 | void ui_formula_entry_insert (G_CONST_RETURN gchar *text);
      |                               ^~~~~~~~~~~~~~
callbacks.c: In function 'on_gfunc_button_clicked':
callbacks.c:280:23: error: too many arguments to function 'func'; expected 0, have 1
  280 |     if (func != NULL) func(button);
      |                       ^~~~ ~~~~~~
callbacks.c: In function 'on_prefs_result_font_set':
callbacks.c:694:5: warning: 'gtk_font_button_get_font_name' is deprecated [-Wdeprecated-declarations]
  694 |     font_name = gtk_font_button_get_font_name(button);
      |     ^~~~~~~~~
In file included from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtk.h:109,
                 from galculator.h:24,
                 from callbacks.c:27:
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkfontbutton.h:96:23: note: declared here
   96 | const gchar *         gtk_font_button_get_font_name  (GtkFontButton *font_button);
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
callbacks.c: In function 'on_prefs_stack_font_set':
callbacks.c:723:5: warning: 'gtk_font_button_get_font_name' is deprecated [-Wdeprecated-declarations]
  723 |     font_name = gtk_font_button_get_font_name(button);
      |     ^~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkfontbutton.h:96:23: note: declared here
   96 | const gchar *         gtk_font_button_get_font_name  (GtkFontButton *font_button);
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
callbacks.c: In function 'on_prefs_mod_font_set':
callbacks.c:752:5: warning: 'gtk_font_button_get_font_name' is deprecated [-Wdeprecated-declarations]
  752 |     font_name = gtk_font_button_get_font_name(button);
      |     ^~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkfontbutton.h:96:23: note: declared here
   96 | const gchar *         gtk_font_button_get_font_name  (GtkFontButton *font_button);
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
callbacks.c: In function 'on_prefs_button_font_set':
callbacks.c:818:5: warning: 'gtk_font_button_get_font_name' is deprecated [-Wdeprecated-declarations]
  818 |     font_name = gtk_font_button_get_font_name(button);
      |     ^~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkfontbutton.h:96:23: note: declared here
   96 | const gchar *         gtk_font_button_get_font_name  (GtkFontButton *font_button);
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
callbacks.c: In function 'on_user_function_button_clicked':
callbacks.c:986:5: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
  986 |     gtk_menu_popup ((GtkMenu *)menu, NULL, NULL, (GtkMenuPositionFunc) position_menu,
      |     ^~~~~~~~~~~~~~
In file included from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtklabel.h:34,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkaccellabel.h:35,
                 from /nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtk.h:33:
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
  138 | void       gtk_menu_popup                 (GtkMenu             *menu,
      |            ^~~~~~~~~~~~~~
callbacks.c: In function 'on_constant_button_clicked':
callbacks.c:1017:5: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
 1017 |     gtk_menu_popup ((GtkMenu *)menu, NULL, NULL, (GtkMenuPositionFunc) position_menu,
      |     ^~~~~~~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
  138 | void       gtk_menu_popup                 (GtkMenu             *menu,
      |            ^~~~~~~~~~~~~~
callbacks.c: In function 'on_ms_button_clicked':
callbacks.c:1057:5: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
 1057 |     gtk_menu_popup ((GtkMenu *)menu, NULL, NULL, (GtkMenuPositionFunc) position_menu,
      |     ^~~~~~~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
  138 | void       gtk_menu_popup                 (GtkMenu             *menu,
      |            ^~~~~~~~~~~~~~
callbacks.c: In function 'on_mr_button_clicked':
callbacks.c:1081:5: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
 1081 |     gtk_menu_popup ((GtkMenu *)menu, NULL, NULL, (GtkMenuPositionFunc) position_menu,
      |     ^~~~~~~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
  138 | void       gtk_menu_popup                 (GtkMenu             *menu,
      |            ^~~~~~~~~~~~~~
callbacks.c: In function 'on_mplus_button_clicked':
callbacks.c:1101:5: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
 1101 |     gtk_menu_popup ((GtkMenu *)menu, NULL, NULL, (GtkMenuPositionFunc) position_menu,
      |     ^~~~~~~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
  138 | void       gtk_menu_popup                 (GtkMenu             *menu,
      |            ^~~~~~~~~~~~~~
callbacks.c: In function 'on_mc_button_clicked':
callbacks.c:1132:5: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
 1132 |     gtk_menu_popup ((GtkMenu *)menu, NULL, NULL, (GtkMenuPositionFunc) position_menu,
      |     ^~~~~~~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
  138 | void       gtk_menu_popup                 (GtkMenu             *menu,
      |            ^~~~~~~~~~~~~~
callbacks.c: In function 'on_mx_button_clicked':
callbacks.c:1156:5: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
 1156 |     gtk_menu_popup ((GtkMenu *)menu, NULL, NULL, (GtkMenuPositionFunc) position_menu,
      |     ^~~~~~~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
  138 | void       gtk_menu_popup                 (GtkMenu             *menu,
      |            ^~~~~~~~~~~~~~
callbacks.c: In function 'on_button_press_event':
callbacks.c:1628:5: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
 1628 |     gtk_menu_popup ((GtkMenu *) menu, NULL, NULL, NULL, NULL, 3, event->time);
      |     ^~~~~~~~~~~~~~
/nix/store/j74izjk0yig20z0xg0zp4mc6i43jriid-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
  138 | void       gtk_menu_popup                 (GtkMenu             *menu,
      |            ^~~~~~~~~~~~~~
callbacks.c: In function 'on_formula_entry_activate':
callbacks.c:1637:5: error: too many arguments to function 'ui_formula_entry_state'; expected 0, have 1
 1637 |     ui_formula_entry_state (result.error);
      |     ^~~~~~~~~~~~~~~~~~~~~~  ~~~~~~~~~~~~
In file included from callbacks.c:33:
ui.h:77:6: note: declared here
   77 | void ui_formula_entry_state ();
      |      ^~~~~~~~~~~~~~~~~~~~~~
callbacks.c: In function 'on_formula_entry_changed':
callbacks.c:1643:5: error: too many arguments to function 'ui_formula_entry_state'; expected 0, have 1
 1643 |     ui_formula_entry_state(FALSE);
      |     ^~~~~~~~~~~~~~~~~~~~~~
ui.h:77:6: note: declared here
   77 | void ui_formula_entry_state ();
      |      ^~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:627: galculator-callbacks.o] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:555: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:443: all] Error 2
```

### Additional context

It has been broken for a while now, but since I rarely ever use it, I did not think of reporting it.

Output of `hydra-check galculator`:
```
Build Status for nixpkgs.galculator.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.galculator.x86_64-linux
✖ (Failed)  galculator-2.1.4  2026-03-16  https://hydra.nixos.org/build/322112317
✖ (Failed)  galculator-2.1.4  2026-02-14  https://hydra.nixos.org/build/319711049
✖ (Failed)  galculator-2.1.4  2026-01-07  https://hydra.nixos.org/build/317836582
✔           galculator-2.1.4  2025-11-23  https://hydra.nixos.org/build/314163836
✔           galculator-2.1.4  2025-11-13  https://hydra.nixos.org/build/313148155
✔           galculator-2.1.4  2025-10-21  https://hydra.nixos.org/build/310377013
✔           galculator-2.1.4  2025-10-06  https://hydra.nixos.org/build/308816520
✔           galculator-2.1.4  2025-09-11  https://hydra.nixos.org/build/306894491
✔           galculator-2.1.4  2025-08-25  https://hydra.nixos.org/build/305573791
✔           galculator-2.1.4  2025-07-27  https://hydra.nixos.org/build/303352685

Links:
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.galculator.x86_64-linux/all (all builds)
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.galculator.x86_64-linux/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixos/unstable/nixpkgs.galculator.x86_64-linux/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...

input: nixpkgs
type: Git checkout
value: https://github.com/nixos/nixpkgs.git
revision: 050e09e091117c3d7328c7b2b7b577492c43c134
store_path: /nix/store/lrp7nzx3k8myna6hr9vz0liqmqxmkysk-source

input: stableBranch
type: Boolean
value: false
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11-zen1, NixOS, 26.05 (Yarara), 26.05pre976938.bfeeac0f71c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8lbvabyqqhcbnsi30ljdjkcjf709mq1m-nixos/nixos`

### Notify maintainers

Nobody :-'(

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508011
