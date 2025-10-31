From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appflowy: 0.10.0 -> 0.10.3
Date: Fri, 31 Oct 2025 10:10:23 +0000
Message-ID: <455478.c3472293359@nixpkgs.nixlore.dev>
In-Reply-To: <455478@nixpkgs.nixlore.dev>
References: <455478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455478#issuecomment-3472293359
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would switching to the staging branch instead of master fix the Darwin failures?
The relevant changes are not yet in master.

ref: `https://github.com/NixOS/nixpkgs/pull/449689`, https://nixpkgs-tracker.ocfox.me/?pr=449689

Extracted the error log from the GHA runner.
```
gtk+3> ../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
gtk+3>   309 |     sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
gtk+3>       |     ^
gtk+3> ../tests/gtkgears.c:309:5: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
gtk+3> 1 error generated.
gtk+3> [847/1158] Compiling C object docs/tools/doc-shooter.p/widgets.c.o
gtk+3> [848/1158] Generating gdk/Gdk-3.0.typelib with a custom command
gtk+3> ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/fd5bipj28cs2d8n89p54x5qgpchg7y05-gtk+3-3.24.49.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/b7fdalskyw61hyq4drxc6xfqdfqa3hhh-gtk+3-3.24.49
         /nix/store/bybwl4d2riq4936l5y6hn3dmwy5dplz1-gtk+3-3.24.49-dev
         /nix/store/j937n5rkx25dc5jbhfbqpj6r7ya2x9gq-gtk+3-3.24.49-devdoc
       Last 25 log lines:
       > ../gdk/gdkmain.h:109:1: note: 'gdk_screen_height' has been explicitly marked deprecated here
       >   109 | GDK_DEPRECATED_IN_3_22
       >       | ^
       > ./gdk/gdkversionmacros.h:412:47: note: expanded from macro 'GDK_DEPRECATED_IN_3_22'
       >   412 | # define GDK_DEPRECATED_IN_3_22               GDK_DEPRECATED
       >       |                                               ^
       > ./gdk/gdkversionmacros.h:48:24: note: expanded from macro 'GDK_DEPRECATED'
       >    48 | #define GDK_DEPRECATED G_DEPRECATED _GDK_EXTERN
       >       |                        ^
       > /nix/store/s8lsssrlgwb3cx0mlai1sv5wbf64xfx6-glib-2.84.4-dev/include/glib-2.0/glib/gmacros.h:1267:37: note: expanded from macro 'G_DEPRECATED'
       >  1267 | #define G_DEPRECATED __attribute__((__deprecated__))
       >       |                                     ^
       > 4 warnings generated.
       > [845/1158] Linking target gdk/broadway/broadwayd
       > [846/1158] Compiling C object docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
       > FAILED: [code=1] docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
       > clang -Idocs/tools/doc-shooter.p -Idocs/tools -I../docs/tools -I. -I.. -Igdk -I../gdk -Igtk -I../gtk -I../tests -Igdk/x11 -I../gdk/x11 -I/nix/store/s8lsssrlgwb3cx0mlai1sv5wbf64xfx6-glib-2.84.4-dev/include -I/nix/store/s8lsssrlgwb3cx0mlai1sv5wbf64xfx6-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/8cvbs5yjfc8x0xqh9swwj7mcnlvr8q6b-glib-2.84.4/lib/glib-2.0/include -I/nix/store/s8lsssrlgwb3cx0mlai1sv5wbf64xfx6-glib-2.84.4-dev/include/gio-unix-2.0 -I/nix/store/zfgcykna3lz78r5kg1y8jd5xy4wj8kaa-cairo-1.18.4-dev/include/cairo -I/nix/store/x62g6y5mf3j2majdfbq7c89743128hf7-freetype-2.13.3-dev/include/freetype2 -I/nix/store/x62g6y5mf3j2majdfbq7c89743128hf7-freetype-2.13.3-dev/include -I/nix/store/89j2z8bj17fcl148qv06ga8aixa5q8kv-pango-1.56.4-dev/include/pango-1.0 -I/nix/store/i0k1dq48wik59g8kl31psylj5382za66-harfbuzz-12.1.0-dev/include/harfbuzz -I/nix/store/422psn1h4n11bs1z646dk7szambig23w-fontconfig-2.17.1-dev/include -I/nix/store/gaglzyr9s7l34h5b8y0779bjs1c9cryy-fribidi-1.0.16-dev/include/fribidi -I/nix/store/pr5n469lkikvpiqs3mh0j1w7rnn1skqz-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/bdr1iwbj11bfsbp8b482i3d09vklybgy-at-spi2-core-2.56.2-dev/include/atk-1.0 -I/nix/store/mw9pkpcsc7dhv6hnd0yl013ysamdwvsw-libepoxy-1.5.10-dev/include -I/nix/store/kiw82kpxmj8n6spw44wmpvr6132sgss6-xorgproto-2024.1/include -I/nix/store/46dgbnprinpfzh9z30rjgh3zk3dk6pa0-libxi-1.8.2-dev/include -I/nix/store/z0dsg2fk6c09ir7v9vgxp5wmvx30a6h1-libx11-1.8.12-dev/include -I/nix/store/bdr1iwbj11bfsbp8b482i3d09vklybgy-at-spi2-core-2.56.2-dev/include/at-spi2-atk/2.0 -I/nix/store/wcz2sd1k2br82hfp73izki70wmpnd6hj-libxrender-0.9.12-dev/include -I/nix/store/pzb1z6kvwal6w4w8031w5zvzv2y8ghlg-libxext-1.3.6-dev/include -I/nix/store/8zaca51xha85z6xanylygbs15kwfs8ax-libxcursor-1.2.3-dev/include -I/nix/store/bxalckddjrq8la2xd6k55997r46345l5-libxfixes-6.0.2-dev/include -I/nix/store/5d2bzkg68vxi96zicv8ryvrl8v9jl3al-libxdamage-1.1.6-dev/include -I/nix/store/jkwim8hlqxkyr17pk4fd3pdvv48nkn2m-libxcomposite-0.4.6-dev/include -I/nix/store/hlmcm8ncvx7ka2cnisw8ypax6h0rdshc-libxrandr-1.5.4-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -DG_LOG_USE_STRUCTURED=1 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_58 '-DGTK_VERSION="3.24.49"' -D_GNU_SOURCE -MD -MQ docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o -MF docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o.d -o docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o -c ../tests/gtkgears.c
       > ../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   309 |     sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
       >       |     ^
       > ../tests/gtkgears.c:309:5: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
       > 1 error generated.
       > [847/1158] Compiling C object docs/tools/doc-shooter.p/widgets.c.o
       > [848/1158] Generating gdk/Gdk-3.0.typelib with a custom command
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/fd5bipj28cs2d8n89p54x5qgpchg7y05-gtk+3-3.24.49.drv
error: Cannot build '/nix/store/i1yw94blw6xa1p7h0jkwbmrk2341ffzb-keybinder3-0.3.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/da8sn58yvyk3wagwky5m9ldsczm3r27q-keybinder3-0.3.2
error: Cannot build '/nix/store/gvkkyabv6lxifv0ay7jx6srkmwbayaqy-appflowy-0.10.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7dmqxlim8vf2f1bgmryfw8fzyi0was2i-appflowy-0.10.2
error: Cannot build '/nix/store/m27fkff2qlx59pbw647i3k4snaxbqdyc-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wp5wn2sz810c2pkfsqn007vpfx1l686p-review-shell
1 package failed to build:
appflowy

error: build log of '/nix/store/gvkkyabv6lxifv0ay7jx6srkmwbayaqy-appflowy-0.10.2.drv^*' is not available
error: build log of '/nix/store/7dmqxlim8vf2f1bgmryfw8fzyi0was2i-appflowy-0.10.2' is not available
```
