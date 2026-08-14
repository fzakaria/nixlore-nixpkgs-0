From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gimp2: drop
Date: Fri, 14 Aug 2026 19:44:04 +0000
Message-ID: <552743.patch.6e86bd6df408@nixpkgs.nixlore.dev>
In-Reply-To: <552743@nixpkgs.nixlore.dev>
References: <552743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552743/commits/6e86bd6df408a6a160cddaefb2eb0b67d133e5e4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's finally time to get rid of this.

Part of #410814
---
 doc/release-notes/rl-2611.section.md          |   2 +
 .../graphics/gimp/2.0/default.nix             | 292 ------------------
 .../gimp/2.0/force-enable-libheif.patch       |  22 --
 .../2.0/hardcode-plugin-interpreters.patch    |  11 -
 .../gimp/2.0/remove-cc-reference.patch        |  13 -
 pkgs/applications/graphics/gimp/wrapper.nix   |   7 +-
 pkgs/top-level/aliases.nix                    |   3 +
 pkgs/top-level/all-packages.nix               |  16 -
 pkgs/top-level/release.nix                    |   1 -
 9 files changed, 6 insertions(+), 361 deletions(-)
 delete mode 100644 pkgs/applications/graphics/gimp/2.0/default.nix
 delete mode 100644 pkgs/applications/graphics/gimp/2.0/force-enable-libheif.patch
 delete mode 100644 pkgs/applications/graphics/gimp/2.0/hardcode-plugin-interpreters.patch
 delete mode 100644 pkgs/applications/graphics/gimp/2.0/remove-cc-reference.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 599faa3f2147..f16c9c992d5f 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -98,6 +98,8 @@
 
 - `landrun` was updated to `0.1.17`, which included breaking changes, reference the [breaking changes](https://github.com/Zouuup/landrun/releases/tag/v0.1.17) section in the `landrun` release notes.
 
+- `gimp2` has been removed due to being unmaintained upstream, and depending on the deprecated GTK2 library. Along with that, all GIMP plugins in the `gimpPlugins` set that only worked with gimp 2.0 have been removed as well.
+
 - `libgdata` has been removed, as it was archived upstream and relied on the insecure libsoup 2.4.
 
 - `mcphost` has been removed, as it was archived upstream and declared unmaintained.
diff --git a/pkgs/applications/graphics/gimp/2.0/default.nix b/pkgs/applications/graphics/gimp/2.0/default.nix
deleted file mode 100644
index 941221302b6c..000000000000
--- a/pkgs/applications/graphics/gimp/2.0/default.nix
+++ /dev/null
@@ -1,292 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  replaceVars,
-  autoreconfHook,
-  pkg-config,
-  intltool,
-  babl,
-  gegl,
-  gtk2,
-  glib,
-  gdk-pixbuf,
-  isocodes,
-  pango,
-  cairo,
-  freetype,
-  fontconfig,
-  lcms,
-  libpng,
-  libjpeg,
-  libjxl,
-  poppler,
-  poppler_data,
-  libtiff,
-  libmng,
-  librsvg,
-  libwmf,
-  zlib,
-  libzip,
-  xz,
-  ghostscript,
-  aalib,
-  shared-mime-info,
-  libexif,
-  gettext,
-  makeWrapper,
-  gtk-doc,
-  libxpm,
-  glib-networking,
-  libmypaint,
-  gexiv2_0_10,
-  harfbuzz,
-  mypaint-brushes1,
-  libwebp,
-  libheif,
-  libxslt,
-  libgudev,
-  openexr,
-  desktopToDarwinBundle,
-  gtk-mac-integration-gtk2,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gimp";
-  version = "2.10.38";
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://download.gimp.org/pub/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-UKhF7sEciDH+hmFweVD1uERuNfMO37ms+Y+FwRM/hW4=";
-  };
-
-  patches = [
-    # to remove compiler from the runtime closure, reference was retained via
-    # gimp --version --verbose output
-    (replaceVars ./remove-cc-reference.patch {
-      cc_version = stdenv.cc.cc.name;
-    })
-
-    # Use absolute paths instead of relying on PATH
-    # to make sure plug-ins are loaded by the correct interpreter.
-    ./hardcode-plugin-interpreters.patch
-
-    # GIMP queries libheif.pc for builtin encoder/decoder support to determine if AVIF/HEIC files are supported
-    # (see https://gitlab.gnome.org/GNOME/gimp/-/blob/a8b1173ca441283971ee48f4778e2ffd1cca7284/configure.ac?page=2#L1846-1852)
-    # These variables have been removed since libheif 1.18.0
-    # (see https://github.com/strukturag/libheif/commit/cf0d89c6e0809427427583290547a7757428cf5a)
-    # This has already been fixed for the upcoming GIMP 3, but the fix has not been backported to 2.x yet
-    # (see https://gitlab.gnome.org/GNOME/gimp/-/issues/9080)
-    ./force-enable-libheif.patch
-    (fetchurl {
-      name = "CVE-2025-2760.patch";
-      # https://gitlab.gnome.org/GNOME/gimp/-/commit/c17b324910204a47828d6fbb542bdcefbd66bcc1
-      url = "https://salsa.debian.org/gnome-team/gimp/-/raw/4cb293ec1a3b273281d5d9daf94b833c293797d7/debian/patches/CVE-2025-2760.patch";
-      hash = "sha256-BH5cCyg0IjfamHPchZ0HBe8EAPrWeHINQ6r7FHaz0qw=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-2761.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/0806bc76ca74543d20e1307ccf6aebd26395c56c.patch";
-      hash = "sha256-I5dyD3gLbVdk5bTft3TveTWgBN7RouNpIByKbCYmGbo=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-5473.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/c855d1df60ebaf5ef8d02807d448eb088f147a2b.patch";
-      hash = "sha256-QO8u5XQD3XR+sUN//LsvWpTxHe0i9m4VvdnsUGnor/0=";
-    })
-    (fetchurl {
-      name = "CVE-2025-6035.patch";
-      # https://gitlab.gnome.org/GNOME/gimp/-/commit/548bc3a46d54711d974aae9ce1bce291376c0436
-      url = "https://salsa.debian.org/gnome-team/gimp/-/raw/4cb293ec1a3b273281d5d9daf94b833c293797d7/debian/patches/CVE-2025-6035.patch";
-      hash = "sha256-cbALgUEUO8k5jaN5Y7jUR/dHJ9rHF06m9zEM/AOcFDk=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-48797_1.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/8d309dd0385fdd298520b69148542375f56ef977.patch";
-      hash = "sha256-/JAUhbPko0EdHGSCnZIWVqPcXpdvRML5Fqx5w/B3P8k=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-48797_2.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/97f8c2e468cffce70c6772e74cbff8eda4e8c180.patch";
-      hash = "sha256-tNG2fpZ0iRk0thrcxjZqb/zgvf4ctmXEy8iSOz5ufCo=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-48797_3.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/d7f0829ae995ca7ca9c64851a1ed03b11702ef1c.patch";
-      hash = "sha256-Byvc0i8TS33ZAKONxkrS0iFdWTXZP2w8Ma+k15DGVkw=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-48797_4.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/ffb7cad1a402377927bc2dc62dad324ae03cec92.patch";
-      hash = "sha256-PZvP4B3U+YalxWwmLhXyTZRacTtkG289JUWsQtZW4BE=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-48798_1.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/ebf0b569a63f15b5dc7532f16936104af1e09f02.patch";
-      hash = "sha256-VyPbSyRTo+sYg2JkAH3h5exYHDMqIEHc9gYRcM/8wzg=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-48798_2.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/e7523ed41271e48a909011b8598d496c1be642e2.patch";
-      hash = "sha256-ACoxobr2ySpH9VJVdJyWxQpZXOTSEs1me4Q0Rq3bDaE=";
-    })
-    (fetchurl {
-      name = "CVE-2025-10922.patch";
-      # https://gitlab.gnome.org/GNOME/gimp/-/commit/0f309f9a8d82f43fa01383bc5a5c41d28727d9e3
-      url = "https://salsa.debian.org/gnome-team/gimp/-/raw/4cb293ec1a3b273281d5d9daf94b833c293797d7/debian/patches/CVE-2025-10922.patch";
-      hash = "sha256-xkhmlOqk2QiOi4Le7v6e9PdTNxVHpSmuZJTTqKdThUo=";
-    })
-    (fetchurl {
-      name = "CVE-2025-10934.patch";
-      # https://gitlab.gnome.org/GNOME/gimp/-/commit/5c3e2122d53869599d77ef0f1bdece117b24fd7c
-      url = "https://salsa.debian.org/gnome-team/gimp/-/raw/4cb293ec1a3b273281d5d9daf94b833c293797d7/debian/patches/CVE-2025-10934.patch";
-      hash = "sha256-MmYdh74cky/dF3UTHC0xpDW6+aa8Vzh+4ADHCDtIDzo=";
-    })
-    (fetchurl {
-      name = "c23.patch";
-      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/85bdad2b2ca7ba36a01bef945b1c4b193a2fa9d0.patch";
-      hash = "sha256-6g2Zhbx+WxX7lOCYAFII0yDbwILecExwFD22tZDED50=";
-    })
-  ];
-
-  # error: possibly undefined macro: AM_NLS
-  preAutoreconf = ''
-    cp ${gettext}/share/gettext/m4/nls.m4 m4macros
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook # hardcode-plugin-interpreters.patch changes Makefile.am
-    pkg-config
-    intltool
-    gettext
-    makeWrapper
-    gtk-doc
-    libxslt
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    desktopToDarwinBundle
-  ];
-
-  buildInputs = [
-    babl
-    gegl
-    gtk2
-    glib
-    gdk-pixbuf
-    pango
-    cairo
-    gexiv2_0_10
-    harfbuzz
-    isocodes
-    freetype
-    fontconfig
-    lcms
-    libpng
-    libjpeg
-    libjxl
-    poppler
-    poppler_data
-    libtiff
-    openexr
-    libmng
-    librsvg
-    libwmf
-    zlib
-    libzip
-    xz
-    ghostscript
-    aalib
-    shared-mime-info
-    libwebp
-    libheif
-    libexif
-    libxpm
-    glib-networking
-    libmypaint
-    mypaint-brushes1
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    gtk-mac-integration-gtk2
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libgudev
-  ];
-
-  # needed by gimp-2.0.pc
-  propagatedBuildInputs = [
-    gegl
-  ];
-
-  configureFlags = [
-    "--without-webkit" # old version is required
-    "--disable-check-update"
-    "--with-bug-report-url=https://github.com/NixOS/nixpkgs/issues/new"
-    "--with-icc-directory=/run/current-system/sw/share/color/icc"
-    # fix libdir in pc files (${exec_prefix} needs to be passed verbatim)
-    "--libdir=\${exec_prefix}/lib"
-    "--disable-python" # depends on Python2 which was EOLed on 2020-01-01
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  env = {
-    NIX_CFLAGS_COMPILE = toString (
-      [
-        "-Wno-error=int-conversion" # Needed for CVE-2025-10934 patch
-      ]
-      ++ lib.optionals stdenv.cc.isGNU [ "-Wno-error=incompatible-pointer-types" ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DGDK_OSX_BIG_SUR=16" ]
-    );
-
-    # Check if librsvg was built with --disable-pixbuf-loader.
-    PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${librsvg}/${gdk-pixbuf.moduleDir}";
-  };
-
-  preConfigure = ''
-    # The check runs before glib-networking is registered
-    export GIO_EXTRA_MODULES="${glib-networking}/lib/gio/modules:$GIO_EXTRA_MODULES"
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/gimp-${lib.versions.majorMinor finalAttrs.version} \
-      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
-  '';
-
-  passthru = {
-    # The declarations for `gimp-with-plugins` wrapper,
-    # used for determining plug-in installation paths
-    apiVersion = "${
-      toString (
-        lib.toInt (lib.versions.major finalAttrs.version)
-        + (if lib.versions.minor finalAttrs.version == "99" then 1 else 0)
-      )
-    }.0";
-    appVersion = lib.versions.majorMinor finalAttrs.version;
-    majorVersion = lib.warn "gimp2.majorVersion is deprecated in favour of gimp2.apiVersion and gimp2.appVersion" finalAttrs.passthru.apiVersion;
-    targetLibDir = "lib/gimp/${finalAttrs.passthru.apiVersion}";
-    targetDataDir = "share/gimp/${finalAttrs.passthru.apiVersion}";
-    targetPluginDir = "${finalAttrs.passthru.targetLibDir}/plug-ins";
-    targetScriptDir = "${finalAttrs.passthru.targetDataDir}/scripts";
-
-    # probably its a good idea to use the same gtk in plugins ?
-    gtk = gtk2;
-  };
-
-  meta = {
-    description = "GNU Image Manipulation Program";
-    homepage = "https://www.gimp.org/";
-    maintainers = [ ];
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    mainProgram = "gimp";
-  };
-})
diff --git a/pkgs/applications/graphics/gimp/2.0/force-enable-libheif.patch b/pkgs/applications/graphics/gimp/2.0/force-enable-libheif.patch
deleted file mode 100644
index de3dfb09b95e..000000000000
--- a/pkgs/applications/graphics/gimp/2.0/force-enable-libheif.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 48c3c77892..3189781817 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -1843,13 +1843,13 @@ can_export_heic=no
- can_import_avif=no
- can_export_avif=no
- if test "x$have_libheif" = xyes; then
--  can_import_heic=`$PKG_CONFIG --variable=builtin_h265_decoder libheif`
--  can_export_heic=`$PKG_CONFIG --variable=builtin_h265_encoder libheif`
-+  can_import_heic=yes
-+  can_export_heic=yes
-   if test "x$can_import_heic" = xyes; then
-     MIME_TYPES="$MIME_TYPES;image/heif;image/heic"
-   fi
--  can_import_avif=`$PKG_CONFIG --variable=builtin_avif_decoder libheif`
--  can_export_avif=`$PKG_CONFIG --variable=builtin_avif_encoder libheif`
-+  can_import_avif=yes
-+  can_export_avif=yes
-   if test "x$can_import_avif" = xyes; then
-     MIME_TYPES="$MIME_TYPES;image/avif"
-   fi
diff --git a/pkgs/applications/graphics/gimp/2.0/hardcode-plugin-interpreters.patch b/pkgs/applications/graphics/gimp/2.0/hardcode-plugin-interpreters.patch
deleted file mode 100644
index 1528404c31d2..000000000000
--- a/pkgs/applications/graphics/gimp/2.0/hardcode-plugin-interpreters.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/plug-ins/pygimp/Makefile.am
-+++ b/plug-ins/pygimp/Makefile.am
-@@ -157,7 +157,7 @@ install-interp-file:
- 	echo 'python=$(PYBIN_PATH)' > '$(DESTDIR)$(pyinterpfile)'
- 	echo 'python2=$(PYBIN_PATH)' >> '$(DESTDIR)$(pyinterpfile)'
- 	echo '/usr/bin/python=$(PYBIN_PATH)' >> '$(DESTDIR)$(pyinterpfile)'
--	echo ":Python:E::py::`basename $(PYTHON)`:" >> '$(DESTDIR)$(pyinterpfile)'
-+	echo ":Python:E::py::$(PYTHON):" >> '$(DESTDIR)$(pyinterpfile)'
- 
- install-data-local: install-env-file install-interp-file
- 
diff --git a/pkgs/applications/graphics/gimp/2.0/remove-cc-reference.patch b/pkgs/applications/graphics/gimp/2.0/remove-cc-reference.patch
deleted file mode 100644
index 20c350bdaea1..000000000000
--- a/pkgs/applications/graphics/gimp/2.0/remove-cc-reference.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/app/gimp-version.c b/app/gimp-version.c
-index 3d1894a036..48bb670b64 100644
---- a/app/gimp-version.c
-+++ b/app/gimp-version.c
-@@ -230,7 +230,7 @@ gimp_version (gboolean be_verbose,
-                                       GIMP_BUILD_ID,
-                                       gimp_version_get_revision (),
-                                       GIMP_BUILD_PLATFORM_FAMILY,
--                                      CC_VERSION,
-+                                      "@cc_version@",
-                                       lib_versions);
-       g_free (lib_versions);
- 
diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
index 2be8c70e9973..7291f3dc6381 100644
--- a/pkgs/applications/graphics/gimp/wrapper.nix
+++ b/pkgs/applications/graphics/gimp/wrapper.nix
@@ -3,7 +3,6 @@
   symlinkJoin,
   makeWrapper,
   gimpPlugins,
-  gnome-themes-extra,
   plugins ? null,
 }:
 
@@ -13,11 +12,7 @@ let
     lib.attrValues gimpPlugins
   );
   selectedPlugins = lib.filter (pkg: pkg != gimp) (if plugins == null then allPlugins else plugins);
-  extraArgs =
-    map (x: x.wrapArgs or "") selectedPlugins
-    ++ lib.optionals (gimp.apiVersion == "2.0") [
-      ''--prefix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0"''
-    ];
+  extraArgs = map (x: x.wrapArgs or "") selectedPlugins;
   majorVersion = lib.versions.major gimp.version;
 
 in
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b50cb5171c17..35866e4823a0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1016,6 +1016,9 @@ mapAliases {
   gh-copilot = throw "'gh-copilot' has been removed since it has been deprecated and archived upstream. Consider using 'github-copilot-cli' instead"; # Added 2026-01-20
   gImageReader = gimagereader; # Added 2026-02-08
   gImageReader-qt = gimagereader-qt; # Added 2026-02-08
+  gimp2 = throw "'gimp2' has been removed as it depended on the deprecated GTK2 engine and is unmaintained by the GIMP developers. Consider using 'gimp' instead."; # Added 2026-08-14
+  gimp2-with-plugins = throw "'gimp2-with-plugins' has been removed as it depended on the deprecated GTK2 engine and is unmaintained by the GIMP developers. Consider using 'gimp-with-plugins' instead."; # Added 2026-08-14
+  gimp2Plugins = throw "'gimp2Plugins' has been removed as it depended on the deprecated GTK2 engine and is unmaintained by the GIMP developers. Consider using 'gimp3' plus 'gimpPlugins' instead."; # Added 2026-08-14
   gimp3 = gimp; # Added 2025-10-03
   gimp3-with-plugins = gimp-with-plugins; # Added 2025-10-03
   gimp3Plugins = gimpPlugins; # Added 2025-10-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b983988e8dc4..ace6939106d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8511,22 +8511,6 @@ with pkgs;
     freeoffice
     ;
 
-  gimp2 = callPackage ../applications/graphics/gimp/2.0 {
-    lcms = lcms2;
-    stdenv = if stdenv.cc.isGNU then gcc14Stdenv else stdenv;
-  };
-
-  gimp2-with-plugins = callPackage ../applications/graphics/gimp/wrapper.nix {
-    gimpPlugins = gimp2Plugins;
-    plugins = null; # All packaged plugins enabled, if not explicit plugin list supplied
-  };
-
-  gimp2Plugins = recurseIntoAttrs (
-    callPackage ../applications/graphics/gimp/plugins {
-      gimp = gimp2;
-    }
-  );
-
   gimp = callPackage ../applications/graphics/gimp {
     lcms = lcms2;
   };
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index eae7f1ac1f72..a0b38e82f5a8 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -148,7 +148,6 @@ let
             # jobs.firefox-unwrapped.aarch64-darwin
             jobs.qt5.qtmultimedia.aarch64-darwin
             jobs.inkscape.aarch64-darwin
-            jobs.gimp2.aarch64-darwin # FIXME replace with gimp once https://github.com/NixOS/nixpkgs/issues/411189 is resolved
             jobs.emacs.aarch64-darwin
             jobs.wireshark.aarch64-darwin
 
