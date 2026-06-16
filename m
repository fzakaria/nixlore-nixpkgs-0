From: "zeekisthename" <zeekisthename@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos 26.05 mate desktop fails to render .webp and .avif files in eye-of-mate
Date: Tue, 16 Jun 2026 23:22:03 +0000
Message-ID: <532493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532493
X-GitHub-Login: zeekisthename
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``Nixos 26.05 with mate desktop and eye-of-mate failing to utilize gdk-pixbuf and loaders.cache to display .avif and .webp files, git, jpg, png formats rendered:

from configuration.nix:
  ################################################
  # System packages
  ################################################
  environment.systemPackages = with pkgs; [

  debianKernel
  (callPackage ./Submarine-theme.nix {})
  (callPackage ./MATE-Ambiant-icon.nix {})

  gvfs
  udisks2
  appimage-run
  nss
  file
  nftables
  nix-ld
  tree
  intel-media-driver
  gptfdisk
  gdk-pixbuf
  gdk-pixbuf-xlib
  webp-pixbuf-loader
  libheif
  librsvg
  pkgs.libwebp
  pkgs.libavif
  pkgs.gdk-pixbuf
  pkgs.librsvg 
  pkgs.libheif
  libwebp
  libavif
 ];
===============================================
tree '/run/current-system/sw/lib/gdk-pixbuf-2.0' 
/run/current-system/sw/lib/gdk-pixbuf-2.0
└── 2.10.0
    ├── avif-loaders.cache -> /nix/store/n25h7sb6dd4q68fk4b8sn92dd3ws4563-libavif-1.4.1/lib/gdk-pixbuf-2.0/2.10.0/avif-loaders.cache
    ├── loaders
    │   ├── libpixbufloader-avif.so -> /nix/store/n25h7sb6dd4q68fk4b8sn92dd3ws4563-libavif-1.4.1/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-avif.so
    │   ├── libpixbufloader-bmp.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-bmp.so
    │   ├── libpixbufloader-gif.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-gif.so
    │   ├── libpixbufloader-icns.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-icns.so
    │   ├── libpixbufloader-ico.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-ico.so
    │   ├── libpixbufloader-pnm.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-pnm.so
    │   ├── libpixbufloader-qtif.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-qtif.so
    │   ├── libpixbufloader_svg.so -> /nix/store/91lgsf2dixa2mni74pvy3k6rxp2m32dr-librsvg-2.62.1/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so
    │   ├── libpixbufloader-tga.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-tga.so
    │   ├── libpixbufloader-tiff.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-tiff.so
    │   ├── libpixbufloader-xbm.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xbm.so
    │   └── libpixbufloader-xpm.so -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so
    └── loaders.cache -> /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache

3 directories, 14 files
======================================
# GdkPixbuf Image Loader Modules file
# Automatically generated file, do not edit
# Created by gdk-pixbuf-query-loaders from gdk-pixbuf-2.44.6
#
# LoaderDir = /nix/store/n25h7sb6dd4q68fk4b8sn92dd3ws4563-libavif-1.4.1/lib/gdk-pixbuf-2.0/2.10.0/loaders
#
"/nix/store/n25h7sb6dd4q68fk4b8sn92dd3ws4563-libavif-1.4.1/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-avif.so"
"avif" 5 "gdk-pixbuf" "AV1 Image File Format" "BSD"
"image/avif" ""
"avif" ""
"    ftypavif" "zzz         " 100
=====================================
# GdkPixbuf Image Loader Modules file
# Automatically generated file, do not edit
# Created by gdk-pixbuf-query-loaders from gdk-pixbuf-2.44.6
#
# LoaderDir = /nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders
#
"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-bmp.so"
"bmp" 5 "gdk-pixbuf" "BMP" "LGPL"
"image/bmp" "image/x-bmp" "image/x-MS-bmp" ""
"bmp" ""
"BM" "" 100

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-gif.so"
"gif" 4 "gdk-pixbuf" "GIF" "LGPL"
"image/gif" ""
"gif" ""
"GIF8" "" 100

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-icns.so"
"icns" 4 "gdk-pixbuf" "MacOS X icon" "GPL"
"image/x-icns" ""
"icns" ""
"icns" "" 100

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-ico.so"
"ico" 5 "gdk-pixbuf" "Windows icon" "LGPL"
"image/x-icon" "image/x-ico" "image/x-win-bitmap" "image/vnd.microsoft.icon" "application/ico" "image/ico" "image/icon" "text/ico" ""
"ico" "cur" ""
"  \001   " "zz znz" 100
"  \002   " "zz znz" 100

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-pnm.so"
"pnm" 4 "gdk-pixbuf" "PNM/PBM/PGM/PPM" "LGPL"
"image/x-portable-anymap" "image/x-portable-bitmap" "image/x-portable-graymap" "image/x-portable-pixmap" ""
"pnm" "pbm" "pgm" "ppm" ""
"P1" "" 100
"P2" "" 100
"P3" "" 100
"P4" "" 100
"P5" "" 100
"P6" "" 100

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-qtif.so"
"qtif" 4 "gdk-pixbuf" "QuickTime" "LGPL"
"image/x-quicktime" "image/qtif" ""
"qtif" "qif" ""
"abcdidsc" "xxxx    " 100
"abcdidat" "xxxx    " 100

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-tga.so"
"tga" 4 "gdk-pixbuf" "Targa" "LGPL"
"image/x-tga" ""
"tga" "targa" ""
" \001\001" "x  " 100
" \001\t" "x  " 100
"  \002" "xz " 99
"  \003" "xz " 100
"  \n" "xz " 100
"  \v" "xz " 100

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-tiff.so"
"tiff" 5 "gdk-pixbuf" "TIFF" "LGPL"
"image/tiff" ""
"tiff" "tif" ""
"MM *" "  z " 100
"II* " "   z" 100
"II* \020   CR\002 " "   z zzz   z" 0

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xbm.so"
"xbm" 4 "gdk-pixbuf" "XBM" "LGPL"
"image/x-xbitmap" ""
"xbm" ""
"#define " "" 100
"/*" "" 50

"/nix/store/5d5gq4hcclz3mwikka3ykh924p610bdr-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so"
"legacy-xpm" 4 "gdk-pixbuf" "XPM" "LGPL"
"image/x-xpixmap" ""
""
"/* XPM */" "" 100
=======================================
ls -l $(nix build nixpkgs#gdk-pixbuf.dev --no-link --print-out-paths)/bin
total 64
-r-xr-xr-x 2 root root 16736 Dec 31  1969 gdk-pixbuf-csource
-r-xr-xr-x 2 root root 16448 Dec 31  1969 gdk-pixbuf-pixdata
-r-xr-xr-x 2 root root 21328 Dec 31  1969 gdk-pixbuf-query-loaders

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532493
