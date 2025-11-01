From: "retblast" <retblast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dia
Date: Sat, 01 Nov 2025 00:52:04 +0000
Message-ID: <457403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457403
X-GitHub-Login: retblast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Try to build it
2. Fail

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/311354082

### Relevant log output
```console
[503/550] Compiling C object plug-ins/libsvg_filter.so.p/svg_svg-import.c.o
../plug-ins/svg/svg-import.c: In function 'import_memory_svg':
../plug-ins/svg/svg-import.c:2104:23: warning: initialization discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
 2104 |     xmlErrorPtr err = xmlGetLastError ();
      |                       ^~~~~~~~~~~~~~~
[504/550] Linking target plug-ins/libpstricks_filter.so
[505/550] Linking target plug-ins/libxfig_filter.so
[506/550] Linking target plug-ins/libsvg_filter.so
[507/550] Merging translations for data/org.gnome.Dia.appdata.xml
[508/550] Compiling C++ object plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o
FAILED: [code=1] plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o 
g++ -Iplug-ins/libpdf_filter.so.p -Iplug-ins -I../plug-ins -Ilib -I../lib -I. -I.. -I/nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/include -I/nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/4z66ad4phbjkmkb8h0cyr6pls8q9l84a-glib-2.84.4/lib/glib-2.0/include -I/nix/store/1czky7inzmyir9421d8aybahp51lf2ds-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/yymvayky8kkrhd3hback947v1x2fgafx-gtk+3-3.24.49-dev/include/gtk-3.0 -I/nix/store/fxkq0ghfhxh81d2r6hy5mn7r8ng3rgw1-at-spi2-core-2.56.2-dev/include/atk-1.0 -I/nix/store/qzl1rm9n79k7019r0mm5cxvgy5h28lfi-cairo-1.18.4-dev/include/cairo -I/nix/store/104x1y8lq59bnmh71vcvym57grcdzc9b-freetype-2.13.3-dev/include/freetype2 -I/nix/store/104x1y8lq59bnmh71vcvym57grcdzc9b-freetype-2.13.3-dev/include -I/nix/store/8xd82yxllimranyhgx3372c16iydxgsa-pango-1.56.4-dev/include/pango-1.0 -I/nix/store/izaxd55idp7vqyxsw8kci0y4d12zbc7h-harfbuzz-12.1.0-dev/include/harfbuzz -I/nix/store/84gc8zg2q3hamdkr6mx7a4fap4ma86v3-libxml2-2.15.0-dev/include/libxml2 -I/nix/store/hwqbid7b85dfdvyj0ckgi2c6a4ir653q-zlib-1.3.1-dev/include -I/nix/store/jbg4x930kfzpjfrw239y78bl6df4i8xw-graphene-1.10.8-dev/include/graphene-1.0 -I/nix/store/wginc6v2hlms1fljpaxsgr4fjf5lxmky-graphene-1.10.8/lib/graphene-1.0/include -I/nix/store/yzmj2l5jhjgryyv74gsm6967i068n19l-poppler-glib-25.10.0-dev/include/poppler -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu++17 -DGDK_VERSION_MIN_REQUIRED=GDK_VERSION_3_8 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_70 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_70 -DGSEAL_ENABLE -std=c++20 -fPIC -mfpmath=sse -msse -msse2 -pthread -MD -MQ plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o -MF plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o.d -o plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o -c ../plug-ins/pdf/pdf-import.cpp
../plug-ins/pdf/pdf-import.cpp: In member function 'virtual void DiaOutputDev::updateFont(GfxState*)':
../plug-ins/pdf/pdf-import.cpp:347:24: warning: bitwise operation between different enumeration types 'DiaFontFamily' and 'DiaFontSlant' is deprecated [-Wdeprecated-enum-enum-conversion]
  346 |     DiaFontStyle style = (f->isSerif() ? DIA_FONT_SERIF : DIA_FONT_SANS)
      |                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  347 |                        | (f->isItalic() ? DIA_FONT_ITALIC : DIA_FONT_NORMAL)
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../plug-ins/pdf/pdf-import.cpp:368:40: error: cannot convert 'const std::array<double, 6>' to 'const double*' in initialization
  368 |     const double *fm = f->getFontMatrix();
      |                        ~~~~~~~~~~~~~~~~^~
      |                                        |
      |                                        const std::array<double, 6>
../plug-ins/pdf/pdf-import.cpp: In member function 'void DiaOutputDev::drawString(GfxState*, GooString*)':
../plug-ins/pdf/pdf-import.cpp:728:16: error: 'class GooString' has no member named 'getLength'
  728 |   int len = s->getLength();
      |                ^~~~~~~~~
../plug-ins/pdf/pdf-import.cpp: In member function 'void DiaOutputDev::drawImage(GfxState*, Object*, Stream*, int, int, GfxImageColorMap*, bool, int*, bool)':
../plug-ins/pdf/pdf-import.cpp:845:19: warning: ignoring return value of 'bool ImageStream::reset()', declared with attribute 'nodiscard' [-Wunused-result]
  845 |       imgStr.reset(); // otherwise getLine() is crashing right away
      |       ~~~~~~~~~~~~^~
In file included from /nix/store/yzmj2l5jhjgryyv74gsm6967i068n19l-poppler-glib-25.10.0-dev/include/poppler/Object.h:614,
                 from /nix/store/yzmj2l5jhjgryyv74gsm6967i068n19l-poppler-glib-25.10.0-dev/include/poppler/OutputDev.h:43,
                 from ../plug-ins/pdf/pdf-import.cpp:36:
/nix/store/yzmj2l5jhjgryyv74gsm6967i068n19l-poppler-glib-25.10.0-dev/include/poppler/Stream.h:474:24: note: declared here
  474 |     [[nodiscard]] bool reset();
      |                        ^~~~~
[509/550] Merging translations for sheets/Circuit.sheet
[510/550] Merging translations for data/org.gnome.Dia.desktop
[511/550] Merging translations for sheets/FS.sheet
[512/550] Merging translations for sheets/chronogram.sheet
[513/550] Merging translations for sheets/UML.sheet
[514/550] Merging translations for sheets/Pneumatic.sheet
[515/550] Merging translations for sheets/network.sheet
[516/550] Merging translations for sheets/Electric.sheet
[517/550] Merging translations for sheets/sybase.sheet
[518/550] Compiling C object plug-ins/libvdx_filter.so.p/vdx_vdx-xml.c.o
../plug-ins/vdx/vdx-xml.c: In function 'vdx_write_object':
../plug-ins/vdx/vdx-xml.c:3429:28: warning: variable 'vdxText' set but not used [-Wunused-but-set-variable]
 3429 |     const struct vdx_Text *vdxText;
      |                            ^~~~~~~
../plug-ins/vdx/vdx-xml.c:3422:30: warning: variable 'vdxShapes' set but not used [-Wunused-but-set-variable]
 3422 |     const struct vdx_Shapes *vdxShapes;
      |                              ^~~~~~~~~
[519/550] Merging translations for sheets/Contact.sheet
[520/550] Merging translations for sheets/ER.sheet
[521/550] Merging translations for sheets/SADT.sheet
[522/550] Merging translations for sheets/GRAFCET.sheet
[523/550] Merging translations for sheets/Flowchart.sheet
ninja: build stopped: subcommand failed.
```
### Additional context

Finding the maintainer was incredibly hard. Searching "dia" on the nixpkgs package search yielded nothing about the package itself, i had to use the nix repl...

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@7c6f434c

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457403
