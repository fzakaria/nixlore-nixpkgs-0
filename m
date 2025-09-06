From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: 2.84.4 -> 2.85.4; gjs: 1.84.2 -> 1.85.2
Date: Sat, 06 Sep 2025 22:01:59 +0000
Message-ID: <437764.c3263245383@nixpkgs.nixlore.dev>
In-Reply-To: <437764@nixpkgs.nixlore.dev>
References: <437764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437764#issuecomment-3263245383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. Now absorbed by #440720

Though two tests now fail:

gjs:Scripts / Gtk4Warnings
```
test:         gjs:Scripts / Gtk4Warnings
start time:   21:50:55
duration:     0.24s
result:       exit status 0
command:      MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 G_DEBUG=fatal-warnings,fatal-criticals G_FILENAME_ENCODING=latin1 GJS_DEBUG_TOPICS='' GJS_USE_UNINSTALLED_FILES=1 GS
ETTINGS_SCHEMA_DIR=/build/gjs-1.85.90/build/installed-tests/js GSK_RENDERER=ngl G_SLICE=always-malloc GJS_PATH='' GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,
suppressions=/build/gjs-1.85.90/installed-tests/extra/lsan.supp GI_TYPELIB_PATH=/build/gjs-1.85.90/build:/build/gjs-1.85.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.85.90/build/installed-tests/
js:/build/gjs-1.85.90/build/installed-tests/js/libgjstesttools:/nix/store/z5d3vghffx42q136rny1jnc479gy2x66-glib-2.86.0/lib/girepository-1.0:/nix/store/s01gz27h937scaqdh8bsn3pz4x9g5imi-gobject-introspection-wrapp
ed-1.84.0/lib/girepository-1.0:/nix/store/g8qnjs7gadz0w211n43hsrwmb3qjixxn-at-spi2-core-2.57.2/lib/girepository-1.0:/nix/store/frhqnslm4b7rmvkw33gqqgai6631cwr4-gdk-pixbuf-2.43.5/lib/girepository-1.0:/nix/store/q
dcklmp105hr6cvnjbmlm486frxncwk0-gsettings-desktop-schemas-49.rc/lib/girepository-1.0:/nix/store/1lishn6sc8nagb8zslm74xkd0j5nmqfa-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/5kfy9vslam1gl1cyha9z5fdg207gfjkp-p
ango-1.57.0/lib/girepository-1.0:/nix/store/jzr7irgzp2a4383hn8mwmdbjwl9lh21r-gtk+3-3.24.50/lib/girepository-1.0:/nix/store/mlmxvmgr7d3vm71h0lvqw1n5g00kpbfv-graphene-1.10.8/lib/girepository-1.0:/nix/store/n1bav17
4qafdv28dr2ppiqapb4y4yn2l-gtk4-4.20.0/lib/girepository-1.0:/nix/store/43wa35s7ig3yn12vbd7pj4safmpa855n-gobject-introspection-1.84.0/lib/girepository-1.0 MALLOC_PERTURB_=2 UBSAN_OPTIONS=halt_on_error=1:abort_on_e
rror=1:print_summary=1:print_stacktrace=1 DYLD_LIBRARY_PATH=/build/gjs-1.85.90/build:/build/gjs-1.85.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.85.90/build/installed-tests/js:/build/gjs-1.85.9
0/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.85.90/installed-tests/extra/tsan.supp GJS_DEBUG_OUTPUT=stderr ENABLE_GTK=yes LD_LIBRARY_PA
TH=/build/gjs-1.85.90/build/:/build/gjs-1.85.90/build:/build/gjs-1.85.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.85.90/build/installed-tests/js:/build/gjs-1.85.90/build/installed-tests/js/libg
jstesttools NO_AT_BRIDGE=1 ASAN_OPTIONS=intercept_tls_get_addr=0 TOP_BUILDDIR=/build/gjs-1.85.90/build LC_ALL=C.utf8 /build/gjs-1.85.90/installed-tests/scripts/testGtk4Warnings.sh
----------------------------------- stdout -----------------------------------
not ok 1 - Issue 443 GObject wrapper disposed warning
1..1
----------------------------------- stderr -----------------------------------
Trace/breakpoint trap (core dumped)
```
gjs:JS / Package
```
test:         gjs:JS / Package
start time:   21:50:55
duration:     0.10s
result:       exit status 0
command:      MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 G_DEBUG=fatal-warnings,fatal-criticals G_FILENAME_ENCODING=latin1 GJS_DEBUG_TOPICS='' MALLOC_PERTURB_=107 GJS_USE_UN
INSTALLED_FILES=1 GSETTINGS_SCHEMA_DIR=/build/gjs-1.85.90/build/installed-tests/js GSK_RENDERER=ngl G_SLICE=always-malloc GJS_PATH='' GSETTINGS_BACKEND=memory MESON_TEST_ITERATION=1 LSAN_OPTIONS=fast_unwind_on_m
alloc=0,exitcode=23,suppressions=/build/gjs-1.85.90/installed-tests/extra/lsan.supp GI_TYPELIB_PATH=/build/gjs-1.85.90/build:/build/gjs-1.85.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.85.90/bu
ild/installed-tests/js:/build/gjs-1.85.90/build/installed-tests/js/libgjstesttools:/nix/store/z5d3vghffx42q136rny1jnc479gy2x66-glib-2.86.0/lib/girepository-1.0:/nix/store/s01gz27h937scaqdh8bsn3pz4x9g5imi-gobject
-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/g8qnjs7gadz0w211n43hsrwmb3qjixxn-at-spi2-core-2.57.2/lib/girepository-1.0:/nix/store/frhqnslm4b7rmvkw33gqqgai6631cwr4-gdk-pixbuf-2.43.5/lib/gireposit
ory-1.0:/nix/store/qdcklmp105hr6cvnjbmlm486frxncwk0-gsettings-desktop-schemas-49.rc/lib/girepository-1.0:/nix/store/1lishn6sc8nagb8zslm74xkd0j5nmqfa-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/5kfy9vslam1gl1
cyha9z5fdg207gfjkp-pango-1.57.0/lib/girepository-1.0:/nix/store/jzr7irgzp2a4383hn8mwmdbjwl9lh21r-gtk+3-3.24.50/lib/girepository-1.0:/nix/store/mlmxvmgr7d3vm71h0lvqw1n5g00kpbfv-graphene-1.10.8/lib/girepository-1.
0:/nix/store/n1bav174qafdv28dr2ppiqapb4y4yn2l-gtk4-4.20.0/lib/girepository-1.0:/nix/store/43wa35s7ig3yn12vbd7pj4safmpa855n-gobject-introspection-1.84.0/lib/girepository-1.0 UBSAN_OPTIONS=halt_on_error=1:abort_on
_error=1:print_summary=1:print_stacktrace=1 DYLD_LIBRARY_PATH=/build/gjs-1.85.90/build:/build/gjs-1.85.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.85.90/build/installed-tests/js:/build/gjs-1.85
.90/build/installed-tests/js/libgjstesttools TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.85.90/installed-tests/extra/tsan.supp GJS_DEBUG_OUTPUT=stderr ENABLE_GTK=yes LD_LIBRARY_
PATH=/build/gjs-1.85.90/build/:/build/gjs-1.85.90/build:/build/gjs-1.85.90/build/subprojects/gobject-introspection-tests:/build/gjs-1.85.90/build/installed-tests/js:/build/gjs-1.85.90/build/installed-tests/js/li
bgjstesttools NO_AT_BRIDGE=1 ASAN_OPTIONS=intercept_tls_get_addr=0 TOP_BUILDDIR=/build/gjs-1.85.90/build LC_ALL=C.utf8 /build/gjs-1.85.90/build/installed-tests/js/minijasmine /build/gjs-1.85.90/build/../installe
d-tests/js/testPackage.js
----------------------------------- stdout -----------------------------------
1..20
ok 1 Package module finds an existing library
ok 2 Package module doesn't find a non-existent library
ok 3 Package module finds a function
ok 4 Package module doesn't find a non-existent function
ok 5 Package module finds a class
ok 6 Package module doesn't find a non-existent class
ok 7 Package module finds a property
ok 8 Package module doesn't find a non-existent property
ok 9 Package module finds a static function
ok 10 Package module doesn't find a non-existent static function
ok 11 Package module finds a method
ok 12 Package module doesn't find a non-existent method
ok 13 Package module finds an interface
ok 14 Package module doesn't find a non-existent interface
ok 15 Package module finds an interface method
not ok 16 Package module doesn't find a non-existent interface method
# Message: TypeError: GObject.type_default_interface_ref is not a function in resource:///org/gnome/gjs/modules/script/package.js (line 304)
# Stack:
#   error properties: Object({ matches: Function })
#   checkSymbol@resource:///org/gnome/gjs/modules/script/package.js:304:29
#   @/build/gjs-1.85.90/build/../installed-tests/js/testPackage.js:68:20
#   <Jasmine>
#   setTimeout/source<@resource:///org/gnome/gjs/modules/esm/_timers.js:72:9
#   _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
ok 17 Package module finds an enum value
ok 18 Package module doesn't find a non-existent enum value
ok 19 Package module finds a constant
```
If I revert the gjs bump, only one of them fails:

gjs:JS / Package
```
test:         gjs:JS / Package
start time:   21:51:50
duration:     0.10s
result:       exit status 0
command:      GJS_PATH='' ASAN_OPTIONS=intercept_tls_get_addr=0 GJS_USE_UNINSTALLED_FILES=1 G_DEBUG=fatal-warnings,fatal-criticals GSETTINGS_SCHEMA_DIR=/build/gjs-1.84.2/build/installed-tests/js GSETTINGS_BACKEND=memory MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 GJS_DEBUG_OUTPUT=stderr LSAN_OPTIONS=fast_unwind_on_malloc=0,exitcode=23,suppressions=/build/gjs-1.84.2/installed-tests/extra/lsan.supp NO_AT_BRIDGE=1 MALLOC_PERTURB_=154 MESON_TEST_ITERATION=1 LD_LIBRARY_PATH=/build/gjs-1.84.2/build/:/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools DYLD_LIBRARY_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools GI_TYPELIB_PATH=/build/gjs-1.84.2/build:/build/gjs-1.84.2/build/subprojects/gobject-introspection-tests:/build/gjs-1.84.2/build/installed-tests/js:/build/gjs-1.84.2/build/installed-tests/js/libgjstesttools:/nix/store/z5d3vghffx42q136rny1jnc479gy2x66-glib-2.86.0/lib/girepository-1.0:/nix/store/s01gz27h937scaqdh8bsn3pz4x9g5imi-gobject-introspection-wrapped-1.84.0/lib/girepository-1.0:/nix/store/g8qnjs7gadz0w211n43hsrwmb3qjixxn-at-spi2-core-2.57.2/lib/girepository-1.0:/nix/store/frhqnslm4b7rmvkw33gqqgai6631cwr4-gdk-pixbuf-2.43.5/lib/girepository-1.0:/nix/store/qdcklmp105hr6cvnjbmlm486frxncwk0-gsettings-desktop-schemas-49.rc/lib/girepository-1.0:/nix/store/1lishn6sc8nagb8zslm74xkd0j5nmqfa-harfbuzz-11.2.1/lib/girepository-1.0:/nix/store/5kfy9vslam1gl1cyha9z5fdg207gfjkp-pango-1.57.0/lib/girepository-1.0:/nix/store/jzr7irgzp2a4383hn8mwmdbjwl9lh21r-gtk+3-3.24.50/lib/girepository-1.0:/nix/store/mlmxvmgr7d3vm71h0lvqw1n5g00kpbfv-graphene-1.10.8/lib/girepository-1.0:/nix/store/n1bav174qafdv28dr2ppiqapb4y4yn2l-gtk4-4.20.0/lib/girepository-1.0:/nix/store/43wa35s7ig3yn12vbd7pj4safmpa855n-gobject-introspection-1.84.0/lib/girepository-1.0 TOP_BUILDDIR=/build/gjs-1.84.2/build GJS_DEBUG_TOPICS='' G_SLICE=always-malloc ENABLE_GTK=yes TSAN_OPTIONS=history_size=5,force_seq_cst_atomics=1,suppressions=/build/gjs-1.84.2/installed-tests/extra/tsan.supp G_FILENAME_ENCODING=latin1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LC_ALL=C.utf8 /build/gjs-1.84.2/build/installed-tests/js/minijasmine /build/gjs-1.84.2/build/../installed-tests/js/testPackage.js
----------------------------------- stdout -----------------------------------
1..20
ok 1 Package module finds an existing library
ok 2 Package module doesn't find a non-existent library
ok 3 Package module finds a function
ok 4 Package module doesn't find a non-existent function
ok 5 Package module finds a class
ok 6 Package module doesn't find a non-existent class
ok 7 Package module finds a property
ok 8 Package module doesn't find a non-existent property
ok 9 Package module finds a static function
ok 10 Package module doesn't find a non-existent static function
ok 11 Package module finds a method
ok 12 Package module doesn't find a non-existent method
ok 13 Package module finds an interface
ok 14 Package module doesn't find a non-existent interface
ok 15 Package module finds an interface method
not ok 16 Package module doesn't find a non-existent interface method
# Message: TypeError: GObject.type_default_interface_ref is not a function in resource:///org/gnome/gjs/modules/script/package.js (line 302)
# Stack:
#   error properties: Object({ matches: Function })
#   checkSymbol@resource:///org/gnome/gjs/modules/script/package.js:302:29
#   @/build/gjs-1.84.2/build/../installed-tests/js/testPackage.js:68:20
#   <Jasmine>
#   setTimeout/source<@resource:///org/gnome/gjs/modules/esm/_timers.js:72:9
#   _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
ok 17 Package module finds an enum value
ok 18 Package module doesn't find a non-existent enum value
ok 19 Package module finds a constant
ok 20 Package module doesn't find a non-existent constant
```
