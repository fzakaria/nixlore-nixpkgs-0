From: "Romain Clement" <git@romain-clement.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cnijfilter_3_40: init at 3.40
Date: Thu, 10 Sep 2026 22:33:10 +0000
Message-ID: <562006.patch.22669b83d3a7@nixpkgs.nixlore.dev>
In-Reply-To: <562006@nixpkgs.nixlore.dev>
References: <562006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562006/commits/22669b83d3a78490a1e89ee0686dbe7552c894f9
X-GitHub-Login: rclement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Canon's official Linux CUPS driver for the MP250, MP280, MP495,
MG5100, MG5200, iP4800, MG6100 and MG8100 series. Notably makes the
MP280 usable, since Gutenprint's generic driver produces washed-out
colors on it and the real color-management logic (prebuilt binary
blob, no source available) only ships inside this driver.

Complements the existing cnijfilter_2_80/cnijfilter_4_00 packages,
which cover different, non-overlapping sets of printer models from
separate Canon source drops.

Assisted-by: Claude Code, Claude Sonnet 5
---
 pkgs/by-name/cn/cnijfilter_3_40/package.nix   | 231 ++++++++++++++++++
 .../patches/cn-ppd-support-mp280.patch        |  64 +++++
 .../patches/cngrayscale-boolean-fix.patch     |  21 ++
 .../patches/compilation-fixes-2024-11-06.diff | 171 +++++++++++++
 .../patches/configure-fixes.patch             | 109 +++++++++
 .../cnijfilter_3_40/patches/cups-fixes.patch  | 148 +++++++++++
 .../patches/glibc-deprecated-fix.patch        |  12 +
 .../patches/libpng15-jmpbuf.patch             |  12 +
 8 files changed, 768 insertions(+)
 create mode 100644 pkgs/by-name/cn/cnijfilter_3_40/package.nix
 create mode 100644 pkgs/by-name/cn/cnijfilter_3_40/patches/cn-ppd-support-mp280.patch
 create mode 100644 pkgs/by-name/cn/cnijfilter_3_40/patches/cngrayscale-boolean-fix.patch
 create mode 100644 pkgs/by-name/cn/cnijfilter_3_40/patches/compilation-fixes-2024-11-06.diff
 create mode 100644 pkgs/by-name/cn/cnijfilter_3_40/patches/configure-fixes.patch
 create mode 100644 pkgs/by-name/cn/cnijfilter_3_40/patches/cups-fixes.patch
 create mode 100644 pkgs/by-name/cn/cnijfilter_3_40/patches/glibc-deprecated-fix.patch
 create mode 100644 pkgs/by-name/cn/cnijfilter_3_40/patches/libpng15-jmpbuf.patch

diff --git a/pkgs/by-name/cn/cnijfilter_3_40/package.nix b/pkgs/by-name/cn/cnijfilter_3_40/package.nix
new file mode 100644
index 000000000000..1f09b103993a
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_3_40/package.nix
@@ -0,0 +1,231 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoconf,
+  automake,
+  libtool,
+  cups,
+  popt,
+  libpng,
+  libtiff,
+  gtk2,
+  ghostscript,
+  patchelf,
+}:
+
+/*
+  Canon's own Linux CUPS driver, built from Canon's official source
+  release. Modeled directly on nixpkgs' existing cnijfilter_2_80 /
+  cnijfilter_4_00 packages: cnijfilter versions are named after the
+  source drop, not a single printer, because one tarball's
+  `ppd`/`cnijfilter` components support several models selected via
+  --program-suffix. This version (3.40-1) covers the MP250, MP280,
+  MP495, MG5100, MG5200, iP4800, MG6100 and MG8100 series -- notably
+  it's what makes the MP280 usable, since Gutenprint's generic driver
+  produces washed-out colors on it and the real color-management
+  logic (libcnbpcmcm, prebuilt binary blob, no source available) only
+  ships inside this driver.
+
+  Important note about versions: like cnijfilter_2_80/cnijfilter_4_00,
+  the version indicates which printers are supported, not a normal
+  upstream release train. This package should not be "upgraded" in
+  the usual way -- a newer source drop supporting different printers
+  should be added as a separate `cnijfilter_X_YY` package instead.
+*/
+stdenv.mkDerivation {
+  pname = "cnijfilter";
+  version = "3.40";
+
+  src = fetchurl {
+    url = "https://gdlp01.c-wss.com/gds/0/0100003020/01/cnijfilter-source-3.40-1.tar.gz";
+    sha256 = "0ylapgzwrc51vlilmw4zv210ws049745rqsf7v68m7hs975d8pd9";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # Fixes `configure`/autoconf/automake macros for modern autotools
+    # (the upstream release ships 2010-era generated files that no
+    # longer regenerate cleanly).
+    ./patches/configure-fixes.patch
+    # Adapts the CUPS backend/filter code to newer libcups APIs.
+    ./patches/cups-fixes.patch
+    # Adds the Quality/Density/Contrast/RenderIntent/Grayscale/Cartridge
+    # PPD options for the MP280 specifically (only the model the
+    # patch author owns and could test); from
+    # https://aur.archlinux.org/packages/cnijfilter-mp280 (Arch's
+    # per-model package built from the same upstream source). Other
+    # supported models don't get the same PPD tuning yet -- adding it
+    # for them is a good follow-up contribution for owners of those
+    # printers.
+    ./patches/cn-ppd-support-mp280.patch
+    # Fixes a boolean PPD option that upstream's cngrayscale handling
+    # gets wrong.
+    ./patches/cngrayscale-boolean-fix.patch
+    # Fixes deprecated glibc APIs removed by modern glibc versions.
+    ./patches/glibc-deprecated-fix.patch
+    # Miscellaneous fixes for compiling this 2010-era source with a
+    # modern GCC/toolchain.
+    ./patches/compilation-fixes-2024-11-06.diff
+    # cnijfilter/src/bjfimage.c accesses png_ptr->jmpbuf directly,
+    # which libpng >= 1.5 made opaque; use the png_jmpbuf() accessor
+    # macro instead. Same fix as nixpkgs' cnijfilter_2_80
+    # (patches/libpng15.patch).
+    ./patches/libpng15-jmpbuf.patch
+  ];
+
+  postPatch = ''
+    # These two backend dirs hardcode /usr/lib/cups/backend rather than
+    # following --prefix.
+    sed -i "s|/usr/lib/cups/backend|$out/lib/cups/backend|" backend/src/Makefile.am
+    sed -i "s|/usr/lib/cups/backend|$out/lib/cups/backend|" backendnet/backend/Makefile.am
+
+    # Same story for the BSCC network-config lookup path.
+    sed -i "s|/usr/lib/bjlib/|$out/lib/bjlib/|" backend/src/cnij_backend_common.c
+
+    # cngpij shells out to a hardcoded /usr/bin/lpr.
+    sed -i "s|/usr/bin/lpr|${cups}/bin/lpr|" cngpij/cngpij/bjcups.c
+
+    # pstocanonij shells out to gs (via a "GS_PATH"/"GS_BIN" #define pair)
+    # to rasterize embedded images -- also hardcoded to /usr/bin.
+    sed -i 's|#define GS_PATH\s*"/usr/bin"|#define GS_PATH "${ghostscript}/bin"|' \
+      pstocanonij/filter/pstocanonij.c
+  '';
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+  ];
+
+  buildInputs = [
+    cups
+    popt
+    libpng
+    libtiff
+    gtk2
+  ];
+
+  # This is 2010-era C; modern GCC's default C standard chokes on it.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu90";
+
+  # This source ships its own top-level Makefile that just loops `make`
+  # over a fixed dir list (including components we deliberately don't
+  # build, like the ink-monitor GUI tools) -- genericBuild's default
+  # build/install phases would invoke it, so build/install every
+  # component explicitly instead and never touch that top-level Makefile.
+  dontBuild = true;
+
+  configurePhase = ''
+    runHook preConfigure
+
+    ( cd libs && ./autogen.sh --prefix=$out )
+    ( cd cngpij && ./autogen.sh --prefix=$out --enable-progpath=$out/bin )
+    ( cd pstocanonij && ./autogen.sh --prefix=$out --enable-progpath=$out/bin )
+    ( cd backend && ./autogen.sh --prefix=$out )
+    ( cd backendnet && ./autogen.sh --prefix=$out )
+
+    runHook postConfigure
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/cups/filter $out/share/cups/model
+
+    for d in libs cngpij pstocanonij backend backendnet; do
+      make -C "$d"
+      make -C "$d" install
+    done
+
+    # ppd/ and cnijfilter/ are rebuilt once per supported model, selected
+    # by --program-suffix (each pass produces a differently-named
+    # ppd/binary, e.g. cifmp280 + canonmp280.ppd).
+    for pr in mp250 mp280 mp495 mg5100 mg5200 ip4800 mg6100 mg8100; do
+      ( cd ppd
+        ./autogen.sh --prefix=$out --program-suffix=$pr
+        make clean
+        make
+        make install )
+
+      ( cd cnijfilter
+        # --enable-libpath is supposed to bake this path in via
+        # AC_DEFINE_UNQUOTED(XBJLIBPATH, ...) + config.h, but modern
+        # autoheader doesn't generate a template for this codebase's
+        # legacy acconfig.h-based defines, so config.h ends up empty and
+        # XBJLIBPATH is left as a literal, unexpanded macro name at
+        # runtime ("Error: invalid printer model name", since it can't
+        # find its own cif<model>.conf). Define it directly as a
+        # compiler flag instead, which doesn't depend on autoheader.
+        #
+        # The path itself must be /var/lib/cups/path/lib/bjlib, NOT
+        # $out/lib/bjlib: some fixed-size stack buffer in this 2010-era
+        # code overflows on a full Nix store path (~68 chars vs. the
+        # ~15-char "/usr/lib/bjlib" it was sized for), corrupting the
+        # stack (observed smashing %rbp with path bytes) and crashing
+        # with SIGBUS inside libcnbpess's BJESExpire at end of job.
+        # /var/lib/cups/path is a short, stable symlink NixOS's cups
+        # module already maintains into the merged driver environment
+        # (see nixpkgs' cnijfilter_2_80/cnijfilter_4_00, which use the
+        # same path for the same reason).
+        ./autogen.sh --prefix=$out --program-suffix=$pr \
+          --enable-libpath=/var/lib/cups/path/lib/bjlib --enable-binpath=$out/bin \
+          CPPFLAGS="-DXBJLIBPATH=/var/lib/cups/path/lib/bjlib"
+        make clean
+        make
+        make install )
+    done
+
+    # Per-model color/paper/quality database and Canon's proprietary
+    # color-management shared libraries (prebuilt, no source), one set
+    # per model directory: 356=mp250 369=mp495 370=mp280 373=mg5100
+    # 374=mg5200 375=ip4800 376=mg6100 377=mg8100.
+    mkdir -p $out/lib/bjlib
+    for pr_id in 356 369 370 373 374 375 376 377; do
+      install -m444 "$pr_id"/database/* $out/lib/bjlib/
+      install -m755 "$pr_id"/libs_bin64/*.so.* $out/lib/
+    done
+    install -m755 com/libs_bin64/*.so.* $out/lib/
+
+    # Those libraries load each other by soname at runtime; give them an
+    # rpath pointing at their siblings and the unsuffixed symlink each
+    # expects to dlopen.
+    (
+      cd $out/lib
+      for so_file in *.so.*; do
+        ln -s "$so_file" "''${so_file%.so.*}.so"
+        patchelf --set-rpath $out/lib "$so_file"
+      done
+    )
+
+    install -Dm444 LICENSE-cnijfilter-3.40EN.txt \
+      $out/share/licenses/cnijfilter/LICENSE-cnijfilter-3.40EN.txt
+
+    runHook postInstall
+  '';
+
+  # nixpkgs' cnijfilter_2_80 disables the standard autoPatchelf/shrink-rpath
+  # pass here for the same reason: some of these libraries dlopen each
+  # other without listing it in DT_NEEDED, and shrink-rpath would strip
+  # the very rpath entries that make that work.
+  dontPatchELF = true;
+
+  # Fortify hardening crashes this filter at print time -- see
+  # https://github.com/NixOS/nixpkgs/issues/276125 (same crash, same
+  # driver family, hit on cnijfilter_2_80).
+  hardeningDisable = [ "fortify3" ];
+
+  meta = {
+    description = "Canon InkJet printer drivers for the MP250, MP280, MP495, MG5100, MG5200, iP4800, MG6100 and MG8100 series";
+    homepage = "http://support-au.canon.com.au/contents/AU/EN/0100302002.html";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ rclement ];
+  };
+}
diff --git a/pkgs/by-name/cn/cnijfilter_3_40/patches/cn-ppd-support-mp280.patch b/pkgs/by-name/cn/cnijfilter_3_40/patches/cn-ppd-support-mp280.patch
new file mode 100644
index 000000000000..7547d06248f5
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_3_40/patches/cn-ppd-support-mp280.patch
@@ -0,0 +1,64 @@
+--- a/ppd/canonmp280.ppd	2010-03-10 03:16:28.000000000 +0100
++++ b/ppd/canonmp280.ppd	2026-09-08 00:49:58.828970335 +0200
+@@ -167,6 +167,61 @@
+ *CNExtension 3/3: "<</CNExtension(3)>>setpagedevice"
+ *CloseUI: *CNExtension
+ 
++*OpenUI *CNQuality/Quality: PickOne
++*DefaultCNQuality: 3
++*CNQuality 2/Fine: ""
++*CNQuality 3/Normal: ""
++*CloseUI: *CNQuality
++
++*OpenUI *CNDensity/Density: PickOne
++*DefaultCNDensity: 0
++*CNDensity -50/-50: ""
++*CNDensity -40/-40: ""
++*CNDensity -30/-30: ""
++*CNDensity -20/-20: ""
++*CNDensity -10/-10: ""
++*CNDensity 0/0: ""
++*CNDensity 10/10: ""
++*CNDensity 20/20: ""
++*CNDensity 30/30: ""
++*CNDensity 40/40: ""
++*CNDensity 50/50: ""
++*CloseUI: *CNDensity
++
++*OpenUI *CNContrast/Contrast: PickOne
++*DefaultCNContrast: 0
++*CNContrast -50/-50: ""
++*CNContrast -40/-40: ""
++*CNContrast -30/-30: ""
++*CNContrast -20/-20: ""
++*CNContrast -10/-10: ""
++*CNContrast 0/0: ""
++*CNContrast 10/10: ""
++*CNContrast 20/20: ""
++*CNContrast 30/30: ""
++*CNContrast 40/40: ""
++*CNContrast 50/50: ""
++*CloseUI: *CNContrast
++
++*OpenUI *CNRenderIntent/Rendering Intent: PickOne
++*DefaultCNRenderIntent: Vivid
++*CNRenderIntent Photo/Photo: ""
++*CNRenderIntent Vivid/Vivid: ""
++*CloseUI: *CNRenderIntent
++
++*OpenUI *CNGrayscale/Grayscale: Boolean
++*DefaultCNGrayscale: False
++*CNGrayscale True/True: ""
++*CNGrayscale False/False: ""
++*CloseUI: *CNGrayscale
++
++*OpenUI *CNCartridge/Ink Cartridge: PickOne
++*DefaultCNCartridge: BkColor
++*CNCartridge BkColor/Both: ""
++*CNCartridge Bk/Black Only: ""
++*CNCartridge Color/Color Only: ""
++*CloseUI: *CNCartridge
++
+ *DefaultImageableArea: A4
+ *ImageableArea Letter: "18.14 14.17 594.14 783.50"
+ *ImageableArea Letter.bl: "0 0 612 792"
diff --git a/pkgs/by-name/cn/cnijfilter_3_40/patches/cngrayscale-boolean-fix.patch b/pkgs/by-name/cn/cnijfilter_3_40/patches/cngrayscale-boolean-fix.patch
new file mode 100644
index 000000000000..6f4314400391
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_3_40/patches/cngrayscale-boolean-fix.patch
@@ -0,0 +1,21 @@
+--- a/pstocanonij/filter/pstocanonij.c	2010-02-23 04:57:49.000000000 +0100
++++ b/pstocanonij/filter/pstocanonij.c	2026-09-08 07:02:45.713666015 +0200
+@@ -1064,6 +1064,18 @@
+ 				if( !strcasecmp(value, "True") )
+ 					param_list_add(&p_list, opt_key, "", 1);	/* not overwrite */
+ 			}
++			/* CNGrayscale: like Duplex, --grayscale is a bare flag (no
++			   argument) in cifXXXX's option parser, so only emit it when
++			   the PPD boolean is True. Passing the value through like a
++			   normal option (the default "else" branch below) leaves a
++			   stray "true"/"false" token on cifXXXX's command line, which
++			   it then misreads as an input filename instead of reading
++			   the raster data from stdin -- silently producing no output. */
++			else if( !strcmp(p_cups_opt->name, "CNGrayscale") )
++			{
++				if( !strcasecmp(value, "True") )
++					param_list_add(&p_list, opt_key, "", 1);
++			}
+ 			else
+ 			{
+ 				/* Ver.2.90ÅFfor Borderless */
diff --git a/pkgs/by-name/cn/cnijfilter_3_40/patches/compilation-fixes-2024-11-06.diff b/pkgs/by-name/cn/cnijfilter_3_40/patches/compilation-fixes-2024-11-06.diff
new file mode 100644
index 000000000000..7796f20ce8de
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_3_40/patches/compilation-fixes-2024-11-06.diff
@@ -0,0 +1,171 @@
+diff --git a/cngpij/cngpij/bjcups.c b/cngpij/cngpij/bjcups.c
+index b2bce88..e2582bf 100755
+--- a/cngpij/cngpij/bjcups.c
++++ b/cngpij/cngpij/bjcups.c
+@@ -718,8 +718,8 @@ static short getDeviceURI( char *pDestName, char *pDeviceURI, short bufSize)
+ 					*pResponse;					// Pointer to CUPS IPP response.
+ 	ipp_attribute_t	*pAttribute;				// Pointer to CUPS attributes.
+ 	cups_lang_t		*pLanguage;					// Pointer to language.
+-	char			*pPrinter = NULL;			// Pointer to printer name.
+-	char			*pDUri = NULL;				// Pointer to Device uri.
++	const char		*pPrinter = NULL;			// Pointer to printer name.
++	const char		*pDUri = NULL;				// Pointer to Device uri.
+ 	short			retVal = -1;	// Return value.
+ /*** Parameters end ***/
+ 	
+@@ -750,7 +750,7 @@ static short getDeviceURI( char *pDestName, char *pDeviceURI, short bufSize)
+ 
+ 				while (pAttribute != NULL) {
+ 					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
+-						pAttribute = ippNextAttribute(pAttribute);
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+@@ -758,12 +758,12 @@ static short getDeviceURI( char *pDestName, char *pDeviceURI, short bufSize)
+ 					
+ 					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_PRINTER) {
+ 						if (strcmp(ippGetName(pAttribute), "printer-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
+-							pPrinter = ippGetString(pAttribute, 0, "");
++							pPrinter = ippGetString(pAttribute, 0, NULL);
+ 						}
+ 						if (strcmp(ippGetName(pAttribute), "device-uri") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_URI) {
+-							pDUri = ippGetString(pAttribute, 0, "");
++							pDUri = ippGetString(pAttribute, 0, NULL);
+ 						}
+-						pAttribute = ippNextAttribute(pAttribute);
++						pAttribute = ippNextAttribute(pResponse);
+ 					}
+ 
+ 					if (strcasecmp(pDestName, pPrinter) == 0) {
+@@ -772,14 +772,14 @@ static short getDeviceURI( char *pDestName, char *pDeviceURI, short bufSize)
+ 					}
+ 					
+ 					if (pAttribute != NULL)
+-						 pAttribute = ippNextAttribute(pAttribute);
++						 pAttribute = ippNextAttribute(pResponse);
+ 				}
+ 			}
+ 			
+ 			ippDelete(pResponse);
+ 		}
+ 		else {
+-			pDeviceURI = '\0';
++			*pDeviceURI = '\0';
+ 			goto onErr;
+ 		}
+ 		
+diff --git a/cngpij/cngpij/getipc.c b/cngpij/cngpij/getipc.c
+index 4855a25..4b1d505 100755
+--- a/cngpij/cngpij/getipc.c
++++ b/cngpij/cngpij/getipc.c
+@@ -40,7 +40,7 @@ int GetIPCData(LPIPCU pipc, char *sname)
+ 	int server_fd;
+ 	int client_fd;
+ 	char buf[128];
+-	size_t len;
++	socklen_t len;
+ 	short ret = RET_ERROR;
+ 
+ 	if( (server_fd = socket(PF_UNIX, SOCK_STREAM, 0)) < 0 )
+diff --git a/cnijfilter/src/bjfilter.c b/cnijfilter/src/bjfilter.c
+index c809e30..9b9b56d 100755
+--- a/cnijfilter/src/bjfilter.c
++++ b/cnijfilter/src/bjfilter.c
+@@ -29,6 +29,7 @@
+ #include <popt.h>
+ #include <time.h>
+ #include <string.h>
++#include <ctype.h>
+ #include <sys/stat.h>
+ #include <sys/types.h>
+ #include <sys/wait.h>
+@@ -58,6 +59,8 @@ extern short GetIPCData(LPIPCU pipc, char *sname);
+ extern short PsudoGetIPCData(LPIPCU pipc);
+ 
+ extern int ppm_write_tmpfile( LPBJF_IMAGEINFO lpbjfimage, char *filename , char *outfile);
++extern short SetExtLevel( LPBJF_MARGIN_INFO, short);
++extern void bjf_margin_init( LPBJF_MARGIN_INFO lpmgninfo );
+ 
+ /* local function prototypes */
+ static short h_extend( CPKByte CPKPTR, CPKByte CPKPTR, int, int, int );
+diff --git a/cnijfilter/src/bjfimage.c b/cnijfilter/src/bjfimage.c
+index 2f7b36b..48958e1 100755
+--- a/cnijfilter/src/bjfimage.c
++++ b/cnijfilter/src/bjfimage.c
+@@ -39,6 +39,8 @@
+ 
+ #include <stdio.h>
+ #include <stdlib.h>
++#include <unistd.h>
++#include <string.h>
+ #include <png.h>
+ 
+ #include "cpktypes.h"
+@@ -1520,8 +1522,8 @@ static short png_image_init( LPBJF_IMAGEINFO lpbjfimage )
+ 	short			tmpformat;
+ 	short			retbyte = 0;
+ 	short			bpp = 3;
+-	long			width = 0;
+-	long			length = 0;
++	png_uint_32		width = 0;
++	png_uint_32		length = 0;
+ 	long			rstep = 0;
+ 	long			RasterLength = 0;
+ 	long			i;
+diff --git a/cnijfilter/src/bjfoption.c b/cnijfilter/src/bjfoption.c
+index 15d0998..1fab87b 100755
+--- a/cnijfilter/src/bjfoption.c
++++ b/cnijfilter/src/bjfoption.c
+@@ -28,6 +28,7 @@
+ #include <stdlib.h>
+ #include <popt.h>
+ #include <string.h>
++#include <ctype.h>
+ 
+ #include "cncl.h"
+ #include "cncldef.h"
+@@ -542,7 +543,7 @@ short SetCmdOption(
+ 	/*--- Analyze command line ---*/
+ 	init_optioninfo( lpbjfoption );
+ 	
+-	optcon = poptGetContext( NULL, cargc, cargv, optionsTable, 0 );
++	optcon = poptGetContext( NULL, cargc, (const char **)cargv, optionsTable, 0 );
+ 	
+ 	memset(confname , 0x00 , sizeof(confname));
+ 	MakeModelnameConfname( cargv[0], modelname, confname, BJFILTERXXXXRCPATH, BJFILTERDOTCONF );
+diff --git a/cnijfilter/src/getipc.c b/cnijfilter/src/getipc.c
+index ad3de4c..0ea3bb9 100755
+--- a/cnijfilter/src/getipc.c
++++ b/cnijfilter/src/getipc.c
+@@ -43,7 +43,7 @@ short GetIPCData(LPIPCU pipc, char *sname)
+ 	struct sockaddr_un		sun;
+ 	int						s, c;
+ 	char					buf[128];
+-	size_t					adrlen;
++	socklen_t				adrlen;
+ 	short					ret = RET_ERROR;
+ 
+ 	if ((s = socket(PF_UNIX, SOCK_STREAM, 0)) < 0)
+diff --git a/lgmon/src/bscc2sts.c b/lgmon/src/bscc2sts.c
+index 2a658fc..6df2c09 100755
+--- a/lgmon/src/bscc2sts.c
++++ b/lgmon/src/bscc2sts.c
+@@ -213,7 +213,7 @@ ST_FUNCMODEL modeltable[]={
+   ,{"MG5200",		processformp630}
+   ,{"MG6100",		processformg8100}
+   ,{"MG8100",		processformg8100}
+-  ,{ENDTAG, 0}
++  ,{"", 0}
+ };
+ 
+ 
+@@ -247,7 +247,7 @@ ST_STORESET storeset[]={
+ };
+ 
+  /* MAXMODELNUM delete */
+-  for(i=0; i<modeltable[i].prnname!=ENDTAG; i++){
++  for(i = 0; *modeltable[i].prnname; i++) {
+ 	if( strncmp(p_tbl->pr_name, modeltable[i].prnname, strlen(modeltable[i].prnname))==0 ){
+ 	  ret = (*modeltable[i].model)(&storeset[0], p_tbl, p_bsccbuf);
+ 	  return(ret);
diff --git a/pkgs/by-name/cn/cnijfilter_3_40/patches/configure-fixes.patch b/pkgs/by-name/cn/cnijfilter_3_40/patches/configure-fixes.patch
new file mode 100644
index 000000000000..5aef3545df28
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_3_40/patches/configure-fixes.patch
@@ -0,0 +1,109 @@
+--- a/backend/configure.in	2010-02-23 07:57:49.000000000 +0400
++++ b/backend/configure.in	2013-01-12 17:57:23.186495527 +0400
+@@ -1,7 +1,7 @@
+ AC_INIT(src/cnij_backend_common.c)
+ AM_INIT_AUTOMAKE(backend, 3.40-1)
+ 
+-AM_CONFIG_HEADER(config.h)
++#AC_CONFIG_HEADERS(config.h)
+ 
+ AC_ARG_ENABLE(progpath)
+ if test "${enable_progpath}" = "" ; then
+ 
+--- a/backendnet/configure.in	2010-03-10 06:16:28.000000000 +0400
++++ b/backendnet/configure.in	2013-01-12 17:57:36.019761830 +0400
+@@ -1,7 +1,7 @@
+ AC_INIT(backend/cnijnetlm.c)
+ AM_INIT_AUTOMAKE(backendnet, 3.40-1)
+ 
+-AM_CONFIG_HEADER(config.h)
++#AC_CONFIG_HEADERS(config.h)
+ 
+ AC_ARG_ENABLE(progpath)
+ if test "${enable_progpath}" = "" ; then
+ 
+--- a/cngpij/configure.in	2010-02-23 07:57:49.000000000 +0400
++++ b/cngpij/configure.in	2013-01-12 17:55:19.960473398 +0400
+@@ -1,7 +1,7 @@
+ AC_INIT(cngpij/bjcups.c)
+ AM_INIT_AUTOMAKE(cngpij, 3.40-1)
+ 
+-AM_CONFIG_HEADER(config.h)
++#AC_CONFIG_HEADERS(config.h)
+ 
+ AC_ARG_ENABLE(progpath)
+ if test "${enable_progpath}" = "" ; then
+ 
+--- a/cngpijmon/cnijnpr/configure.in	2010-03-11 05:33:21.000000000 +0400
++++ b/cngpijmon/cnijnpr/configure.in	2013-01-12 17:56:57.729961931 +0400
+@@ -1,7 +1,7 @@
+ AC_INIT(configure.in)
+ AM_INIT_AUTOMAKE(cnijnpr, 3.40-1)
+ 
+-AM_CONFIG_HEADER(config.h)
++AC_CONFIG_HEADERS(cnijnpr/config.h)
+ 
+ 
+ AC_ARG_ENABLE(libpath)
+ 
+--- a/cnijfilter/configure.in	2010-03-09 14:51:24.000000000 +0400
++++ b/cnijfilter/configure.in	2013-01-12 17:55:42.657021362 +0400
+@@ -25,7 +25,7 @@
+ 
+ 
+ AM_INIT_AUTOMAKE(cif${program_suffix}, 3.40-1)
+-AM_CONFIG_HEADER(config.h)
++AC_CONFIG_HEADERS(src/config.h)
+ 
+ dnl Checks for programs.
+ AC_ISC_POSIX
+@@ -47,7 +47,6 @@
+ AC_SUBST(ARC)
+ 
+ AC_PROG_CC
+-AM_PROG_CC_STDC
+ 
+ dnl Checks for libraries.
+ 
+--- a/lgmon/configure.in	2010-03-11 05:18:24.000000000 +0400
++++ b/lgmon/configure.in	2013-01-12 17:56:21.380152122 +0400
+@@ -9,7 +9,7 @@
+ fi
+ 
+ AM_INIT_AUTOMAKE(lgmon{program_suffix}, 3.40-1)
+-AM_CONFIG_HEADER(config.h)
++AC_CONFIG_HEADERS(src/config.h)
+ dnl AM_MAINTAINER_MODE
+ 
+ AC_DEFINE_UNQUOTED(PACKAGE_PRINTER_MODEL, "${program_suffix}")
+@@ -41,7 +41,6 @@
+ AC_SUBST(ARC)
+ 
+ AC_PROG_CC
+-AM_PROG_CC_STDC
+ AC_HEADER_STDC
+ AC_PROG_RANLIB
+ 
+--- a/libs/configure.in	2010-02-23 07:57:49.000000000 +0400
++++ b/libs/configure.in	2013-01-12 17:54:56.233930669 +0400
+@@ -1,7 +1,7 @@
+ AC_INIT(paramlist/paramlist.h)
+ AM_INIT_AUTOMAKE(buftool, 1.0.0)
+ 
+-AM_CONFIG_HEADER(config.h)
++#AC_CONFIG_HEADERS(config.h)
+ 
+ # Checks for programs.
+ AC_PROG_CXX
+ 
+--- a/pstocanonij/configure.in	2010-02-23 07:57:49.000000000 +0400
++++ b/pstocanonij/configure.in	2013-01-12 17:56:03.480245771 +0400
+@@ -1,7 +1,7 @@
+ AC_INIT(filter/pstocanonij.c)
+ AM_INIT_AUTOMAKE(pstocanonij, 1.0.0)
+ 
+-AM_CONFIG_HEADER(config.h)
++#AC_CONFIG_HEADERS(config.h)
+ 
+ AC_ARG_ENABLE(progpath)
+ if test "${enable_progpath}" = "" ; then
diff --git a/pkgs/by-name/cn/cnijfilter_3_40/patches/cups-fixes.patch b/pkgs/by-name/cn/cnijfilter_3_40/patches/cups-fixes.patch
new file mode 100644
index 000000000000..674254c761fc
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_3_40/patches/cups-fixes.patch
@@ -0,0 +1,148 @@
+diff -Naur a/backend/src/cnij_backend_common.c b/backend/src/cnij_backend_common.c
+--- a/backend/src/cnij_backend_common.c	2010-02-23 04:57:49.000000000 +0100
++++ b/backend/src/cnij_backend_common.c	2011-11-17 12:59:27.482025762 +0100
+@@ -38,6 +38,7 @@
+ // CUPS Header
+ #include <cups/cups.h>
+ #include <cups/ipp.h>
++#include <cups/ppd.h>
+ 
+ // Header file for CANON
+ #include "cnij_backend_common.h"
+
+--- a/cngpijmon/src/bjcupsmon_cups.c	2012-03-17 12:32:43.230805896 +0100
++++ b/cngpijmon/src/bjcupsmon_cups.c	2012-03-17 12:34:23.179018171 +0100
+@@ -18,8 +18,10 @@
+ */
+ 
+ /*** Includes ***/
++#define _IPP_PRIVATE_STRUCTURES 1
+ #include <cups/cups.h>
+ #include <cups/language.h>
++#include <cups/ppd.h>
+ #include <sys/types.h>
+ #include <unistd.h>
+
+--- a/cngpij/cngpij/bjcups.c	2012-07-31 05:22:51.613991808 -0400
++++ b/cngpij/cngpij/bjcups.c	 2012-07-31 05:23:14.780658321 -0400
+@@ -21,6 +21,7 @@
+ #include	<config.h>
+ #endif	// HAVE_CONFIG_H
+ 
++#define _IPP_PRIVATE_STRUCTURES 1
+ #include <cups/cups.h>
+ #include <cups/language.h>
+ #include <cups/ppd.h>
+diff -Naur a/cngpij/cngpij/bjcups.c b/cngpij/cngpij/bjcups.c
+--- a/cngpij/cngpij/bjcups.c	2019-10-31 15:00:19.000000000 +0200
++++ b/cngpij/cngpij/bjcups.c	2019-10-31 15:14:44.505666529 +0200
+@@ -66,6 +66,48 @@
+ extern int GetIPCData(LPIPCU pipc, char *sname);
+ 
+ 
++#if (CUPS_VERSION_MAJOR > 1) || (CUPS_VERSION_MINOR > 5)
++#define HAVE_CUPS_1_6 1
++#endif
++
++#ifndef HAVE_CUPS_1_6
++#define ippGetCount(attr)     attr->num_values
++#define ippGetGroupTag(attr)  attr->group_tag
++#define ippGetValueTag(attr)  attr->value_tag
++#define ippGetName(attr)      attr->name
++#define ippGetBoolean(attr, element) attr->values[element].boolean
++#define ippGetInteger(attr, element) attr->values[element].integer
++#define ippGetStatusCode(ipp) ipp->request.status.status_code
++#define ippGetString(attr, element, language) attr->values[element].string.text
++
++static ipp_attribute_t * ippFirstAttribute( ipp_t *ipp )
++{
++	if (!ipp)
++		return (NULL);
++	return (ipp->current = ipp->attrs);
++}
++
++static ipp_attribute_t * ippNextAttribute( ipp_t *ipp )
++{
++	if (!ipp || !ipp->current)
++		return (NULL);
++	return (ipp->current = ipp->current->next);
++}
++
++static int ippSetOperation( ipp_t *ipp, ipp_op_t op )
++{
++	ipp->request.op.operation_id = op;
++	return (1);
++}
++
++static int ippSetRequestId( ipp_t *ipp, int request_id )
++{
++	ipp->request.any.request_id = request_id;
++	return (1);
++}
++#endif
++
++
+ int get_value_and_param_array(short id, short** value, char*** param)
+ {
+ 	int count;
+@@ -689,8 +731,8 @@
+ 	else {
+ 		pRequest = ippNew();
+ 		
+-		pRequest->request.op.operation_id = CUPS_GET_PRINTERS;
+-		pRequest->request.op.request_id   = 1;
++		ippSetOperation(pRequest, CUPS_GET_PRINTERS);
++		ippSetRequestId(pRequest, 1);
+ 		
+ 		pLanguage = bjcupsLangDefault();	// cupsLangDefault() -> bjcupsLangDefault() for cups-1.1.19
+ 		
+@@ -699,29 +741,29 @@
+ 		ippAddString(pRequest, IPP_TAG_OPERATION, IPP_TAG_URI, "printer-uri", NULL, NULL);
+ 		
+ 		if ((pResponse = cupsDoRequest(pHTTP, pRequest, "/")) != NULL) {
+-			if (pResponse->request.status.status_code > IPP_OK_CONFLICT) {
++			if (ippGetStatusCode(pResponse) > IPP_OK_CONFLICT) {
+ 				fputs("ERROR: IPP ERROR\n", stderr);
+ 				goto onErr;
+ 			}
+ 			else {
+-				pAttribute = pResponse->attrs;
++				pAttribute = ippFirstAttribute(pResponse);
+ 
+ 				while (pAttribute != NULL) {
+-					while (pAttribute != NULL && pAttribute->group_tag != IPP_TAG_PRINTER) {
+-						pAttribute = pAttribute->next;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) != IPP_TAG_PRINTER) {
++						pAttribute = ippNextAttribute(pAttribute);
+ 					}
+ 					if (pAttribute == NULL) {
+ 						break;
+ 					}
+ 					
+-					while (pAttribute != NULL && pAttribute->group_tag == IPP_TAG_PRINTER) {
+-						if (strcmp(pAttribute->name, "printer-name") == 0 && pAttribute->value_tag == IPP_TAG_NAME) {
+-							pPrinter = pAttribute->values[0].string.text;
++					while (pAttribute != NULL && ippGetGroupTag(pAttribute) == IPP_TAG_PRINTER) {
++						if (strcmp(ippGetName(pAttribute), "printer-name") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_NAME) {
++							pPrinter = ippGetString(pAttribute, 0, "");
+ 						}
+-						if (strcmp(pAttribute->name, "device-uri") == 0 && pAttribute->value_tag == IPP_TAG_URI) {
+-							pDUri = pAttribute->values[0].string.text;
++						if (strcmp(ippGetName(pAttribute), "device-uri") == 0 && ippGetValueTag(pAttribute) == IPP_TAG_URI) {
++							pDUri = ippGetString(pAttribute, 0, "");
+ 						}
+-						pAttribute = pAttribute->next;
++						pAttribute = ippNextAttribute(pAttribute);
+ 					}
+ 
+ 					if (strcasecmp(pDestName, pPrinter) == 0) {
+@@ -730,7 +772,7 @@
+ 					}
+ 					
+ 					if (pAttribute != NULL)
+-						 pAttribute = pAttribute->next;
++						 pAttribute = ippNextAttribute(pAttribute);
+ 				}
+ 			}
+ 			
+ 
diff --git a/pkgs/by-name/cn/cnijfilter_3_40/patches/glibc-deprecated-fix.patch b/pkgs/by-name/cn/cnijfilter_3_40/patches/glibc-deprecated-fix.patch
new file mode 100644
index 000000000000..95642dd628e5
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_3_40/patches/glibc-deprecated-fix.patch
@@ -0,0 +1,12 @@
+diff -Naur a/cngpijmon/cnijnpr/cnijnpr/cnijnpr.c b/cngpijmon/cnijnpr/cnijnpr/cnijnpr.c
+--- a/cngpijmon/cnijnpr/cnijnpr/cnijnpr.c	2021-10-18 14:36:56.794504642 +0300
++++ b/cngpijmon/cnijnpr/cnijnpr/cnijnpr.c	2021-10-18 14:31:39.904508312 +0300
+@@ -33,7 +33,7 @@
+ #include <signal.h>
+ #include <sys/ioctl.h>
+ #include <net/if.h>
+-#include <sys/sysctl.h>
++#include <unistd.h>
+ #include <config.h>
+ 
+ #include <dlfcn.h>
diff --git a/pkgs/by-name/cn/cnijfilter_3_40/patches/libpng15-jmpbuf.patch b/pkgs/by-name/cn/cnijfilter_3_40/patches/libpng15-jmpbuf.patch
new file mode 100644
index 000000000000..ee41f951c01c
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_3_40/patches/libpng15-jmpbuf.patch
@@ -0,0 +1,12 @@
+diff -Naur a/cnijfilter/src/bjfimage.c b/cnijfilter/src/bjfimage.c
+--- a/cnijfilter/src/bjfimage.c
++++ b/cnijfilter/src/bjfimage.c
+@@ -1574,7 +1574,7 @@
+ 		goto onErr;
+ 	}
+ 
+-	if (setjmp (png_p->jmpbuf))
++	if (setjmp (png_jmpbuf(png_p)))
+ 	{
+ 		png_destroy_read_struct(&png_p, &info_p, (png_infopp)NULL);
+ 		goto onErr;
