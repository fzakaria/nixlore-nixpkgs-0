From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] libextractor: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:41 +0000
Message-ID: <480855.patch.54f8775171c3@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/54f8775171c36d817a3a885089642566dd61f77e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds

i removed the libmpeg = mpeg2dec, because mpeg2dec is just an alias for libmpeg
see https://github.com/NixOS/nixpkgs/blob/5d361f1d1d9861315db845a33fa2ac6c77f075ef/pkgs/top-level/all-packages.nix#L7620
---
 .../libextractor/gst-hardcode-plugins.patch   |  11 ++
 pkgs/by-name/li/libextractor/package.nix      | 131 ++++++++++++++++++
 .../libraries/libextractor/default.nix        | 131 ------------------
 .../libextractor/gst-hardcode-plugins.patch   |  11 --
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 142 insertions(+), 146 deletions(-)
 create mode 100644 pkgs/by-name/li/libextractor/gst-hardcode-plugins.patch
 create mode 100644 pkgs/by-name/li/libextractor/package.nix
 delete mode 100644 pkgs/development/libraries/libextractor/default.nix
 delete mode 100644 pkgs/development/libraries/libextractor/gst-hardcode-plugins.patch

diff --git a/pkgs/by-name/li/libextractor/gst-hardcode-plugins.patch b/pkgs/by-name/li/libextractor/gst-hardcode-plugins.patch
new file mode 100644
index 000000000000..73ecf5f252f6
--- /dev/null
+++ b/pkgs/by-name/li/libextractor/gst-hardcode-plugins.patch
@@ -0,0 +1,11 @@
+--- a/src/plugins/gstreamer_extractor.c
++++ b/src/plugins/gstreamer_extractor.c
+@@ -2215,6 +2215,7 @@ void __attribute__ ((constructor))
+ gstreamer_init ()
+ {
+   gst_init (NULL, NULL);
++  @load_gst_plugins@
+   g_log_set_default_handler (&log_handler, NULL);
+   g_log_set_handler (NULL, G_LOG_LEVEL_MASK | G_LOG_FLAG_FATAL | G_LOG_FLAG_RECURSION,
+                     &log_handler, NULL);
+
diff --git a/pkgs/by-name/li/libextractor/package.nix b/pkgs/by-name/li/libextractor/package.nix
new file mode 100644
index 000000000000..17bae5ab296a
--- /dev/null
+++ b/pkgs/by-name/li/libextractor/package.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch2,
+  replaceVars,
+  libtool,
+  gettext,
+  zlib,
+  bzip2,
+  flac,
+  libvorbis,
+  exiv2,
+  libgsf,
+  pkg-config,
+  rpmSupport ? stdenv.hostPlatform.isLinux,
+  rpm,
+  gstreamerSupport ? true,
+  gst_all_1,
+  # ^ Needed e.g. for proper id3 and FLAC support.
+  #   Set to `false` to decrease package closure size by about 87 MB (53%).
+  gstPlugins ? (
+    gst: [
+      gst.gst-plugins-base
+      gst.gst-plugins-good
+    ]
+  ),
+  # If an application needs additional gstreamer plugins it can also make them
+  # available by adding them to the environment variable
+  # GST_PLUGIN_SYSTEM_PATH_1_0, e.g. like this:
+  # postInstall = ''
+  #   wrapProgram $out/bin/extract --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+  # '';
+  # See also <https://nixos.org/nixpkgs/manual/#sec-language-gnome>.
+  gtkSupport ? true,
+  glib,
+  gtk3,
+  videoSupport ? true,
+  libmpeg2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libextractor";
+  version = "1.13";
+
+  src = fetchurl {
+    url = "mirror://gnu/libextractor/${pname}-${version}.tar.gz";
+    hash = "sha256-u48xLFHSAlciQ/ETxrYtghAwGrMMuu5gT5g32HjN91U=";
+  };
+
+  patches = [
+    # 0008513: test_exiv2 fails with Exiv2 0.28
+    # https://bugs.gnunet.org/view.php?id=8513
+    (fetchpatch2 {
+      url = "https://sources.debian.org/data/main/libe/libextractor/1%3A1.13-4/debian/patches/exiv2-0.28.diff";
+      hash = "sha256-Re5iwlSyEpWu3PcHibaRKSfmdyHSZGMOdMZ6svTofvs=";
+    })
+  ]
+  ++ lib.optionals gstreamerSupport [
+
+    # Libraries cannot be wrapped so we need to hardcode the plug-in paths.
+    (replaceVars ./gst-hardcode-plugins.patch {
+      load_gst_plugins = lib.concatMapStrings (
+        plugin: ''gst_registry_scan_path(gst_registry_get(), "${lib.getLib plugin}/lib/gstreamer-1.0");''
+      ) (gstPlugins gst_all_1);
+    })
+  ];
+
+  preConfigure = ''
+    echo "patching installation directory in \`extractor.c'..."
+    sed -i "src/main/extractor.c" \
+        -e "s|pexe[[:blank:]]*=.*$|pexe = strdup(\"$out/lib/\");|g"
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libtool
+    gettext
+    zlib
+    bzip2
+    flac
+    libvorbis
+    exiv2
+    libgsf
+  ]
+  ++ lib.optionals rpmSupport [ rpm ]
+  ++ lib.optionals gstreamerSupport ([ gst_all_1.gstreamer ] ++ gstPlugins gst_all_1)
+  ++ lib.optionals gtkSupport [
+    glib
+    gtk3
+  ]
+  ++ lib.optionals videoSupport [ libmpeg2 ];
+
+  # Checks need to be run after "make install", otherwise plug-ins are not in
+  # the search path, etc.
+  doCheck = false;
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
+  installCheckPhase = "make check";
+
+  meta = {
+    description = "Simple library for keyword extraction";
+    mainProgram = "extract";
+
+    longDescription = ''
+      GNU libextractor is a library used to extract meta-data from files
+      of arbitrary type.  It is designed to use helper-libraries to perform
+      the actual extraction, and to be trivially extendable by linking
+      against external extractors for additional file types.
+
+      The goal is to provide developers of file-sharing networks or
+      WWW-indexing bots with a universal library to obtain simple keywords
+      to match against queries.  libextractor contains a shell-command
+      extract that, similar to the well-known file command, can extract
+      meta-data from a file an print the results to stdout.
+
+      Currently, libextractor supports the following formats: HTML, PDF,
+      PS, OLE2 (DOC, XLS, PPT), OpenOffice (sxw), StarOffice (sdw), DVI,
+      MAN, FLAC, MP3 (ID3v1 and ID3v2), NSF(E) (NES music), SID (C64
+      music), OGG, WAV, EXIV2, JPEG, GIF, PNG, TIFF, DEB, RPM, TAR(.GZ),
+      ZIP, ELF, S3M (Scream Tracker 3), XM (eXtended Module), IT (Impulse
+      Tracker), FLV, REAL, RIFF (AVI), MPEG, QT and ASF.  Also, various
+      additional MIME types are detected.
+    '';
+
+    license = lib.licenses.gpl3Plus;
+
+    maintainers = [ lib.maintainers.jorsn ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
deleted file mode 100644
index 17bae5ab296a..000000000000
--- a/pkgs/development/libraries/libextractor/default.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch2,
-  replaceVars,
-  libtool,
-  gettext,
-  zlib,
-  bzip2,
-  flac,
-  libvorbis,
-  exiv2,
-  libgsf,
-  pkg-config,
-  rpmSupport ? stdenv.hostPlatform.isLinux,
-  rpm,
-  gstreamerSupport ? true,
-  gst_all_1,
-  # ^ Needed e.g. for proper id3 and FLAC support.
-  #   Set to `false` to decrease package closure size by about 87 MB (53%).
-  gstPlugins ? (
-    gst: [
-      gst.gst-plugins-base
-      gst.gst-plugins-good
-    ]
-  ),
-  # If an application needs additional gstreamer plugins it can also make them
-  # available by adding them to the environment variable
-  # GST_PLUGIN_SYSTEM_PATH_1_0, e.g. like this:
-  # postInstall = ''
-  #   wrapProgram $out/bin/extract --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
-  # '';
-  # See also <https://nixos.org/nixpkgs/manual/#sec-language-gnome>.
-  gtkSupport ? true,
-  glib,
-  gtk3,
-  videoSupport ? true,
-  libmpeg2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libextractor";
-  version = "1.13";
-
-  src = fetchurl {
-    url = "mirror://gnu/libextractor/${pname}-${version}.tar.gz";
-    hash = "sha256-u48xLFHSAlciQ/ETxrYtghAwGrMMuu5gT5g32HjN91U=";
-  };
-
-  patches = [
-    # 0008513: test_exiv2 fails with Exiv2 0.28
-    # https://bugs.gnunet.org/view.php?id=8513
-    (fetchpatch2 {
-      url = "https://sources.debian.org/data/main/libe/libextractor/1%3A1.13-4/debian/patches/exiv2-0.28.diff";
-      hash = "sha256-Re5iwlSyEpWu3PcHibaRKSfmdyHSZGMOdMZ6svTofvs=";
-    })
-  ]
-  ++ lib.optionals gstreamerSupport [
-
-    # Libraries cannot be wrapped so we need to hardcode the plug-in paths.
-    (replaceVars ./gst-hardcode-plugins.patch {
-      load_gst_plugins = lib.concatMapStrings (
-        plugin: ''gst_registry_scan_path(gst_registry_get(), "${lib.getLib plugin}/lib/gstreamer-1.0");''
-      ) (gstPlugins gst_all_1);
-    })
-  ];
-
-  preConfigure = ''
-    echo "patching installation directory in \`extractor.c'..."
-    sed -i "src/main/extractor.c" \
-        -e "s|pexe[[:blank:]]*=.*$|pexe = strdup(\"$out/lib/\");|g"
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    libtool
-    gettext
-    zlib
-    bzip2
-    flac
-    libvorbis
-    exiv2
-    libgsf
-  ]
-  ++ lib.optionals rpmSupport [ rpm ]
-  ++ lib.optionals gstreamerSupport ([ gst_all_1.gstreamer ] ++ gstPlugins gst_all_1)
-  ++ lib.optionals gtkSupport [
-    glib
-    gtk3
-  ]
-  ++ lib.optionals videoSupport [ libmpeg2 ];
-
-  # Checks need to be run after "make install", otherwise plug-ins are not in
-  # the search path, etc.
-  doCheck = false;
-  doInstallCheck = !stdenv.hostPlatform.isDarwin;
-  installCheckPhase = "make check";
-
-  meta = {
-    description = "Simple library for keyword extraction";
-    mainProgram = "extract";
-
-    longDescription = ''
-      GNU libextractor is a library used to extract meta-data from files
-      of arbitrary type.  It is designed to use helper-libraries to perform
-      the actual extraction, and to be trivially extendable by linking
-      against external extractors for additional file types.
-
-      The goal is to provide developers of file-sharing networks or
-      WWW-indexing bots with a universal library to obtain simple keywords
-      to match against queries.  libextractor contains a shell-command
-      extract that, similar to the well-known file command, can extract
-      meta-data from a file an print the results to stdout.
-
-      Currently, libextractor supports the following formats: HTML, PDF,
-      PS, OLE2 (DOC, XLS, PPT), OpenOffice (sxw), StarOffice (sdw), DVI,
-      MAN, FLAC, MP3 (ID3v1 and ID3v2), NSF(E) (NES music), SID (C64
-      music), OGG, WAV, EXIV2, JPEG, GIF, PNG, TIFF, DEB, RPM, TAR(.GZ),
-      ZIP, ELF, S3M (Scream Tracker 3), XM (eXtended Module), IT (Impulse
-      Tracker), FLV, REAL, RIFF (AVI), MPEG, QT and ASF.  Also, various
-      additional MIME types are detected.
-    '';
-
-    license = lib.licenses.gpl3Plus;
-
-    maintainers = [ lib.maintainers.jorsn ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/libextractor/gst-hardcode-plugins.patch b/pkgs/development/libraries/libextractor/gst-hardcode-plugins.patch
deleted file mode 100644
index 73ecf5f252f6..000000000000
--- a/pkgs/development/libraries/libextractor/gst-hardcode-plugins.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/plugins/gstreamer_extractor.c
-+++ b/src/plugins/gstreamer_extractor.c
-@@ -2215,6 +2215,7 @@ void __attribute__ ((constructor))
- gstreamer_init ()
- {
-   gst_init (NULL, NULL);
-+  @load_gst_plugins@
-   g_log_set_default_handler (&log_handler, NULL);
-   g_log_set_handler (NULL, G_LOG_LEVEL_MASK | G_LOG_FLAG_FATAL | G_LOG_FLAG_RECURSION,
-                     &log_handler, NULL);
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9024a74fc447..9258b2d5afa9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7149,10 +7149,6 @@ with pkgs;
     extraOnly = true;
   };
 
-  libextractor = callPackage ../development/libraries/libextractor {
-    libmpeg2 = mpeg2dec;
-  };
-
   libfive = libsForQt5.callPackage ../development/libraries/libfive { };
 
   # Use Apple’s fork of libffi by default, which provides APIs and trampoline functionality that is not yet
