From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: refactor package definitions
Date: Sun, 10 Aug 2025 13:48:53 +0000
Message-ID: <432530.patch.fb3b37f154c2@nixpkgs.nixlore.dev>
In-Reply-To: <432530@nixpkgs.nixlore.dev>
References: <432530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432530/commits/fb3b37f154c2082282206a9c29a51c69daa2341d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treewide: refactor package definitions
---
 pkgs/by-name/_8/_86Box-with-roms/package.nix  |   8 ++
 pkgs/by-name/ha/harfbuzzFull/package.nix      |   8 ++
 pkgs/by-name/hi/highfive-mpi/package.nix      |   8 ++
 .../is/iso-flags-png-320x240/package.nix      |  12 ++
 pkgs/by-name/is/iso-flags/package.nix         |  10 +-
 .../libextractor/gst-hardcode-plugins.patch   |  11 ++
 pkgs/by-name/li/libextractor/package.nix      | 130 +++++++++++++++++
 pkgs/by-name/li/libfm-extra/package.nix       |   7 +
 pkgs/by-name/pp/ppsspp-qt/package.nix         |  12 ++
 .../by-name/pp/ppsspp-sdl-wayland/package.nix |  12 ++
 pkgs/by-name/pp/ppsspp-sdl/package.nix        |  12 ++
 pkgs/by-name/vi/vifm-full/package.nix         |  11 ++
 .../libraries/libextractor/default.nix        | 131 ------------------
 .../libextractor/gst-hardcode-plugins.patch   |  11 --
 pkgs/top-level/all-packages.nix               |  64 ---------
 15 files changed, 236 insertions(+), 211 deletions(-)
 create mode 100644 pkgs/by-name/_8/_86Box-with-roms/package.nix
 create mode 100644 pkgs/by-name/ha/harfbuzzFull/package.nix
 create mode 100644 pkgs/by-name/hi/highfive-mpi/package.nix
 create mode 100644 pkgs/by-name/is/iso-flags-png-320x240/package.nix
 create mode 100644 pkgs/by-name/li/libextractor/gst-hardcode-plugins.patch
 create mode 100644 pkgs/by-name/li/libextractor/package.nix
 create mode 100644 pkgs/by-name/li/libfm-extra/package.nix
 create mode 100644 pkgs/by-name/pp/ppsspp-qt/package.nix
 create mode 100644 pkgs/by-name/pp/ppsspp-sdl-wayland/package.nix
 create mode 100644 pkgs/by-name/pp/ppsspp-sdl/package.nix
 create mode 100644 pkgs/by-name/vi/vifm-full/package.nix
 delete mode 100644 pkgs/development/libraries/libextractor/default.nix
 delete mode 100644 pkgs/development/libraries/libextractor/gst-hardcode-plugins.patch

diff --git a/pkgs/by-name/_8/_86Box-with-roms/package.nix b/pkgs/by-name/_8/_86Box-with-roms/package.nix
new file mode 100644
index 000000000000..7f7544a474a1
--- /dev/null
+++ b/pkgs/by-name/_8/_86Box-with-roms/package.nix
@@ -0,0 +1,8 @@
+{
+  _86Box,
+}:
+
+_86Box.override {
+  unfreeEnableRoms = true;
+  unfreeEnableDiscord = true;
+}
diff --git a/pkgs/by-name/ha/harfbuzzFull/package.nix b/pkgs/by-name/ha/harfbuzzFull/package.nix
new file mode 100644
index 000000000000..e98d36c2f77f
--- /dev/null
+++ b/pkgs/by-name/ha/harfbuzzFull/package.nix
@@ -0,0 +1,8 @@
+{
+  harfbuzz,
+}:
+
+harfbuzz.override {
+  withGraphite2 = true;
+  withIcu = true;
+}
diff --git a/pkgs/by-name/hi/highfive-mpi/package.nix b/pkgs/by-name/hi/highfive-mpi/package.nix
new file mode 100644
index 000000000000..172d35506933
--- /dev/null
+++ b/pkgs/by-name/hi/highfive-mpi/package.nix
@@ -0,0 +1,8 @@
+{
+  highfive,
+  hdf5-mpi,
+}:
+
+highfive.override {
+  hdf5 = hdf5-mpi;
+}
diff --git a/pkgs/by-name/is/iso-flags-png-320x240/package.nix b/pkgs/by-name/is/iso-flags-png-320x240/package.nix
new file mode 100644
index 000000000000..a0963c1ed8c8
--- /dev/null
+++ b/pkgs/by-name/is/iso-flags-png-320x240/package.nix
@@ -0,0 +1,12 @@
+{
+  iso-flags,
+}:
+
+iso-flags.overrideAttrs (oldAttrs: {
+  buildFlags = [ "png-country-320x240-fancy" ];
+  installPhase = ''
+    runHook preInstall
+      mkdir -p $out/share && mv build/png-country-4x2-fancy/res-320x240 $out/share/iso-flags-png
+      runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/is/iso-flags/package.nix b/pkgs/by-name/is/iso-flags/package.nix
index 298074c3310b..c88d389ee26f 100644
--- a/pkgs/by-name/is/iso-flags/package.nix
+++ b/pkgs/by-name/is/iso-flags/package.nix
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation {
     owner = "joielechong";
     repo = "iso-country-flags-svg-collection";
     rev = "9ebbd577b9a70fbfd9a1931be80c66e0d2f31a9d";
-    sha256 = "17bm7w4md56xywixfvp7vr3d6ihvxk3383i9i4rpmgm6qa9dyxdl";
+    hash = "sha256-tHXfksKmvnoziSkONMbsG0bTRt7nbtcj992UVgk/dZ0=";
   };
 
   nativeBuildInputs = [
@@ -42,11 +42,11 @@ stdenvNoCC.mkDerivation {
     mv build $out/share/iso-flags
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/joielechong/iso-country-flags-svg-collection";
     description = "248 country flag SVG & PNG icons with different icon styles";
-    license = [ licenses.publicDomain ];
-    platforms = platforms.linux; # the output assets should work anywhere, but unsure about the tools to build them...
-    maintainers = [ maintainers.mkg20001 ];
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.linux; # the output assets should work anywhere, but unsure about the tools to build them...
+    maintainers = with lib.maintainers; [ mkg20001 ];
   };
 }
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
index 000000000000..9cc9ef1d20f7
--- /dev/null
+++ b/pkgs/by-name/li/libextractor/package.nix
@@ -0,0 +1,130 @@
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
+  mpeg2dec,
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
+  ++ lib.optionals videoSupport [ mpeg2dec ];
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
+    maintainers = with lib.maintainers; [ jorsn ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/li/libfm-extra/package.nix b/pkgs/by-name/li/libfm-extra/package.nix
new file mode 100644
index 000000000000..5ec925b5175c
--- /dev/null
+++ b/pkgs/by-name/li/libfm-extra/package.nix
@@ -0,0 +1,7 @@
+{
+  libfm,
+}:
+
+libfm.override {
+  extraOnly = true;
+}
diff --git a/pkgs/by-name/pp/ppsspp-qt/package.nix b/pkgs/by-name/pp/ppsspp-qt/package.nix
new file mode 100644
index 000000000000..434a6c574fd0
--- /dev/null
+++ b/pkgs/by-name/pp/ppsspp-qt/package.nix
@@ -0,0 +1,12 @@
+{
+  ppsspp,
+}:
+
+let
+  argset = {
+    enableQt = true;
+    enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/11628
+    forceWayland = false;
+  };
+in
+ppsspp.override argset
diff --git a/pkgs/by-name/pp/ppsspp-sdl-wayland/package.nix b/pkgs/by-name/pp/ppsspp-sdl-wayland/package.nix
new file mode 100644
index 000000000000..44b10910c1a8
--- /dev/null
+++ b/pkgs/by-name/pp/ppsspp-sdl-wayland/package.nix
@@ -0,0 +1,12 @@
+{
+  ppsspp,
+}:
+
+let
+  argset = {
+    enableQt = false;
+    enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/13845
+    forceWayland = true;
+  };
+in
+ppsspp.override argset
diff --git a/pkgs/by-name/pp/ppsspp-sdl/package.nix b/pkgs/by-name/pp/ppsspp-sdl/package.nix
new file mode 100644
index 000000000000..346186d3d413
--- /dev/null
+++ b/pkgs/by-name/pp/ppsspp-sdl/package.nix
@@ -0,0 +1,12 @@
+{
+  ppsspp,
+}:
+
+let
+  argset = {
+    enableQt = false;
+    enableVulkan = true;
+    forceWayland = false;
+  };
+in
+ppsspp.override argset
diff --git a/pkgs/by-name/vi/vifm-full/package.nix b/pkgs/by-name/vi/vifm-full/package.nix
new file mode 100644
index 000000000000..7411487278b6
--- /dev/null
+++ b/pkgs/by-name/vi/vifm-full/package.nix
@@ -0,0 +1,11 @@
+{
+  vifm,
+  lib,
+  udisks2,
+  python3,
+}:
+
+vifm.override {
+  mediaSupport = true;
+  inherit lib udisks2 python3;
+}
diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
deleted file mode 100644
index bb8888d130dd..000000000000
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
-  meta = with lib; {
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
-    license = licenses.gpl3Plus;
-
-    maintainers = [ maintainers.jorsn ];
-    platforms = platforms.unix;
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
index 81e3e9bedb33..5635a1debd5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1314,11 +1314,6 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS
 
-  _86Box-with-roms = _86Box.override {
-    unfreeEnableRoms = true;
-    unfreeEnableDiscord = true;
-  };
-
   box64 = callPackage ../applications/emulators/box64 {
     hello-x86_64 = if stdenv.hostPlatform.isx86_64 then hello else pkgsCross.gnu64.hello;
   };
@@ -1375,36 +1370,6 @@ with pkgs;
     description = mame.meta.description + " (tools only)";
   } (lib.getOutput "tools" mame);
 
-  ppsspp-sdl =
-    let
-      argset = {
-        enableQt = false;
-        enableVulkan = true;
-        forceWayland = false;
-      };
-    in
-    ppsspp.override argset;
-
-  ppsspp-sdl-wayland =
-    let
-      argset = {
-        enableQt = false;
-        enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/13845
-        forceWayland = true;
-      };
-    in
-    ppsspp.override argset;
-
-  ppsspp-qt =
-    let
-      argset = {
-        enableQt = true;
-        enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/11628
-        forceWayland = false;
-      };
-    in
-    ppsspp.override argset;
-
   py65 = with python3.pkgs; toPythonApplication py65;
 
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
@@ -1457,11 +1422,6 @@ with pkgs;
 
   ### APPLICATIONS/FILE-MANAGERS
 
-  vifm-full = vifm.override {
-    mediaSupport = true;
-    inherit lib udisks2 python3;
-  };
-
   xfe = callPackage ../by-name/xf/xfe/package.nix {
     fox = fox_1_6;
   };
@@ -8231,15 +8191,8 @@ with pkgs;
 
   heimdal = callPackage ../development/libraries/kerberos/heimdal.nix { };
 
-  harfbuzzFull = harfbuzz.override {
-    withGraphite2 = true;
-    withIcu = true;
-  };
-
   herqq = libsForQt5.callPackage ../development/libraries/herqq { };
 
-  highfive-mpi = highfive.override { hdf5 = hdf5-mpi; };
-
   hivex = callPackage ../development/libraries/hivex { };
 
   hspell = callPackage ../development/libraries/hspell { };
@@ -8320,15 +8273,6 @@ with pkgs;
       callPackage ../development/libraries/irrlicht/mac.nix {
       };
 
-  iso-flags-png-320x240 = iso-flags.overrideAttrs (oldAttrs: {
-    buildFlags = [ "png-country-320x240-fancy" ];
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/share && mv build/png-country-4x2-fancy/res-320x240 $out/share/iso-flags-png
-      runHook postInstall
-    '';
-  });
-
   isoimagewriter = libsForQt5.callPackage ../tools/misc/isoimagewriter { };
 
   isort = with python3Packages; toPythonApplication isort;
@@ -8464,10 +8408,6 @@ with pkgs;
 
   dwarfdump = libdwarf.bin;
 
-  libfm-extra = libfm.override {
-    extraOnly = true;
-  };
-
   libgda5 = callPackage ../development/libraries/libgda/5.x.nix { };
 
   libgda6 = callPackage ../development/libraries/libgda/6.x.nix { };
@@ -8477,10 +8417,6 @@ with pkgs;
     callPackage ../development/libraries/libgnome-games-support/2.0.nix
       { };
 
-  libextractor = callPackage ../development/libraries/libextractor {
-    libmpeg2 = mpeg2dec;
-  };
-
   libfive = libsForQt5.callPackage ../development/libraries/libfive { };
 
   # Use Apple’s fork of libffi by default, which provides APIs and trampoline functionality that is not yet
