From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-wide: vendor patches and small files fetched from the AUR
Date: Tue, 04 Aug 2026 15:14:33 +0000
Message-ID: <549179.patch.44cfb2b9d20b@nixpkgs.nixlore.dev>
In-Reply-To: <549179@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179/commits/44cfb2b9d20b5eea5f0b3be347b98726a543a247
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the AUR has been victim of numerous malware campaigns over the last couple
of months and currently lacks procedures to prevent these attacks from happening again,
all patches and small files currently fetched from the AUR are vendored with this commit.

All files are stored in the same format as their original fetchers would have stored
them in the Nix store.
---
 pkgs/by-name/ep/epson-escpr2/bug_x86_64.patch |  72 +++
 pkgs/by-name/ep/epson-escpr2/package.nix      |   6 +-
 .../fb/fbterm/0001-Fix-build-with-gcc-6.patch |  86 ++++
 pkgs/by-name/fb/fbterm/color_palette.patch    | 102 ++++
 pkgs/by-name/fb/fbterm/fbconfig.patch         |  78 +++
 pkgs/by-name/fb/fbterm/fbterm.patch           |   9 +
 pkgs/by-name/fb/fbterm/fbtermrc               |  66 +++
 .../fb/fbterm/fix_ftbfs_crosscompile.patch    |  23 +
 pkgs/by-name/fb/fbterm/fix_ftbfs_epoll.patch  |  10 +
 pkgs/by-name/fb/fbterm/package.nix            |  59 +--
 pkgs/by-name/gi/giflib/001-mingw-build.patch  |  62 +++
 pkgs/by-name/gi/giflib/package.nix            |   6 +-
 pkgs/by-name/gt/gtkhtml/enchant-2.patch       |  22 +
 pkgs/by-name/gt/gtkhtml/package.nix           |   9 +-
 pkgs/by-name/ht/htop/package.nix              |   8 +-
 pkgs/by-name/ht/htop/vim-keybindings.patch    | 335 ++++++++++++
 pkgs/by-name/ic/icon-slicer/hotspotfix.patch  |  25 +
 pkgs/by-name/ic/icon-slicer/package.nix       |   6 +-
 .../li/libgaminggear/cmake_min_version.patch  |  12 +
 pkgs/by-name/li/libgaminggear/package.nix     |   7 +-
 .../op/openmsx/fix_view_operator.patch        |  12 +
 pkgs/by-name/op/openmsx/package.nix           |   8 +-
 pkgs/by-name/pd/pdisk/cvt_pt.c.patch          |  19 +
 pkgs/by-name/pd/pdisk/file_media.c.patch      |  47 ++
 pkgs/by-name/pd/pdisk/linux_strerror.patch    |  57 ++
 pkgs/by-name/pd/pdisk/makefile.patch          |  61 +++
 pkgs/by-name/pd/pdisk/package.nix             |  25 +-
 pkgs/by-name/po/pokerth/package.nix           |  22 +-
 .../po/pokerth/pokerth-1.1.2-2019.patch       |  83 +++
 .../po/pokerth/pokerth-1.1.2-2020.patch       |  11 +
 pkgs/by-name/po/pokerth/pokerth-1.1.2.patch   |  75 +++
 .../get-w32-console-maxcols.mingw32.patch     |  35 ++
 pkgs/by-name/po/popt/package.nix              |   8 +-
 .../rx/rxvt-unicode-unwrapped/package.nix     |  37 +-
 .../patches/7-bit-queries.patch               | 249 +++++++++
 .../patches/enable-wide-glyphs.patch          | 264 ++++++++++
 .../patches/improve-font-rendering.patch      | 173 +++++++
 .../seafile-client/fix_build_with_QT6.patch   |  30 ++
 pkgs/by-name/se/seafile-client/package.nix    |   8 +-
 .../st/stacktile/fix-compilation.patch        |  11 +
 pkgs/by-name/st/stacktile/package.nix         |   7 +-
 ...-taglib-extras-Fix-taglib-2.x-compat.patch | 319 ++++++++++++
 pkgs/by-name/ta/taglib_extras/package.nix     |   7 +-
 pkgs/by-name/th/thc-secure-delete/package.nix |   8 +-
 .../signal-handler-fix.patch                  |  24 +
 pkgs/by-name/wi/winbox3/package.nix           |   9 +-
 pkgs/by-name/wi/winbox3/winbox.png            | Bin 0 -> 24934 bytes
 .../0001-fix-build-against-Qt-5.15.patch      |  24 +
 .../0002-fix-gtk2-background.patch            |  11 +
 .../libraries/qtstyleplugins/default.nix      |  15 +-
 ...ad-write-instead-of-homemade-handler.patch |  78 +++
 pkgs/development/mobile/webos/novacomd.nix    |   6 +-
 pkgs/development/python-modules/sip/4.x.nix   |   8 +-
 .../python-modules/sip/sip-4-python3-11.patch |  11 +
 pkgs/os-specific/linux/netatop/default.nix    |   7 +-
 .../linux/netatop/netatop_kernel_6.15.patch   |  31 ++
 pkgs/os-specific/linux/nvidia-x11/default.nix |  75 ++-
 .../nvidia-x11/patches/390xx/gcc-14.patch     |  14 +
 .../nvidia-x11/patches/390xx/gcc-15.patch     |  25 +
 .../kernel-4.16+-memory-encryption.patch      |  33 ++
 .../patches/390xx/kernel-6.10.patch           |  65 +++
 .../patches/390xx/kernel-6.12.patch           |  94 ++++
 .../patches/390xx/kernel-6.13.patch           |  46 ++
 .../patches/390xx/kernel-6.14.patch           |  15 +
 .../patches/390xx/kernel-6.15.patch           | 267 ++++++++++
 .../patches/390xx/kernel-6.17.patch           |  84 +++
 .../nvidia-x11/patches/390xx/kernel-6.2.patch | 145 ++++++
 .../nvidia-x11/patches/390xx/kernel-6.3.patch |  89 ++++
 .../nvidia-x11/patches/390xx/kernel-6.4.patch |  16 +
 .../nvidia-x11/patches/390xx/kernel-6.5.patch |  70 +++
 .../nvidia-x11/patches/390xx/kernel-6.6.patch |  16 +
 .../nvidia-x11/patches/390xx/kernel-6.8.patch |  18 +
 ...ignore-implicit-function-declaration.patch |  27 +
 ...-Fix-conftest-to-use-a-short-wchar_t.patch |  25 +
 ...use-nv_drm_gem_vmap-which-has-the-se.patch |  30 ++
 .../patches/470xx/kernel-6.10.patch           |  61 +++
 .../patches/470xx/kernel-6.12.patch           | 111 ++++
 .../470xx/nvidia-470xx-fix-gcc-15.patch       |  32 ++
 .../470xx/nvidia-470xx-fix-linux-6.13.patch   |  58 +++
 .../470xx/nvidia-470xx-fix-linux-6.14.patch   |  26 +
 .../470xx/nvidia-470xx-fix-linux-6.15.patch   | 368 +++++++++++++
 .../470xx/nvidia-470xx-fix-linux-6.17.patch   |  98 ++++
 .../nvidia-470xx-fix-linux-6.19-part1.patch   | 487 ++++++++++++++++++
 .../nvidia-470xx-fix-linux-6.19-part2.patch   | 151 ++++++
 .../470xx/nvidia-470xx-fix-linux-7.0.patch    |  98 ++++
 85 files changed, 5205 insertions(+), 242 deletions(-)
 create mode 100644 pkgs/by-name/ep/epson-escpr2/bug_x86_64.patch
 create mode 100644 pkgs/by-name/fb/fbterm/0001-Fix-build-with-gcc-6.patch
 create mode 100644 pkgs/by-name/fb/fbterm/color_palette.patch
 create mode 100644 pkgs/by-name/fb/fbterm/fbconfig.patch
 create mode 100644 pkgs/by-name/fb/fbterm/fbterm.patch
 create mode 100644 pkgs/by-name/fb/fbterm/fbtermrc
 create mode 100644 pkgs/by-name/fb/fbterm/fix_ftbfs_crosscompile.patch
 create mode 100644 pkgs/by-name/fb/fbterm/fix_ftbfs_epoll.patch
 create mode 100644 pkgs/by-name/gi/giflib/001-mingw-build.patch
 create mode 100644 pkgs/by-name/gt/gtkhtml/enchant-2.patch
 create mode 100644 pkgs/by-name/ht/htop/vim-keybindings.patch
 create mode 100644 pkgs/by-name/ic/icon-slicer/hotspotfix.patch
 create mode 100644 pkgs/by-name/li/libgaminggear/cmake_min_version.patch
 create mode 100644 pkgs/by-name/op/openmsx/fix_view_operator.patch
 create mode 100644 pkgs/by-name/pd/pdisk/cvt_pt.c.patch
 create mode 100644 pkgs/by-name/pd/pdisk/file_media.c.patch
 create mode 100644 pkgs/by-name/pd/pdisk/linux_strerror.patch
 create mode 100644 pkgs/by-name/pd/pdisk/makefile.patch
 create mode 100644 pkgs/by-name/po/pokerth/pokerth-1.1.2-2019.patch
 create mode 100644 pkgs/by-name/po/pokerth/pokerth-1.1.2-2020.patch
 create mode 100644 pkgs/by-name/po/pokerth/pokerth-1.1.2.patch
 create mode 100644 pkgs/by-name/po/popt/get-w32-console-maxcols.mingw32.patch
 create mode 100644 pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/7-bit-queries.patch
 create mode 100644 pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/enable-wide-glyphs.patch
 create mode 100644 pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/improve-font-rendering.patch
 create mode 100644 pkgs/by-name/se/seafile-client/fix_build_with_QT6.patch
 create mode 100644 pkgs/by-name/st/stacktile/fix-compilation.patch
 create mode 100644 pkgs/by-name/ta/taglib_extras/2001-taglib-extras-Fix-taglib-2.x-compat.patch
 create mode 100644 pkgs/by-name/th/thc-secure-delete/signal-handler-fix.patch
 create mode 100644 pkgs/by-name/wi/winbox3/winbox.png
 create mode 100644 pkgs/development/libraries/qtstyleplugins/0001-fix-build-against-Qt-5.15.patch
 create mode 100644 pkgs/development/libraries/qtstyleplugins/0002-fix-gtk2-background.patch
 create mode 100644 pkgs/development/mobile/webos/0001-Use-usb_bulk_-read-write-instead-of-homemade-handler.patch
 create mode 100644 pkgs/development/python-modules/sip/sip-4-python3-11.patch
 create mode 100644 pkgs/os-specific/linux/netatop/netatop_kernel_6.15.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/gcc-14.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/gcc-15.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-4.16+-memory-encryption.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.10.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.12.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.13.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.14.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.15.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.17.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.2.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.3.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.4.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.5.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.6.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.8.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/0001-Fix-conftest-to-ignore-implicit-function-declaration.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/0002-Fix-conftest-to-use-a-short-wchar_t.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/0003-Fix-conftest-to-use-nv_drm_gem_vmap-which-has-the-se.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/kernel-6.10.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/kernel-6.12.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-gcc-15.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.13.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.14.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.15.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.17.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.19-part1.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.19-part2.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-7.0.patch

[nixlore: this patch is 280092 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ep/epson-escpr2/bug_x86_64.patch b/pkgs/by-name/ep/epson-escpr2/bug_x86_64.patch
diff --git a/pkgs/by-name/ep/epson-escpr2/package.nix b/pkgs/by-name/ep/epson-escpr2/package.nix
diff --git a/pkgs/by-name/fb/fbterm/0001-Fix-build-with-gcc-6.patch b/pkgs/by-name/fb/fbterm/0001-Fix-build-with-gcc-6.patch
diff --git a/pkgs/by-name/fb/fbterm/color_palette.patch b/pkgs/by-name/fb/fbterm/color_palette.patch
diff --git a/pkgs/by-name/fb/fbterm/fbconfig.patch b/pkgs/by-name/fb/fbterm/fbconfig.patch
diff --git a/pkgs/by-name/fb/fbterm/fbterm.patch b/pkgs/by-name/fb/fbterm/fbterm.patch
diff --git a/pkgs/by-name/fb/fbterm/fbtermrc b/pkgs/by-name/fb/fbterm/fbtermrc
diff --git a/pkgs/by-name/fb/fbterm/fix_ftbfs_crosscompile.patch b/pkgs/by-name/fb/fbterm/fix_ftbfs_crosscompile.patch
diff --git a/pkgs/by-name/fb/fbterm/fix_ftbfs_epoll.patch b/pkgs/by-name/fb/fbterm/fix_ftbfs_epoll.patch
diff --git a/pkgs/by-name/fb/fbterm/package.nix b/pkgs/by-name/fb/fbterm/package.nix
diff --git a/pkgs/by-name/gi/giflib/001-mingw-build.patch b/pkgs/by-name/gi/giflib/001-mingw-build.patch
diff --git a/pkgs/by-name/gi/giflib/package.nix b/pkgs/by-name/gi/giflib/package.nix
diff --git a/pkgs/by-name/gt/gtkhtml/enchant-2.patch b/pkgs/by-name/gt/gtkhtml/enchant-2.patch
diff --git a/pkgs/by-name/gt/gtkhtml/package.nix b/pkgs/by-name/gt/gtkhtml/package.nix
diff --git a/pkgs/by-name/ht/htop/package.nix b/pkgs/by-name/ht/htop/package.nix
diff --git a/pkgs/by-name/ht/htop/vim-keybindings.patch b/pkgs/by-name/ht/htop/vim-keybindings.patch
diff --git a/pkgs/by-name/ic/icon-slicer/hotspotfix.patch b/pkgs/by-name/ic/icon-slicer/hotspotfix.patch
diff --git a/pkgs/by-name/ic/icon-slicer/package.nix b/pkgs/by-name/ic/icon-slicer/package.nix
diff --git a/pkgs/by-name/li/libgaminggear/cmake_min_version.patch b/pkgs/by-name/li/libgaminggear/cmake_min_version.patch
diff --git a/pkgs/by-name/li/libgaminggear/package.nix b/pkgs/by-name/li/libgaminggear/package.nix
diff --git a/pkgs/by-name/op/openmsx/fix_view_operator.patch b/pkgs/by-name/op/openmsx/fix_view_operator.patch
diff --git a/pkgs/by-name/op/openmsx/package.nix b/pkgs/by-name/op/openmsx/package.nix
diff --git a/pkgs/by-name/pd/pdisk/cvt_pt.c.patch b/pkgs/by-name/pd/pdisk/cvt_pt.c.patch
diff --git a/pkgs/by-name/pd/pdisk/file_media.c.patch b/pkgs/by-name/pd/pdisk/file_media.c.patch
diff --git a/pkgs/by-name/pd/pdisk/linux_strerror.patch b/pkgs/by-name/pd/pdisk/linux_strerror.patch
diff --git a/pkgs/by-name/pd/pdisk/makefile.patch b/pkgs/by-name/pd/pdisk/makefile.patch
diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
diff --git a/pkgs/by-name/po/pokerth/package.nix b/pkgs/by-name/po/pokerth/package.nix
diff --git a/pkgs/by-name/po/pokerth/pokerth-1.1.2-2019.patch b/pkgs/by-name/po/pokerth/pokerth-1.1.2-2019.patch
diff --git a/pkgs/by-name/po/pokerth/pokerth-1.1.2-2020.patch b/pkgs/by-name/po/pokerth/pokerth-1.1.2-2020.patch
diff --git a/pkgs/by-name/po/pokerth/pokerth-1.1.2.patch b/pkgs/by-name/po/pokerth/pokerth-1.1.2.patch
diff --git a/pkgs/by-name/po/popt/get-w32-console-maxcols.mingw32.patch b/pkgs/by-name/po/popt/get-w32-console-maxcols.mingw32.patch
diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/7-bit-queries.patch b/pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/7-bit-queries.patch
diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/enable-wide-glyphs.patch b/pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/enable-wide-glyphs.patch
diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/improve-font-rendering.patch b/pkgs/by-name/rx/rxvt-unicode-unwrapped/patches/improve-font-rendering.patch
diff --git a/pkgs/by-name/se/seafile-client/fix_build_with_QT6.patch b/pkgs/by-name/se/seafile-client/fix_build_with_QT6.patch
diff --git a/pkgs/by-name/se/seafile-client/package.nix b/pkgs/by-name/se/seafile-client/package.nix
diff --git a/pkgs/by-name/st/stacktile/fix-compilation.patch b/pkgs/by-name/st/stacktile/fix-compilation.patch
diff --git a/pkgs/by-name/st/stacktile/package.nix b/pkgs/by-name/st/stacktile/package.nix
diff --git a/pkgs/by-name/ta/taglib_extras/2001-taglib-extras-Fix-taglib-2.x-compat.patch b/pkgs/by-name/ta/taglib_extras/2001-taglib-extras-Fix-taglib-2.x-compat.patch
diff --git a/pkgs/by-name/ta/taglib_extras/package.nix b/pkgs/by-name/ta/taglib_extras/package.nix
diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
diff --git a/pkgs/by-name/th/thc-secure-delete/signal-handler-fix.patch b/pkgs/by-name/th/thc-secure-delete/signal-handler-fix.patch
diff --git a/pkgs/by-name/wi/winbox3/package.nix b/pkgs/by-name/wi/winbox3/package.nix
diff --git a/pkgs/by-name/wi/winbox3/winbox.png b/pkgs/by-name/wi/winbox3/winbox.png
diff --git a/pkgs/development/libraries/qtstyleplugins/0001-fix-build-against-Qt-5.15.patch b/pkgs/development/libraries/qtstyleplugins/0001-fix-build-against-Qt-5.15.patch
diff --git a/pkgs/development/libraries/qtstyleplugins/0002-fix-gtk2-background.patch b/pkgs/development/libraries/qtstyleplugins/0002-fix-gtk2-background.patch
diff --git a/pkgs/development/libraries/qtstyleplugins/default.nix b/pkgs/development/libraries/qtstyleplugins/default.nix
diff --git a/pkgs/development/mobile/webos/0001-Use-usb_bulk_-read-write-instead-of-homemade-handler.patch b/pkgs/development/mobile/webos/0001-Use-usb_bulk_-read-write-instead-of-homemade-handler.patch
diff --git a/pkgs/development/mobile/webos/novacomd.nix b/pkgs/development/mobile/webos/novacomd.nix
diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
diff --git a/pkgs/development/python-modules/sip/sip-4-python3-11.patch b/pkgs/development/python-modules/sip/sip-4-python3-11.patch
diff --git a/pkgs/os-specific/linux/netatop/default.nix b/pkgs/os-specific/linux/netatop/default.nix
diff --git a/pkgs/os-specific/linux/netatop/netatop_kernel_6.15.patch b/pkgs/os-specific/linux/netatop/netatop_kernel_6.15.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/gcc-14.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/gcc-14.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/gcc-15.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/gcc-15.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-4.16+-memory-encryption.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-4.16+-memory-encryption.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.10.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.10.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.12.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.12.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.13.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.13.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.14.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.14.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.15.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.15.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.17.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.17.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.2.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.2.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.3.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.3.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.4.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.4.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.5.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.5.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.6.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.6.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.8.patch b/pkgs/os-specific/linux/nvidia-x11/patches/390xx/kernel-6.8.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/0001-Fix-conftest-to-ignore-implicit-function-declaration.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/0001-Fix-conftest-to-ignore-implicit-function-declaration.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/0002-Fix-conftest-to-use-a-short-wchar_t.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/0002-Fix-conftest-to-use-a-short-wchar_t.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/0003-Fix-conftest-to-use-nv_drm_gem_vmap-which-has-the-se.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/0003-Fix-conftest-to-use-nv_drm_gem_vmap-which-has-the-se.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/kernel-6.10.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/kernel-6.10.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/kernel-6.12.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/kernel-6.12.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-gcc-15.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-gcc-15.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.13.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.13.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.14.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.14.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.15.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.15.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.17.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.17.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.19-part1.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.19-part1.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.19-part2.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-6.19-part2.patch
diff --git a/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-7.0.patch b/pkgs/os-specific/linux/nvidia-x11/patches/470xx/nvidia-470xx-fix-linux-7.0.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/44cfb2b9d20b5eea5f0b3be347b98726a543a247.patch
