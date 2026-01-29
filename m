From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_gimp:_3.0.6_=E2=86=92_3.0.8?=
Date: Thu, 29 Jan 2026 06:15:02 +0000
Message-ID: <484971.c3815695917@nixpkgs.nixlore.dev>
In-Reply-To: <484971@nixpkgs.nixlore.dev>
References: <484971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484971#issuecomment-3815695917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently failing on critical in tests:


```
mesonCheckPhase flags: --timeout-multiplier=0
 1/20 gimp:app / core                                OK              5.64s
 2/20 gimp:app / gimpidtable                         OK              3.09s
 3/20 gimp:app / save-and-export                     FAIL            5.10s   (exit status 133 or signal 5 SIGTRAP)
>>> GIMP_TESTING_PLUGINDIRS=/build/gimp-3.0.8/build/plug-ins/common MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/gimp-3.0.8/build/libgimpthumb:/build/gimp-3.0.8/build/libgimpbase:/build/gimp-3.0.8/build/libgimpwidgets:/build/gimp-3.0.8/build/libgimpcolor:/build/gimp-3.0.8/build/libgimpconfig:/build/gimp-3.0.8/build/libgimpmodule:/build/gimp-3.0.8/build/libgimpmath UI_TEST=yes GIMP_TESTING_ABS_TOP_SRCDIR=/build/gimp-3.0.8 GIMP_TESTING_ABS_TOP_BUILDDIR=/build/gimp-3.0.8/build UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=39 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MESON_TEST_ITERATION=1 /bin/sh /build/gimp-3.0.8/tools/run_test_env.sh /build/gimp-3.0.8/build/app/tests/save-and-export
 ✀  
stdout:
TAP version 14
# random seed: R02S64ac13b56565f56cd1bae9523dc3dc31
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GdkPixbuf-DEBUG: gdk_pixbuf_from_pixdata() called on:
# GdkPixbuf-DEBUG:      Encoding raw
# GdkPixbuf-DEBUG:      Dimensions: 64 x 64
# GdkPixbuf-DEBUG:      Rowstride: 256, Length: 16408
# GdkPixbuf-DEBUG:      Copy pixels == false
# GLib-GIO-DEBUG: mnt_monitor_get_fd failed: No such file or directory
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation keyfile (GKeyfileSettingsBackend) for ‘gsettings-backend’
1..6
# Start of gimp-save-and-export tests
ok 1 /gimp-save-and-export/new_file_has_no_files
ok 2 /gimp-save-and-export/opened_xcf_file_files
ok 3 /gimp-save-and-export/imported_file_files
# LibGimpBase-DEBUG: Adding namespace tiff, url: http://ns.adobe.com/tiff/1.0/
ok 4 /gimp-save-and-export/saved_imported_file_files
not ok /gimp-save-and-export/exported_file_files - Gimp-Widgets-FATAL-CRITICAL: gimp_device_info_has_cursor: assertion 'GIMP_IS_DEVICE_INFO (info)' failed
Bail out!
stderr:
Application icon missing: /build/gimp-3.0.8/desktop/16x16/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/16x16/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/32x32/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/32x32/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/48x48/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/48x48/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/64x64/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/64x64/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/scalable/gimp.svg (Failed to open file “/build/gimp-3.0.8/desktop/scalable/gimp.svg”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/256x256/gimp.png
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/align-layers.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/animation-optimize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/animation-play.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/blinds.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/checkerboard.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/busy-dialog.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/cml-explorer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/colormap-remap.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/border-average.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/compose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/curve-bend.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/crop-zealous.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/contrast-retinex.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/despeckle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/depth-merge.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/destripe.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-compressor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-cel.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-csource.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-dicom.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gbr.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-farbfeld.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gegl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gif-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gih.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-glob.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gif-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-header.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pat.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-html-table.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pcx.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pix.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pdf-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pnm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-psp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-raw-data.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-png.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-sunras.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-svg.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-wbmp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-tga.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xbm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xwd.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/gradient-map.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/film.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/grid.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/guillotine.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/hot.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/jigsaw.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/procedure-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/plugin-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/qbist.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/nl-filter.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sample-colorize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/smooth-palette.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sparkle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/unit-editor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/tile.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sphere-designer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/tile-small.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/van-gogh-lic.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/wavelet-decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/warp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/web-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-aa.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-heif.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-jp2-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-jpegxl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-mng.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pdf-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-ps.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-wmf.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-iff.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xpm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-qoi.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xmc.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-desktop-link.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/mail.dummy' in plug-in directory.
[file-heif-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-load] Localization disabled
[file-heif-export] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-export] Localization disabled
[file-heif-av1-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-av1-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-load] Localization disabled
[file-heif-av1-export] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-av1-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-export] Localization disabled
WARNING: icon theme has no icon 'gimp-layer'.
WARNING: icon theme has no icon 'gimp-wilber-eek'.
[file-png-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-png-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-png-load] Localization disabled
[file-png-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-png-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-png-load] Localization disabled
[file-png-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-png-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-png-load] Localization disabled
[file-png-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-png-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-png-load] Localization disabled
WARNING: icon theme has no icon 'gimp-layer'.
WARNING: icon theme has no icon 'gimp-wilber-eek'.


 4/20 gimp:app / single-window-mode                  FAIL            4.33s   (exit status 133 or signal 5 SIGTRAP)
>>> GIMP_TESTING_PLUGINDIRS=/build/gimp-3.0.8/build/plug-ins/common MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/gimp-3.0.8/build/libgimpthumb:/build/gimp-3.0.8/build/libgimpbase:/build/gimp-3.0.8/build/libgimpwidgets:/build/gimp-3.0.8/build/libgimpcolor:/build/gimp-3.0.8/build/libgimpconfig:/build/gimp-3.0.8/build/libgimpmodule:/build/gimp-3.0.8/build/libgimpmath UI_TEST=yes GIMP_TESTING_ABS_TOP_SRCDIR=/build/gimp-3.0.8 GIMP_TESTING_ABS_TOP_BUILDDIR=/build/gimp-3.0.8/build UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=83 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MESON_TEST_ITERATION=1 /bin/sh /build/gimp-3.0.8/tools/run_test_env.sh /build/gimp-3.0.8/build/app/tests/single-window-mode
 ✀  
stdout:
TAP version 14
# random seed: R02S74bab4174b625cfe4573c583a230e14b
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GdkPixbuf-DEBUG: gdk_pixbuf_from_pixdata() called on:
# GdkPixbuf-DEBUG:      Encoding raw
# GdkPixbuf-DEBUG:      Dimensions: 64 x 64
# GdkPixbuf-DEBUG:      Rowstride: 256, Length: 16408
# GdkPixbuf-DEBUG:      Copy pixels == false
# GLib-GIO-DEBUG: mnt_monitor_get_fd failed: No such file or directory
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation keyfile (GKeyfileSettingsBackend) for ‘gsettings-backend’
1..1
# Start of gimp-single-window-mode tests
ok 1 /gimp-single-window-mode/new_dockable_not_in_new_window
# End of gimp-single-window-mode tests
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
Bail out! Gimp-Widgets-FATAL-CRITICAL: gimp_device_info_save_tool: assertion 'GIMP_IS_DEVICE_INFO (info)' failed
stderr:
Application icon missing: /build/gimp-3.0.8/desktop/16x16/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/16x16/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/32x32/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/32x32/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/48x48/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/48x48/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/64x64/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/64x64/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/scalable/gimp.svg (Failed to open file “/build/gimp-3.0.8/desktop/scalable/gimp.svg”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/256x256/gimp.png
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/align-layers.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/animation-optimize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/animation-play.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/blinds.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/checkerboard.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/busy-dialog.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/cml-explorer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/colormap-remap.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/border-average.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/compose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/curve-bend.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/crop-zealous.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/contrast-retinex.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/despeckle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/depth-merge.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/destripe.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-compressor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-cel.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-csource.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-dicom.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gbr.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-farbfeld.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gegl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gif-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gih.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-glob.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gif-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-header.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pat.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-html-table.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pcx.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pix.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pdf-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pnm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-psp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-raw-data.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-png.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-sunras.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-svg.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-wbmp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-tga.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xbm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xwd.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/gradient-map.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/film.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/grid.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/guillotine.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/hot.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/jigsaw.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/procedure-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/plugin-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/qbist.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/nl-filter.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sample-colorize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/smooth-palette.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sparkle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/unit-editor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/tile.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sphere-designer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/tile-small.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/van-gogh-lic.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/wavelet-decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/warp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/web-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-aa.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-heif.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-jp2-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-jpegxl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-mng.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pdf-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-ps.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-wmf.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-iff.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xpm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-qoi.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xmc.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-desktop-link.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/mail.dummy' in plug-in directory.
[file-heif-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-load] Localization disabled
[file-heif-export] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-export] Localization disabled
[file-heif-av1-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-av1-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-load] Localization disabled
[file-heif-av1-export] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-av1-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-export] Localization disabled
WARNING: icon theme has no icon 'gimp-default-colors'.
WARNING: icon theme has no icon 'gimp-wilber-eek'.
WARNING: icon theme has no icon 'gimp-swap-colors'.
WARNING: icon theme has no icon 'gimp-wilber-eek'.
WARNING: icon theme has no icon 'gimp-dynamics'.
WARNING: icon theme has no icon 'gimp-wilber-eek'.


 5/20 gimp:app / ui                                  FAIL            4.62s   (exit status 133 or signal 5 SIGTRAP)
>>> GIMP_TESTING_PLUGINDIRS=/build/gimp-3.0.8/build/plug-ins/common MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/build/gimp-3.0.8/build/libgimpthumb:/build/gimp-3.0.8/build/libgimpbase:/build/gimp-3.0.8/build/libgimpwidgets:/build/gimp-3.0.8/build/libgimpcolor:/build/gimp-3.0.8/build/libgimpconfig:/build/gimp-3.0.8/build/libgimpmodule:/build/gimp-3.0.8/build/libgimpmath UI_TEST=yes GIMP_TESTING_ABS_TOP_SRCDIR=/build/gimp-3.0.8 GIMP_TESTING_ABS_TOP_BUILDDIR=/build/gimp-3.0.8/build UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=125 MESON_TEST_ITERATION=1 /bin/sh /build/gimp-3.0.8/tools/run_test_env.sh /build/gimp-3.0.8/build/app/tests/ui
 ✀  
stdout:
TAP version 14
# random seed: R02Sc04dd3f35a575e9f4190bc85fc476751
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-DEBUG: setenv()/putenv() are not thread-safe and should not be used after threads are created
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
# GLib-DEBUG: unsetenv() is not thread-safe and should not be used after threads are created
# GdkPixbuf-DEBUG: gdk_pixbuf_from_pixdata() called on:
# GdkPixbuf-DEBUG:      Encoding raw
# GdkPixbuf-DEBUG:      Dimensions: 64 x 64
# GdkPixbuf-DEBUG:      Rowstride: 256, Length: 16408
# GdkPixbuf-DEBUG:      Copy pixels == false
# GLib-GIO-DEBUG: mnt_monitor_get_fd failed: No such file or directory
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation keyfile (GKeyfileSettingsBackend) for ‘gsettings-backend’
1..10
# Start of gimp-ui tests
ok 1 /gimp-ui/paintbrush_is_standard_tool
ok 2 /gimp-ui/tool_options_editor_updates
ok 3 /gimp-ui/create_new_image_via_dialog
not ok /gimp-ui/keyboard_zoom_focus - Gimp-Widgets-FATAL-CRITICAL: gimp_device_info_has_cursor: assertion 'GIMP_IS_DEVICE_INFO (info)' failed
Bail out!
stderr:
Application icon missing: /build/gimp-3.0.8/desktop/16x16/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/16x16/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/32x32/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/32x32/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/48x48/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/48x48/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/64x64/gimp.png (Failed to open file “/build/gimp-3.0.8/desktop/64x64/gimp.png”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/scalable/gimp.svg (Failed to open file “/build/gimp-3.0.8/desktop/scalable/gimp.svg”: No such file or directory)
Application icon missing: /build/gimp-3.0.8/desktop/256x256/gimp.png
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/align-layers.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/animation-optimize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/animation-play.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/blinds.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/checkerboard.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/busy-dialog.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/cml-explorer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/colormap-remap.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/border-average.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/compose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/curve-bend.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/crop-zealous.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/contrast-retinex.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/despeckle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/depth-merge.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/destripe.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-compressor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-cel.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-csource.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-dicom.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gbr.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-farbfeld.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gegl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gif-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gih.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-glob.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-gif-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-header.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pat.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-html-table.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pcx.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pix.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pdf-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pnm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-psp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-raw-data.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-png.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-sunras.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-svg.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-wbmp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-tga.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xbm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xwd.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/gradient-map.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/film.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/grid.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/guillotine.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/hot.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/jigsaw.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/procedure-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/plugin-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/qbist.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/nl-filter.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sample-colorize.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/smooth-palette.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sparkle.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/unit-editor.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/tile.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/sphere-designer.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/tile-small.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/van-gogh-lic.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/wavelet-decompose.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/warp.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/web-browser.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-aa.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-heif.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-jp2-load.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-jpegxl.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-mng.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-pdf-export.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-ps.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-wmf.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-iff.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xpm.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-qoi.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-xmc.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/file-desktop-link.dummy' in plug-in directory.
Skipping unknown file '/build/gimp-3.0.8/build/plug-ins/common/mail.dummy' in plug-in directory.
[file-heif-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-load] Localization disabled
[file-heif-export] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-export] Localization disabled
[file-heif-av1-load] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-av1-load] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-load] Localization disabled
[file-heif-av1-export] The catalog directory does not exist: /nix/store/hnw51qb4lk394acfwkgmixnb6m3w2n41-gimp-3.0.8/share/locale
[file-heif-av1-export] Override method set_i18n() for the plug-in to customize or disable localization.
[file-heif-av1-export] Localization disabled
WARNING: icon theme has no icon 'gimp-layer'.
WARNING: icon theme has no icon 'gimp-wilber-eek'.
WARNING: icon theme has no icon 'gimp-layer'.
WARNING: icon theme has no icon 'gimp-wilber-eek'.


 6/20 gimp:app / xcf                                 OK              4.52s
 7/20 gimp:desktop / validate-desktop                OK              0.04s
 8/20 gimp:app / app-config                          OK              0.14s
 9/20 gimp:libgimp+C / color-parser                  OK             13.49s
10/20 gimp:libgimp+python3 / color-parser            OK             13.68s
11/20 gimp:libgimp+python3 / palette                 OK             14.13s
12/20 gimp:libgimp+C / image                         OK             14.23s
13/20 gimp:libgimp+python3 / unit                    OK             14.46s
14/20 gimp:libgimp+C / export-options                OK             14.52s
15/20 gimp:libgimp+python3 / selection-float         OK             14.53s
16/20 gimp:libgimp+C / palette                       OK             14.54s
17/20 gimp:libgimp+C / unit                          OK             14.57s
18/20 gimp:libgimp+python3 / image                   OK             14.88s
19/20 gimp:libgimp+C / selection-float               OK             14.95s
20/20 gimp:libgimp+python3 / export-options          OK             15.27s

Summary of Failures:

 3/20 gimp:app / save-and-export             FAIL            5.10s   (exit status 133 or signal 5 SIGTRAP)
 4/20 gimp:app / single-window-mode          FAIL            4.33s   (exit status 133 or signal 5 SIGTRAP)
 5/20 gimp:app / ui                          FAIL            4.62s   (exit status 133 or signal 5 SIGTRAP)

Ok:                17  
Fail:              3   
```
