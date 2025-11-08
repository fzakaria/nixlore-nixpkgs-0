From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: 3.0.4 -> 3.0.6
Date: Sat, 08 Nov 2025 12:25:14 +0000
Message-ID: <459702.c3506500001@nixpkgs.nixlore.dev>
In-Reply-To: <459702@nixpkgs.nixlore.dev>
References: <459702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459702#issuecomment-3506500001
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test log gives `Failed to set operation type gegl:emboss, using a passthrough op instead` but not sure why, will look at code diffs:

```
==================================== 3/20 ====================================
test:         gimp:app / save-and-export
start time:   12:14:30
duration:     4.63s
result:       (exit status 133 or signal 5 SIGTRAP)
command:      GIMP_TESTING_ABS_TOP_SRCDIR=/build/gimp-3.0.6 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GIMP_TESTING_PLUGINDIRS=/build/gimp-3.0.6/build/plug-ins/common UI_TEST=yes MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=30 LD_LIBRARY_PATH=/build/gimp-3.0.6/build/libgimpconfig:/build/gimp-3.0.6/build/libgimpbase:/build/gimp-3.0.6/build/libgimpthumb:/build/gimp-3.0.6/build/libgimpwidgets:/build/gimp-3.0.6/build/libgimpmodule:/build/gimp-3.0.6/build/libgimpmath:/build/gimp-3.0.6/build/libgimpcolor GIMP_TESTING_ABS_TOP_BUILDDIR=/build/gimp-3.0.6/build /bin/sh /build/gimp-3.0.6/tools/run_test_env.sh /build/gimp-3.0.6/build/app/tests/save-and-export
----------------------------------- stdout -----------------------------------
TAP version 14
# random seed: R02Sd6029215f8c729d1a9bd62c6406a56df
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GdkPixbuf-DEBUG: gdk_pixbuf_from_pixdata() called on:
# GdkPixbuf-DEBUG: 	Encoding raw
# GdkPixbuf-DEBUG: 	Dimensions: 64 x 64
# GdkPixbuf-DEBUG: 	Rowstride: 256, Length: 16408
# GdkPixbuf-DEBUG: 	Copy pixels == false
Bail out! GEGL-FATAL-WARNING: Failed to set operation type gegl:emboss, using a passthrough op instead
----------------------------------- stderr -----------------------------------
Application icon missing: /build/gimp-3.0.6/desktop/16x16/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/16x16/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/32x32/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/32x32/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/48x48/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/48x48/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/64x64/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/64x64/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/scalable/gimp.svg (Failed to open file ?/build/gimp-3.0.6/desktop/scalable/gimp.svg?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/256x256/gimp.png
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pnm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gbr.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gif-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-jpegxl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-ps.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-iff.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/contrast-retinex.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/crop-zealous.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/despeckle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gif-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-psp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/align-layers.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/animation-play.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-heif.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-glob.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-header.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pat.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pix.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-tga.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-wbmp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xwd.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/film.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/jigsaw.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/nl-filter.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/plugin-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/qbist.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sparkle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/compose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/curve-bend.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-raw-data.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-svg.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-jp2-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-mng.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-wmf.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xmc.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-sunras.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/animation-optimize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/blinds.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/guillotine.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sample-colorize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/van-gogh-lic.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pdf-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/busy-dialog.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/checkerboard.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/colormap-remap.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-cel.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pdf-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/grid.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/hot.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/procedure-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/smooth-palette.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/tile.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-aa.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/border-average.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/cml-explorer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/destripe.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-compressor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-farbfeld.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gih.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pcx.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/warp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/depth-merge.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-csource.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-dicom.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gegl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-html-table.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-png.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xbm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sphere-designer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/tile-small.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/web-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/gradient-map.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/unit-editor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/wavelet-decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xpm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/mail.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-desktop-link.dummy' in plug-in directory.
[file-heif-load] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-load] Localization disabled
[file-heif-export] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-export] Localization disabled
[file-heif-av1-load] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-av1-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-load] Localization disabled
[file-heif-av1-export] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-av1-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-export] Localization disabled
==============================================================================

==================================== 4/20 ====================================
test:         gimp:app / single-window-mode
start time:   12:14:34
duration:     4.62s
result:       (exit status 133 or signal 5 SIGTRAP)
command:      GIMP_TESTING_ABS_TOP_SRCDIR=/build/gimp-3.0.6 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GIMP_TESTING_PLUGINDIRS=/build/gimp-3.0.6/build/plug-ins/common UI_TEST=yes MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=190 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/gimp-3.0.6/build/libgimpconfig:/build/gimp-3.0.6/build/libgimpbase:/build/gimp-3.0.6/build/libgimpthumb:/build/gimp-3.0.6/build/libgimpwidgets:/build/gimp-3.0.6/build/libgimpmodule:/build/gimp-3.0.6/build/libgimpmath:/build/gimp-3.0.6/build/libgimpcolor GIMP_TESTING_ABS_TOP_BUILDDIR=/build/gimp-3.0.6/build /bin/sh /build/gimp-3.0.6/tools/run_test_env.sh /build/gimp-3.0.6/build/app/tests/single-window-mode
----------------------------------- stdout -----------------------------------
TAP version 14
# random seed: R02Sb2fee5de9288de04c8683cef8de41f32
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GdkPixbuf-DEBUG: gdk_pixbuf_from_pixdata() called on:
# GdkPixbuf-DEBUG: 	Encoding raw
# GdkPixbuf-DEBUG: 	Dimensions: 64 x 64
# GdkPixbuf-DEBUG: 	Rowstride: 256, Length: 16408
# GdkPixbuf-DEBUG: 	Copy pixels == false
Bail out! GEGL-FATAL-WARNING: Failed to set operation type gegl:emboss, using a passthrough op instead
----------------------------------- stderr -----------------------------------
Application icon missing: /build/gimp-3.0.6/desktop/16x16/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/16x16/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/32x32/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/32x32/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/48x48/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/48x48/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/64x64/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/64x64/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/scalable/gimp.svg (Failed to open file ?/build/gimp-3.0.6/desktop/scalable/gimp.svg?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/256x256/gimp.png
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pnm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gbr.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gif-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-jpegxl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-ps.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-iff.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/contrast-retinex.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/crop-zealous.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/despeckle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gif-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-psp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/align-layers.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/animation-play.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-heif.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-glob.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-header.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pat.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pix.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-tga.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-wbmp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xwd.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/film.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/jigsaw.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/nl-filter.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/plugin-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/qbist.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sparkle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/compose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/curve-bend.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-raw-data.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-svg.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-jp2-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-mng.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-wmf.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xmc.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-sunras.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/animation-optimize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/blinds.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/guillotine.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sample-colorize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/van-gogh-lic.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pdf-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/busy-dialog.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/checkerboard.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/colormap-remap.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-cel.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pdf-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/grid.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/hot.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/procedure-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/smooth-palette.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/tile.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-aa.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/border-average.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/cml-explorer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/destripe.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-compressor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-farbfeld.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gih.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pcx.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/warp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/depth-merge.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-csource.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-dicom.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gegl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-html-table.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-png.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xbm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sphere-designer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/tile-small.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/web-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/gradient-map.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/unit-editor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/wavelet-decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xpm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/mail.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-desktop-link.dummy' in plug-in directory.
[file-heif-load] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-load] Localization disabled
[file-heif-export] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-export] Localization disabled
[file-heif-av1-load] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-av1-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-load] Localization disabled
[file-heif-av1-export] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-av1-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-export] Localization disabled
==============================================================================

==================================== 5/20 ====================================
test:         gimp:app / ui
start time:   12:14:39
duration:     4.63s
result:       (exit status 133 or signal 5 SIGTRAP)
command:      GIMP_TESTING_ABS_TOP_SRCDIR=/build/gimp-3.0.6 MALLOC_PERTURB_=97 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 GIMP_TESTING_PLUGINDIRS=/build/gimp-3.0.6/build/plug-ins/common UI_TEST=yes MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/gimp-3.0.6/build/libgimpconfig:/build/gimp-3.0.6/build/libgimpbase:/build/gimp-3.0.6/build/libgimpthumb:/build/gimp-3.0.6/build/libgimpwidgets:/build/gimp-3.0.6/build/libgimpmodule:/build/gimp-3.0.6/build/libgimpmath:/build/gimp-3.0.6/build/libgimpcolor GIMP_TESTING_ABS_TOP_BUILDDIR=/build/gimp-3.0.6/build /bin/sh /build/gimp-3.0.6/tools/run_test_env.sh /build/gimp-3.0.6/build/app/tests/ui
----------------------------------- stdout -----------------------------------
TAP version 14
# random seed: R02Sa1ea8b36ec0c0b83474986812b311989
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ?gio-vfs?
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GdkPixbuf-DEBUG: gdk_pixbuf_from_pixdata() called on:
# GdkPixbuf-DEBUG: 	Encoding raw
# GdkPixbuf-DEBUG: 	Dimensions: 64 x 64
# GdkPixbuf-DEBUG: 	Rowstride: 256, Length: 16408
# GdkPixbuf-DEBUG: 	Copy pixels == false
Bail out! GEGL-FATAL-WARNING: Failed to set operation type gegl:emboss, using a passthrough op instead
----------------------------------- stderr -----------------------------------
Application icon missing: /build/gimp-3.0.6/desktop/16x16/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/16x16/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/32x32/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/32x32/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/48x48/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/48x48/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/64x64/gimp.png (Failed to open file ?/build/gimp-3.0.6/desktop/64x64/gimp.png?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/scalable/gimp.svg (Failed to open file ?/build/gimp-3.0.6/desktop/scalable/gimp.svg?: No such file or directory)
Application icon missing: /build/gimp-3.0.6/desktop/256x256/gimp.png
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pnm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gbr.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gif-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-jpegxl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-ps.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-iff.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/contrast-retinex.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/crop-zealous.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/despeckle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gif-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-psp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/align-layers.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/animation-play.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-heif.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-glob.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-header.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pat.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pix.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-tga.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-wbmp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xwd.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/film.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/jigsaw.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/nl-filter.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/plugin-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/qbist.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sparkle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/compose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/curve-bend.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-raw-data.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-svg.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-jp2-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-mng.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-wmf.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xmc.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-sunras.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/animation-optimize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/blinds.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/guillotine.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sample-colorize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/van-gogh-lic.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pdf-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/busy-dialog.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/checkerboard.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/colormap-remap.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-cel.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pdf-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/grid.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/hot.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/procedure-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/smooth-palette.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/tile.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-aa.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/border-average.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/cml-explorer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/destripe.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-compressor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-farbfeld.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gih.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-pcx.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/warp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/depth-merge.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-csource.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-dicom.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-gegl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-html-table.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-png.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xbm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/sphere-designer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/tile-small.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/web-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/gradient-map.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/unit-editor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/wavelet-decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-xpm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/mail.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.6/build/plug-ins/common/file-desktop-link.dummy' in plug-in directory.
[file-heif-load] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-load] Localization disabled
[file-heif-export] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-export] Localization disabled
[file-heif-av1-load] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-av1-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-load] Localization disabled
[file-heif-av1-export] The catalog directory does not exist: /nix/store/s7zgwdwhkzjxzhmlqi6217z6c2zkpfp8-gimp-3.0.6/share/locale
[file-heif-av1-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-export] Localization disabled
==============================================================================
```
