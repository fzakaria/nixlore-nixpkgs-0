From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dia
Date: Fri, 24 Jul 2026 07:17:17 +0000
Message-ID: <545149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545149
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Just build dia (or use `nix run nixpkgs#dia`).

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339131997

### Relevant log output
```console
FAILED: [code=1] plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o 
g++ -Iplug-ins/libpdf_filter.so.p -Iplug-ins -I../plug-ins -Ilib -I../lib -I. -I.. -I/nix/store/ry3k784adgykl9wbi6rj5fms6f71l6gy-glib-2.88.1-dev/include -I/nix/store/ry3k784adgykl9wbi6rj5fms6f71l6gy-glib-2.88.1-dev/include/glib-2.0 -I/nix/store/lvvc8c7g8ai1k7y6kzsgvqb8a7kk2kf6-glib-2.88.1/lib/glib-2.0/include -I/nix/store/c0aknb3309z44jvz8yc1aifn9ga1kh6n-zlib-1.3.2-dev/include -I/nix/store/f4jkjdc0w518xzm7qnjh27v38b25d3cl-gdk-pixbuf-2.44.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/pdx85lx4ndlgzy281d086vfwj7h7dwkc-cairo-1.18.4-dev/include/cairo -I/nix/store/ahbvjrk7nnz0xr311c4q6vaxiyayiq1k-freetype-2.14.3-dev/include/freetype2 -I/nix/store/ahbvjrk7nnz0xr311c4q6vaxiyayiq1k-freetype-2.14.3-dev/include -I/nix/store/90j55ls59lzgiad53n1xaj59ng1sbiqh-gtk+3-3.24.52-dev/include/gtk-3.0 -I/nix/store/l0cc2lnn7pp0p3nr1f7ym78024fl178d-at-spi2-core-2.60.4-dev/include/atk-1.0 -I/nix/store/mky8x9cga650l5r62sd44nfy26ss3w1g-pango-1.57.1-dev/include/pango-1.0 -I/nix/store/zshkcvmagklmnja44yli04smq7jqxv4a-harfbuzz-13.2.1-dev/include/harfbuzz -I/nix/store/gbmgv3xf3nklcb2jgibnakb1cybw9ikg-libxml2-2.15.3-dev/include/libxml2 -I/nix/store/knignz12wbj8jsln2jrmdqvhzp2j720r-graphene-1.10.8-dev/include/graphene-1.0 -I/nix/store/la88j9v1ka4gbikn504npbfz2y4fnb0b-graphene-1.10.8/lib/graphene-1.0/include -I/nix/store/kd8h5vnmhwk8hzkpjckl96lwfyvqp1ds-xpm-pixbuf-0-unstable-2024-05-24/include -I/nix/store/40lvi5h0xq0mf2sj1qrdcnqqyrpjq4s7-poppler-glib-26.06.0-dev/include/poppler -I/nix/store/40lvi5h0xq0mf2sj1qrdcnqqyrpjq4s7-poppler-glib-26.06.0-dev/include/poppler/cpp -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu++20 -DGDK_VERSION_MIN_REQUIRED=GDK_VERSION_3_8 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_76 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_76 -DGSEAL_ENABLE -fPIC -mfpmath=sse -msse -msse2 -pthread -MD -MQ plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o -MF plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o.d -o plug-ins/libpdf_filter.so.p/pdf_pdf-import.cpp.o -c ../plug-ins/pdf/pdf-import.cpp
../plug-ins/pdf/pdf-import.cpp: In member function 'virtual bool DiaOutputDev::checkPageSlice(Page*, double, double, int, bool, bool, int, int, int, int, bool, bool (*)(void*), void*, bool (*)(Annot*, void*), void*)':
../plug-ins/pdf/pdf-import.cpp:96:53: error: cannot convert 'const PDFRectangle' to 'const PDFRectangle*' in initialization
   96 |     const PDFRectangle *mediaBox = page->getMediaBox();
      |                                    ~~~~~~~~~~~~~~~~~^~
      |                                                     |
      |                                                     const PDFRectangle
../plug-ins/pdf/pdf-import.cpp:97:52: error: cannot convert 'const PDFRectangle' to 'const PDFRectangle*' in initialization
   97 |     const PDFRectangle *clipBox = page->getCropBox ();
      |                                   ~~~~~~~~~~~~~~~~~^~
      |                                                    |
      |                                                    const PDFRectangle
../plug-ins/pdf/pdf-import.cpp: In member function 'void DiaOutputDev::setDefaultCTM(double*)':
../plug-ins/pdf/pdf-import.cpp:135:31: error: cannot convert 'double*' to 'const std::array<double, 6>&'
  135 |     OutputDev::setDefaultCTM (ctm);
      |                               ^~~
      |                               |
      |                               double*
In file included from ../plug-ins/pdf/pdf-import.cpp:36:
/nix/store/40lvi5h0xq0mf2sj1qrdcnqqyrpjq4s7-poppler-glib-26.06.0-dev/include/poppler/OutputDev.h:123:61: note: initializing argument 1 of 'virtual void OutputDev::setDefaultCTM(const std::array<double, 6>&)'
  123 |     virtual void setDefaultCTM(const std::array<double, 6> &ctm);
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~
../plug-ins/pdf/pdf-import.cpp: In member function 'virtual void DiaOutputDev::updateFont(GfxState*)':
../plug-ins/pdf/pdf-import.cpp:378:24: warning: bitwise operation between different enumeration types 'DiaFontFamily' and 'DiaFontSlant' is deprecated [-Wdeprecated-enum-enum-conversion]
  377 |     DiaFontStyle style = (f->isSerif() ? DIA_FONT_SERIF : DIA_FONT_SANS)
      |                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  378 |                        | (f->isItalic() ? DIA_FONT_ITALIC : DIA_FONT_NORMAL)
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../plug-ins/pdf/pdf-import.cpp: In member function 'void DiaOutputDev::drawImage(GfxState*, Object*, Stream*, int, int, GfxImageColorMap*, bool, int*, bool)':
../plug-ins/pdf/pdf-import.cpp:878:36: error: cannot convert 'const std::array<double, 6>' to 'const double*' in initialization
  878 |   const double *ctm = state->getCTM();
      |                       ~~~~~~~~~~~~~^~
      |                                    |
      |                                    const std::array<double, 6>
../plug-ins/pdf/pdf-import.cpp:903:14: error: 'class ImageStream' has no member named 'reset'
  903 |       imgStr.reset(); // otherwise getLine() is crashing right away
      |              ^~~~~
[401/573] Compiling C object plug-ins/libsvg_filter.so.p/svg_svg-import.c.o
ninja: build stopped: subcommand failed.
```
### Additional context

This is most likely a result of a poppler update. The latest version of the repo in the GNOME GitLab has these [relevant lines](https://gitlab.gnome.org/GNOME/dia/-/blob/master/plug-ins/pdf/pdf-import.cpp?ref_type=heads#L911):
```cpp
#if POPPLER_VERSION_MAJOR > 25
      imgStr.rewind(); // otherwise getLine() is crashing right away
#else
      imgStr.reset(); // otherwise getLine() is crashing right away
#endif
```
I'm not sure if we should just update dia to a more recent version (and backport it) or fix the problem in the same vein?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260716.4382ed2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/pmidden/.config/nix/nix.conf:/home/pmidden/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/pmidden/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/pmidden/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/pmidden/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lpvisrx9j2l4rrd6wd8p5152kr9f41rn-lix-2.95.2/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/l04zqfll8qf058bcdbmfq1vnlrc24p4l-source`

### Notify maintainers

@raskin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545149
