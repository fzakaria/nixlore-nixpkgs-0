From: "GBHU753" <GBHU753@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Wed, 15 Oct 2025 11:13:00 +0000
Message-ID: <449689.c3405900691@nixpkgs.nixlore.dev>
In-Reply-To: <449689@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#issuecomment-3405900691
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing using this:
```
inputs = {
  nixpkgs-gtk.url = "github:matteo-pacini/nixpkgs/gtk3-clang-fixes-2";
  zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs-gtk";
    };
};
```
I'm still getting:
```
       > FAILED: [code=1] docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o
       > clang -Idocs/tools/doc-shooter.p -Idocs/tools -I../docs/tools -I. -I.. -Igdk -I../gdk -Igtk -I../gtk -I../tests -Igdk/x11 -I../gdk/x11 -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/yhl8qmck6nmll6kcl83xsmw01ymlhwpb-glib-2.84.4/lib/glib-2.0/include -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/gio-unix-2.0 -I/nix/store/2wsfr9fm6xzy0nrmisxdb01si4d1lyd4-cairo-1.18.4-dev/include/cairo -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include -I/nix/store/ip3idsqcapp5yna11fm7ggvpvf8sw33n-pango-1.56.3-dev/include/pango-1.0 -I/nix/store/w8zf8vl7gbjgpjn8d30bv83ivdcpxm9m-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/jxw17p0zgbsl58qn711g6rsf8wgliclz-fontconfig-2.17.1-dev/include -I/nix/store/i9372zki5yqmsb16q1snlpi1sg064pm6-fribidi-1.0.16-dev/include/fribidi -I/nix/store/5r72p05mricmydc7n0srgkdj5z6lawxi-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/pmly14n540g9jw8zsbp6j48wqvbdq226-at-spi2-core-2.56.2-dev/include/atk-1.0 -I/nix/store/xvpzmlsn83jw0wkj4wkh1ldxx64s7n0f-libepoxy-1.5.10-dev/include -I/nix/store/51wg1n8kdlpyfb934yg609793c4ilsva-xorgproto-2024.1/include -I/nix/store/vz2145aibxnz34p1rn0k5anf7ymh147h-libXi-1.8.2-dev/include -I/nix/store/4k0bizp942g6ki03xr01d9w0w5m04406-libx11-1.8.12-dev/include -I/nix/store/pmly14n540g9jw8zsbp6j48wqvbdq226-at-spi2-core-2.56.2-dev/include/at-spi2-atk/2.0 -I/nix/store/82i2190vkjz9h3gl9kdmsc2vcdv9i4qs-libxrender-0.9.12-dev/include -I/nix/store/dffggwafgqzz0nb72hs448p22rq1zbij-libxext-1.3.6-dev/include -I/nix/store/1qn0i7v6djkqj1pb0cwhg9qs7kbxhijn-libxcursor-1.2.3-dev/include -I/nix/store/73dbqj4mq5dgrf3lcfswv9xqvb2q6917-libxfixes-6.0.1-dev/include -I/nix/store/hsywr8bmyr0aj0i8npx215nv0wfhx2bx-libXdamage-1.1.6-dev/include -I/nix/store/3611ab5a4i6rzqkn2s4c2yk5lk9l5cpy-libXcomposite-0.4.6-dev/include -I/nix/store/2qllrazs8hgcz40ik33ah3gxpq3jkza7-libxrandr-1.5.4-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -DG_LOG_USE_STRUCTURED=1 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_56 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_58 '-DGTK_VERSION="3.24.49"' -D_GNU_SOURCE -MD -MQ docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o -MF docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o.d -o docs/tools/doc-shooter.p/.._.._tests_gtkgears.c.o -c ../tests/gtkgears.c
       > ../tests/gtkgears.c:309:5: error: call to undeclared library function 'sincos' with type 'void (double, double *, double *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   309 |     sincos(i * 2.0 * G_PI / teeth + da * 0, &s[0], &c[0]);
       >       |     ^
       > ../tests/gtkgears.c:309:5: note: include the header <math.h> or explicitly provide a declaration for 'sincos'
```
Am I doing something incorrectly?
