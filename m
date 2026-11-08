From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdr{,Plugins}: migrate vdr to by-name, update plugins path
Date: Sun, 08 Nov 2026 14:09:59 +0000
Message-ID: <584957.patch.2741d5f245c9@nixpkgs.nixlore.dev>
In-Reply-To: <584957@nixpkgs.nixlore.dev>
References: <584957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584957/commits/2741d5f245c962197e5cf4eafc9efbd811a21132
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/default.nix       |  89 -----------
 .../video/vdr/epgsearch/default.nix           |  60 -------
 .../applications/video/vdr/markad/default.nix |  49 ------
 .../video/vdr/nopacity/default.nix            |  33 ----
 pkgs/applications/video/vdr/plugins.nix       | 146 ------------------
 .../video/vdr/softhddevice/default.nix        |  56 -------
 .../video/vdr/streamdev/default.nix           |  40 -----
 .../video/vdr/xineliboutput/default.nix       |  98 ------------
 pkgs/by-name/vd/vdr/epgsearch/default.nix     |  60 +++++++
 pkgs/by-name/vd/vdr/markad/default.nix        |  49 ++++++
 pkgs/by-name/vd/vdr/nopacity/default.nix      |  33 ++++
 pkgs/by-name/vd/vdr/package.nix               |  89 +++++++++++
 pkgs/by-name/vd/vdr/plugins.nix               | 146 ++++++++++++++++++
 pkgs/by-name/vd/vdr/softhddevice/default.nix  |  56 +++++++
 pkgs/by-name/vd/vdr/streamdev/default.nix     |  40 +++++
 pkgs/by-name/vd/vdr/xineliboutput/default.nix |  98 ++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +-
 17 files changed, 572 insertions(+), 573 deletions(-)
 delete mode 100644 pkgs/applications/video/vdr/default.nix
 delete mode 100644 pkgs/applications/video/vdr/epgsearch/default.nix
 delete mode 100644 pkgs/applications/video/vdr/markad/default.nix
 delete mode 100644 pkgs/applications/video/vdr/nopacity/default.nix
 delete mode 100644 pkgs/applications/video/vdr/plugins.nix
 delete mode 100644 pkgs/applications/video/vdr/softhddevice/default.nix
 delete mode 100644 pkgs/applications/video/vdr/streamdev/default.nix
 delete mode 100644 pkgs/applications/video/vdr/xineliboutput/default.nix
 create mode 100644 pkgs/by-name/vd/vdr/epgsearch/default.nix
 create mode 100644 pkgs/by-name/vd/vdr/markad/default.nix
 create mode 100644 pkgs/by-name/vd/vdr/nopacity/default.nix
 create mode 100644 pkgs/by-name/vd/vdr/package.nix
 create mode 100644 pkgs/by-name/vd/vdr/plugins.nix
 create mode 100644 pkgs/by-name/vd/vdr/softhddevice/default.nix
 create mode 100644 pkgs/by-name/vd/vdr/streamdev/default.nix
 create mode 100644 pkgs/by-name/vd/vdr/xineliboutput/default.nix

diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
deleted file mode 100644
index 48a060ff41b6..000000000000
--- a/pkgs/applications/video/vdr/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  stdenv,
-  fetchgit,
-  fontconfig,
-  libjpeg,
-  libcap,
-  freetype,
-  fribidi,
-  pkg-config,
-  gettext,
-  systemd,
-  perl,
-  lib,
-  enableSystemd ? true,
-  enableBidi ? true,
-}:
-stdenv.mkDerivation rec {
-
-  pname = "vdr";
-  version = "2.8.4";
-
-  src = fetchgit {
-    url = "git://git.tvdr.de/vdr.git";
-    rev = version;
-    hash = "sha256-gS+h6uJsPVGE/bmmKRfy9HFqQCRf3vYSpOOI7wOCuQg=";
-  };
-
-  enableParallelBuilding = true;
-
-  postPatch = "substituteInPlace Makefile --replace libsystemd-daemon libsystemd";
-
-  buildInputs = [
-    fontconfig
-    libjpeg
-    libcap
-    freetype
-    perl
-  ]
-  ++ lib.optional enableSystemd systemd
-  ++ lib.optional enableBidi fribidi;
-
-  buildFlags = [
-    "vdr"
-    "i18n"
-  ]
-  ++ lib.optional enableSystemd "SDNOTIFY=1"
-  ++ lib.optional enableBidi "BIDI=1";
-
-  nativeBuildInputs = [ perl ];
-
-  # plugins uses the same build environment as vdr
-  propagatedNativeBuildInputs = [
-    pkg-config
-    gettext
-  ];
-
-  installFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX=" # needs to be empty, otherwise plugins try to install at same prefix
-  ];
-
-  installTargets = [
-    "install-pc"
-    "install-bin"
-    "install-doc"
-    "install-i18n"
-    "install-includes"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/lib/vdr # only needed if vdr is started without any plugin
-    mkdir -p $out/share/vdr/conf
-    cp *.conf $out/share/vdr/conf
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  meta = {
-    homepage = "https://www.tvdr.de/";
-    description = "Video Disc Recorder";
-    maintainers = [ lib.maintainers.ck3d ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/applications/video/vdr/epgsearch/default.nix b/pkgs/applications/video/vdr/epgsearch/default.nix
deleted file mode 100644
index 33f029bdba3d..000000000000
--- a/pkgs/applications/video/vdr/epgsearch/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  vdr,
-  util-linux,
-  groff,
-  perl,
-  pcre2,
-}:
-stdenv.mkDerivation rec {
-  pname = "vdr-epgsearch";
-  version = "2.4.6";
-
-  src = fetchFromGitHub {
-    repo = "vdr-plugin-epgsearch";
-    owner = "vdr-projects";
-    sha256 = "sha256-+csxlLBSIKiYIjgEPj0IUP8wZX9zuOM26cgA99uZ3EA=";
-    rev = "v${version}";
-  };
-
-  postPatch = ''
-    for f in *.sh; do
-      patchShebangs "$f"
-    done
-  '';
-
-  nativeBuildInputs = [
-    perl # for pod2man and pos2html
-    util-linux
-    groff
-  ];
-
-  buildInputs = [
-    vdr
-    pcre2
-  ];
-
-  buildFlags = [
-    "SENDMAIL="
-  ];
-
-  installFlags = [
-    "DESTDIR=$(out)"
-  ];
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Searchtimer and replacement of the VDR program menu";
-    mainProgram = "createcats";
-    maintainers = [ lib.maintainers.ck3d ];
-    license = lib.licenses.gpl2;
-    inherit (vdr.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/vdr/markad/default.nix b/pkgs/applications/video/vdr/markad/default.nix
deleted file mode 100644
index 81d5c599957b..000000000000
--- a/pkgs/applications/video/vdr/markad/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  vdr,
-  fetchFromGitHub,
-  ffmpeg,
-}:
-stdenv.mkDerivation rec {
-  pname = "vdr-markad";
-  version = "4.2.22";
-
-  src = fetchFromGitHub {
-    repo = "vdr-plugin-markad";
-    owner = "kfb77";
-    hash = "sha256-Sp9saT/w3QwLEz9mo4kMUrXMXc5S/DOxm4nN1FPEgtk=";
-    tag = "V${version}";
-  };
-
-  buildInputs = [
-    vdr
-    ffmpeg
-  ];
-
-  postPatch = ''
-    substituteInPlace command/Makefile --replace '/usr' ""
-
-    substituteInPlace plugin/markad.cpp \
-      --replace "/usr/bin" "$out/bin" \
-      --replace "/var/lib/markad" "$out/var/lib/markad"
-
-    substituteInPlace command/markad-standalone.cpp \
-      --replace "/var/lib/markad" "$out/var/lib/markad"
-  '';
-
-  buildFlags = [
-    "DESTDIR=$(out)"
-    "VDRDIR=${vdr.dev}/lib/pkgconfig"
-  ];
-
-  installFlags = buildFlags;
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Plugin for VDR that marks advertisements";
-    mainProgram = "markad";
-    maintainers = [ lib.maintainers.ck3d ];
-    inherit (vdr.meta) platforms license;
-  };
-}
diff --git a/pkgs/applications/video/vdr/nopacity/default.nix b/pkgs/applications/video/vdr/nopacity/default.nix
deleted file mode 100644
index 42277dca5f75..000000000000
--- a/pkgs/applications/video/vdr/nopacity/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  vdr,
-  graphicsmagick,
-}:
-stdenv.mkDerivation rec {
-  pname = "vdr-skin-nopacity";
-  version = "1.1.20";
-
-  src = fetchFromGitLab {
-    repo = "SkinNopacity";
-    owner = "kamel5";
-    hash = "sha256-50oCb9xixPQEwv3Ni1UUmmWVzky/MTvZaqSUczhsHWc=";
-    tag = version;
-  };
-
-  buildInputs = [
-    vdr
-    graphicsmagick
-  ];
-
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Highly customizable native true color skin for the Video Disc Recorder";
-    maintainers = [ lib.maintainers.ck3d ];
-    license = lib.licenses.gpl2;
-    inherit (vdr.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
deleted file mode 100644
index 12f59e05d2ea..000000000000
--- a/pkgs/applications/video/vdr/plugins.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  lib,
-  stdenv,
-  vdr,
-  fetchFromGitHub,
-  graphicsmagick,
-  boost,
-  libgcrypt,
-  ncurses,
-  callPackage,
-}:
-let
-  mkPlugin =
-    name:
-    stdenv.mkDerivation {
-      pname = name;
-      inherit (vdr) src version;
-
-      buildInputs = [ vdr ];
-      preConfigure = "cd PLUGINS/src/${name}";
-      installFlags = [ "DESTDIR=$(out)" ];
-      meta = {
-        homepage = "https://git.tvdr.de/?p=vdr.git";
-      };
-    };
-in
-{
-
-  epgsearch = callPackage ./epgsearch { };
-
-  markad = callPackage ./markad { };
-
-  nopacity = callPackage ./nopacity { };
-
-  softhddevice = callPackage ./softhddevice { };
-
-  streamdev = callPackage ./streamdev { };
-
-  xineliboutput = callPackage ./xineliboutput { };
-
-  skincurses = (mkPlugin "skincurses").overrideAttrs (oldAttr: {
-    buildInputs = oldAttr.buildInputs ++ [ ncurses ];
-  });
-
-  vnsiserver = stdenv.mkDerivation rec {
-    pname = "vdr-vnsiserver";
-    version = "1.8.4";
-
-    buildInputs = [ vdr ];
-
-    installFlags = [ "DESTDIR=$(out)" ];
-
-    src = fetchFromGitHub {
-      repo = "vdr-plugin-vnsiserver";
-      owner = "vdr-projects";
-      rev = version;
-      sha256 = "sha256-EFPY1Pt79reL05Tdu14HYE9E+CnT9mdUYifGzTsNpMA=";
-    };
-
-    meta = {
-      inherit (src.meta) homepage;
-      description = "VDR plugin to handle KODI clients";
-      maintainers = [ lib.maintainers.ck3d ];
-      license = lib.licenses.gpl2;
-      inherit (vdr.meta) platforms;
-    };
-
-  };
-
-  text2skin = stdenv.mkDerivation rec {
-    pname = "vdr-text2skin";
-    version = "1.3.4-20170702";
-
-    src = fetchFromGitHub {
-      repo = "vdr-plugin-text2skin";
-      owner = "vdr-projects";
-      rev = "8f7954da2488ced734c30e7c2704b92a44e6e1ad";
-      sha256 = "19hkwmaw6nwak38bv6cm2vcjjkf4w5yjyxb98qq6zfjjh5wq54aa";
-    };
-
-    buildInputs = [
-      vdr
-      graphicsmagick
-    ];
-
-    buildFlags = [
-      "DESTDIR=$(out)"
-      "IMAGELIB=graphicsmagic"
-      "VDRDIR=${vdr.dev}/include/vdr"
-      "LOCALEDIR=$(DESTDIR)/share/locale"
-      "LIBDIR=$(DESTDIR)/lib/vdr"
-    ];
-
-    preBuild = ''
-      mkdir -p $out/lib/vdr
-    '';
-
-    dontInstall = true;
-
-    meta = {
-      inherit (src.meta) homepage;
-      description = "VDR Text2Skin Plugin";
-      maintainers = [ lib.maintainers.ck3d ];
-      license = lib.licenses.gpl2;
-      inherit (vdr.meta) platforms;
-    };
-  };
-
-  fritzbox = stdenv.mkDerivation rec {
-    pname = "vdr-fritzbox";
-    version = "1.5.8";
-
-    src = fetchFromGitHub {
-      owner = "jowi24";
-      repo = "vdr-fritz";
-      rev = version;
-      hash = "sha256-o+wJJCAOTg6pPScZ0iIiEWZyT2/++pLtuOppNeaXzmQ=";
-      fetchSubmodules = true;
-    };
-
-    buildInputs = [
-      vdr
-      boost
-      libgcrypt
-    ];
-
-    installFlags = [ "DESTDIR=$(out)" ];
-
-    meta = {
-      inherit (src.meta) homepage;
-      description = "Plugin for VDR to access AVMs Fritz Box routers";
-      maintainers = [ lib.maintainers.ck3d ];
-      license = lib.licenses.gpl2;
-      inherit (vdr.meta) platforms;
-    };
-  };
-}
-// (lib.genAttrs [
-  "epgtableid0"
-  "hello"
-  "osddemo"
-  "pictures"
-  "servicedemo"
-  "status"
-  "svdrpdemo"
-] mkPlugin)
diff --git a/pkgs/applications/video/vdr/softhddevice/default.nix b/pkgs/applications/video/vdr/softhddevice/default.nix
deleted file mode 100644
index 47332670d014..000000000000
--- a/pkgs/applications/video/vdr/softhddevice/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  vdr,
-  alsa-lib,
-  fetchFromGitHub,
-  libxcb-wm,
-  xorg-server,
-  ffmpeg,
-  libva,
-  libvdpau,
-  libx11,
-  libxcb,
-  libGL,
-  libGLU,
-}:
-stdenv.mkDerivation rec {
-  pname = "vdr-softhddevice";
-  version = "2.5.0";
-
-  src = fetchFromGitHub {
-    owner = "ua0lnj";
-    repo = "vdr-plugin-softhddevice";
-    sha256 = "sha256-vicHneEZZHTraffUek77QDZdv/xZGzN102nbr1Bkfzo=";
-    rev = "v${version}";
-  };
-
-  buildInputs = [
-    vdr
-    libxcb-wm
-    ffmpeg
-    alsa-lib
-    libva
-    libvdpau
-    libxcb
-    libx11
-    libGL
-    libGLU
-  ];
-
-  makeFlags = [ "DESTDIR=$(out)" ];
-
-  postPatch = ''
-    substituteInPlace softhddev.c \
-      --replace "LOCALBASE \"/bin/X\"" "\"${xorg-server}/bin/X\""
-  '';
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "VDR SoftHDDevice Plug-in";
-    maintainers = [ lib.maintainers.ck3d ];
-    license = lib.licenses.gpl2;
-    inherit (vdr.meta) platforms;
-  };
-
-}
diff --git a/pkgs/applications/video/vdr/streamdev/default.nix b/pkgs/applications/video/vdr/streamdev/default.nix
deleted file mode 100644
index e4bca26143bb..000000000000
--- a/pkgs/applications/video/vdr/streamdev/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  vdr,
-}:
-stdenv.mkDerivation rec {
-  pname = "vdr-streamdev";
-  version = "0.6.5";
-
-  src = fetchFromGitHub {
-    owner = "vdr-projects";
-    repo = "vdr-plugin-streamdev";
-    rev = version;
-    sha256 = "sha256-l+0JHjzuCx/UDbrDz+PSarG6IIwlUcPTgXUDypM4tds=";
-  };
-
-  # configure don't accept argument --prefix
-  dontAddPrefix = true;
-
-  makeFlags = [
-    "DESTDIR=$(out)"
-    "LIBDIR=/lib/vdr"
-    "LOCDIR=/share/locale"
-  ];
-
-  enableParallelBuilding = true;
-
-  buildInputs = [
-    vdr
-  ];
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "This PlugIn is a VDR implementation of the VTP (Video Transfer Protocol) Version 0.0.3 (see file PROTOCOL) and a basic HTTP Streaming Protocol";
-    maintainers = [ lib.maintainers.ck3d ];
-    license = lib.licenses.gpl2;
-    inherit (vdr.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
deleted file mode 100644
index 65ee991e2b2f..000000000000
--- a/pkgs/applications/video/vdr/xineliboutput/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  vdr,
-  libcap,
-  libvdpau,
-  xine-lib,
-  libjpeg,
-  libextractor,
-  libglvnd,
-  libGLU,
-  libx11,
-  libxext,
-  libxrender,
-  libxrandr,
-  ffmpeg,
-  avahi,
-  wayland,
-  makeWrapper,
-  dbus-glib,
-}:
-let
-  makeXinePluginPath = l: lib.concatStringsSep ":" (map (p: "${p}/lib/xine/plugins") l);
-
-  self = stdenv.mkDerivation rec {
-    pname = "vdr-xineliboutput";
-    version = "2.3.0";
-
-    src = fetchurl {
-      url = "mirror://sourceforge/project/xineliboutput/xineliboutput/${pname}-${version}/${pname}-${version}.tgz";
-      sha256 = "sha256-GnTaGaIbBufZP2npa9mAbrO1ccMf1RzhbvjrWhKBTjg=";
-    };
-
-    postPatch = ''
-      # pkg-config is called with opengl, which do not contain needed glx symbols
-      substituteInPlace configure \
-        --replace "X11  opengl" "X11  gl"
-    '';
-
-    # configure don't accept argument --prefix
-    dontAddPrefix = true;
-
-    postConfigure = ''
-      sed -i config.mak \
-        -e 's,XINEPLUGINDIR=/[^/]*/[^/]*/[^/]*/,XINEPLUGINDIR=/,'
-    '';
-
-    makeFlags = [ "DESTDIR=$(out)" ];
-
-    postFixup = ''
-      for f in $out/bin/*; do
-        wrapProgram $f \
-          --prefix XINE_PLUGIN_PATH ":" "${
-            makeXinePluginPath [
-              "$out"
-              xine-lib
-            ]
-          }"
-      done
-    '';
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    buildInputs = [
-      dbus-glib
-      ffmpeg
-      libcap
-      libextractor
-      libjpeg
-      libglvnd
-      libGLU
-      libvdpau
-      libxext
-      libxrandr
-      libxrender
-      libx11
-      vdr
-      xine-lib
-      avahi
-      wayland
-    ];
-
-    passthru.requiredXinePlugins = [
-      xine-lib
-      self
-    ];
-
-    meta = {
-      homepage = "https://sourceforge.net/projects/xineliboutput/";
-      description = "Xine-lib based software output device for VDR";
-      maintainers = [ lib.maintainers.ck3d ];
-      license = lib.licenses.gpl2;
-      inherit (vdr.meta) platforms;
-    };
-  };
-in
-self
diff --git a/pkgs/by-name/vd/vdr/epgsearch/default.nix b/pkgs/by-name/vd/vdr/epgsearch/default.nix
new file mode 100644
index 000000000000..33f029bdba3d
--- /dev/null
+++ b/pkgs/by-name/vd/vdr/epgsearch/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  vdr,
+  util-linux,
+  groff,
+  perl,
+  pcre2,
+}:
+stdenv.mkDerivation rec {
+  pname = "vdr-epgsearch";
+  version = "2.4.6";
+
+  src = fetchFromGitHub {
+    repo = "vdr-plugin-epgsearch";
+    owner = "vdr-projects";
+    sha256 = "sha256-+csxlLBSIKiYIjgEPj0IUP8wZX9zuOM26cgA99uZ3EA=";
+    rev = "v${version}";
+  };
+
+  postPatch = ''
+    for f in *.sh; do
+      patchShebangs "$f"
+    done
+  '';
+
+  nativeBuildInputs = [
+    perl # for pod2man and pos2html
+    util-linux
+    groff
+  ];
+
+  buildInputs = [
+    vdr
+    pcre2
+  ];
+
+  buildFlags = [
+    "SENDMAIL="
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Searchtimer and replacement of the VDR program menu";
+    mainProgram = "createcats";
+    maintainers = [ lib.maintainers.ck3d ];
+    license = lib.licenses.gpl2;
+    inherit (vdr.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/vd/vdr/markad/default.nix b/pkgs/by-name/vd/vdr/markad/default.nix
new file mode 100644
index 000000000000..81d5c599957b
--- /dev/null
+++ b/pkgs/by-name/vd/vdr/markad/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  vdr,
+  fetchFromGitHub,
+  ffmpeg,
+}:
+stdenv.mkDerivation rec {
+  pname = "vdr-markad";
+  version = "4.2.22";
+
+  src = fetchFromGitHub {
+    repo = "vdr-plugin-markad";
+    owner = "kfb77";
+    hash = "sha256-Sp9saT/w3QwLEz9mo4kMUrXMXc5S/DOxm4nN1FPEgtk=";
+    tag = "V${version}";
+  };
+
+  buildInputs = [
+    vdr
+    ffmpeg
+  ];
+
+  postPatch = ''
+    substituteInPlace command/Makefile --replace '/usr' ""
+
+    substituteInPlace plugin/markad.cpp \
+      --replace "/usr/bin" "$out/bin" \
+      --replace "/var/lib/markad" "$out/var/lib/markad"
+
+    substituteInPlace command/markad-standalone.cpp \
+      --replace "/var/lib/markad" "$out/var/lib/markad"
+  '';
+
+  buildFlags = [
+    "DESTDIR=$(out)"
+    "VDRDIR=${vdr.dev}/lib/pkgconfig"
+  ];
+
+  installFlags = buildFlags;
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Plugin for VDR that marks advertisements";
+    mainProgram = "markad";
+    maintainers = [ lib.maintainers.ck3d ];
+    inherit (vdr.meta) platforms license;
+  };
+}
diff --git a/pkgs/by-name/vd/vdr/nopacity/default.nix b/pkgs/by-name/vd/vdr/nopacity/default.nix
new file mode 100644
index 000000000000..42277dca5f75
--- /dev/null
+++ b/pkgs/by-name/vd/vdr/nopacity/default.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  vdr,
+  graphicsmagick,
+}:
+stdenv.mkDerivation rec {
+  pname = "vdr-skin-nopacity";
+  version = "1.1.20";
+
+  src = fetchFromGitLab {
+    repo = "SkinNopacity";
+    owner = "kamel5";
+    hash = "sha256-50oCb9xixPQEwv3Ni1UUmmWVzky/MTvZaqSUczhsHWc=";
+    tag = version;
+  };
+
+  buildInputs = [
+    vdr
+    graphicsmagick
+  ];
+
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Highly customizable native true color skin for the Video Disc Recorder";
+    maintainers = [ lib.maintainers.ck3d ];
+    license = lib.licenses.gpl2;
+    inherit (vdr.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/vd/vdr/package.nix b/pkgs/by-name/vd/vdr/package.nix
new file mode 100644
index 000000000000..48a060ff41b6
--- /dev/null
+++ b/pkgs/by-name/vd/vdr/package.nix
@@ -0,0 +1,89 @@
+{
+  stdenv,
+  fetchgit,
+  fontconfig,
+  libjpeg,
+  libcap,
+  freetype,
+  fribidi,
+  pkg-config,
+  gettext,
+  systemd,
+  perl,
+  lib,
+  enableSystemd ? true,
+  enableBidi ? true,
+}:
+stdenv.mkDerivation rec {
+
+  pname = "vdr";
+  version = "2.8.4";
+
+  src = fetchgit {
+    url = "git://git.tvdr.de/vdr.git";
+    rev = version;
+    hash = "sha256-gS+h6uJsPVGE/bmmKRfy9HFqQCRf3vYSpOOI7wOCuQg=";
+  };
+
+  enableParallelBuilding = true;
+
+  postPatch = "substituteInPlace Makefile --replace libsystemd-daemon libsystemd";
+
+  buildInputs = [
+    fontconfig
+    libjpeg
+    libcap
+    freetype
+    perl
+  ]
+  ++ lib.optional enableSystemd systemd
+  ++ lib.optional enableBidi fribidi;
+
+  buildFlags = [
+    "vdr"
+    "i18n"
+  ]
+  ++ lib.optional enableSystemd "SDNOTIFY=1"
+  ++ lib.optional enableBidi "BIDI=1";
+
+  nativeBuildInputs = [ perl ];
+
+  # plugins uses the same build environment as vdr
+  propagatedNativeBuildInputs = [
+    pkg-config
+    gettext
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX=" # needs to be empty, otherwise plugins try to install at same prefix
+  ];
+
+  installTargets = [
+    "install-pc"
+    "install-bin"
+    "install-doc"
+    "install-i18n"
+    "install-includes"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/vdr # only needed if vdr is started without any plugin
+    mkdir -p $out/share/vdr/conf
+    cp *.conf $out/share/vdr/conf
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  meta = {
+    homepage = "https://www.tvdr.de/";
+    description = "Video Disc Recorder";
+    maintainers = [ lib.maintainers.ck3d ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/by-name/vd/vdr/plugins.nix b/pkgs/by-name/vd/vdr/plugins.nix
new file mode 100644
index 000000000000..12f59e05d2ea
--- /dev/null
+++ b/pkgs/by-name/vd/vdr/plugins.nix
@@ -0,0 +1,146 @@
+{
+  lib,
+  stdenv,
+  vdr,
+  fetchFromGitHub,
+  graphicsmagick,
+  boost,
+  libgcrypt,
+  ncurses,
+  callPackage,
+}:
+let
+  mkPlugin =
+    name:
+    stdenv.mkDerivation {
+      pname = name;
+      inherit (vdr) src version;
+
+      buildInputs = [ vdr ];
+      preConfigure = "cd PLUGINS/src/${name}";
+      installFlags = [ "DESTDIR=$(out)" ];
+      meta = {
+        homepage = "https://git.tvdr.de/?p=vdr.git";
+      };
+    };
+in
+{
+
+  epgsearch = callPackage ./epgsearch { };
+
+  markad = callPackage ./markad { };
+
+  nopacity = callPackage ./nopacity { };
+
+  softhddevice = callPackage ./softhddevice { };
+
+  streamdev = callPackage ./streamdev { };
+
+  xineliboutput = callPackage ./xineliboutput { };
+
+  skincurses = (mkPlugin "skincurses").overrideAttrs (oldAttr: {
+    buildInputs = oldAttr.buildInputs ++ [ ncurses ];
+  });
+
+  vnsiserver = stdenv.mkDerivation rec {
+    pname = "vdr-vnsiserver";
+    version = "1.8.4";
+
+    buildInputs = [ vdr ];
+
+    installFlags = [ "DESTDIR=$(out)" ];
+
+    src = fetchFromGitHub {
+      repo = "vdr-plugin-vnsiserver";
+      owner = "vdr-projects";
+      rev = version;
+      sha256 = "sha256-EFPY1Pt79reL05Tdu14HYE9E+CnT9mdUYifGzTsNpMA=";
+    };
+
+    meta = {
+      inherit (src.meta) homepage;
+      description = "VDR plugin to handle KODI clients";
+      maintainers = [ lib.maintainers.ck3d ];
+      license = lib.licenses.gpl2;
+      inherit (vdr.meta) platforms;
+    };
+
+  };
+
+  text2skin = stdenv.mkDerivation rec {
+    pname = "vdr-text2skin";
+    version = "1.3.4-20170702";
+
+    src = fetchFromGitHub {
+      repo = "vdr-plugin-text2skin";
+      owner = "vdr-projects";
+      rev = "8f7954da2488ced734c30e7c2704b92a44e6e1ad";
+      sha256 = "19hkwmaw6nwak38bv6cm2vcjjkf4w5yjyxb98qq6zfjjh5wq54aa";
+    };
+
+    buildInputs = [
+      vdr
+      graphicsmagick
+    ];
+
+    buildFlags = [
+      "DESTDIR=$(out)"
+      "IMAGELIB=graphicsmagic"
+      "VDRDIR=${vdr.dev}/include/vdr"
+      "LOCALEDIR=$(DESTDIR)/share/locale"
+      "LIBDIR=$(DESTDIR)/lib/vdr"
+    ];
+
+    preBuild = ''
+      mkdir -p $out/lib/vdr
+    '';
+
+    dontInstall = true;
+
+    meta = {
+      inherit (src.meta) homepage;
+      description = "VDR Text2Skin Plugin";
+      maintainers = [ lib.maintainers.ck3d ];
+      license = lib.licenses.gpl2;
+      inherit (vdr.meta) platforms;
+    };
+  };
+
+  fritzbox = stdenv.mkDerivation rec {
+    pname = "vdr-fritzbox";
+    version = "1.5.8";
+
+    src = fetchFromGitHub {
+      owner = "jowi24";
+      repo = "vdr-fritz";
+      rev = version;
+      hash = "sha256-o+wJJCAOTg6pPScZ0iIiEWZyT2/++pLtuOppNeaXzmQ=";
+      fetchSubmodules = true;
+    };
+
+    buildInputs = [
+      vdr
+      boost
+      libgcrypt
+    ];
+
+    installFlags = [ "DESTDIR=$(out)" ];
+
+    meta = {
+      inherit (src.meta) homepage;
+      description = "Plugin for VDR to access AVMs Fritz Box routers";
+      maintainers = [ lib.maintainers.ck3d ];
+      license = lib.licenses.gpl2;
+      inherit (vdr.meta) platforms;
+    };
+  };
+}
+// (lib.genAttrs [
+  "epgtableid0"
+  "hello"
+  "osddemo"
+  "pictures"
+  "servicedemo"
+  "status"
+  "svdrpdemo"
+] mkPlugin)
diff --git a/pkgs/by-name/vd/vdr/softhddevice/default.nix b/pkgs/by-name/vd/vdr/softhddevice/default.nix
new file mode 100644
index 000000000000..47332670d014
--- /dev/null
+++ b/pkgs/by-name/vd/vdr/softhddevice/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  vdr,
+  alsa-lib,
+  fetchFromGitHub,
+  libxcb-wm,
+  xorg-server,
+  ffmpeg,
+  libva,
+  libvdpau,
+  libx11,
+  libxcb,
+  libGL,
+  libGLU,
+}:
+stdenv.mkDerivation rec {
+  pname = "vdr-softhddevice";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "ua0lnj";
+    repo = "vdr-plugin-softhddevice";
+    sha256 = "sha256-vicHneEZZHTraffUek77QDZdv/xZGzN102nbr1Bkfzo=";
+    rev = "v${version}";
+  };
+
+  buildInputs = [
+    vdr
+    libxcb-wm
+    ffmpeg
+    alsa-lib
+    libva
+    libvdpau
+    libxcb
+    libx11
+    libGL
+    libGLU
+  ];
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  postPatch = ''
+    substituteInPlace softhddev.c \
+      --replace "LOCALBASE \"/bin/X\"" "\"${xorg-server}/bin/X\""
+  '';
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "VDR SoftHDDevice Plug-in";
+    maintainers = [ lib.maintainers.ck3d ];
+    license = lib.licenses.gpl2;
+    inherit (vdr.meta) platforms;
+  };
+
+}
diff --git a/pkgs/by-name/vd/vdr/streamdev/default.nix b/pkgs/by-name/vd/vdr/streamdev/default.nix
new file mode 100644
index 000000000000..e4bca26143bb
--- /dev/null
+++ b/pkgs/by-name/vd/vdr/streamdev/default.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  vdr,
+}:
+stdenv.mkDerivation rec {
+  pname = "vdr-streamdev";
+  version = "0.6.5";
+
+  src = fetchFromGitHub {
+    owner = "vdr-projects";
+    repo = "vdr-plugin-streamdev";
+    rev = version;
+    sha256 = "sha256-l+0JHjzuCx/UDbrDz+PSarG6IIwlUcPTgXUDypM4tds=";
+  };
+
+  # configure don't accept argument --prefix
+  dontAddPrefix = true;
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "LIBDIR=/lib/vdr"
+    "LOCDIR=/share/locale"
+  ];
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    vdr
+  ];
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "This PlugIn is a VDR implementation of the VTP (Video Transfer Protocol) Version 0.0.3 (see file PROTOCOL) and a basic HTTP Streaming Protocol";
+    maintainers = [ lib.maintainers.ck3d ];
+    license = lib.licenses.gpl2;
+    inherit (vdr.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/vd/vdr/xineliboutput/default.nix b/pkgs/by-name/vd/vdr/xineliboutput/default.nix
new file mode 100644
index 000000000000..65ee991e2b2f
--- /dev/null
+++ b/pkgs/by-name/vd/vdr/xineliboutput/default.nix
@@ -0,0 +1,98 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  vdr,
+  libcap,
+  libvdpau,
+  xine-lib,
+  libjpeg,
+  libextractor,
+  libglvnd,
+  libGLU,
+  libx11,
+  libxext,
+  libxrender,
+  libxrandr,
+  ffmpeg,
+  avahi,
+  wayland,
+  makeWrapper,
+  dbus-glib,
+}:
+let
+  makeXinePluginPath = l: lib.concatStringsSep ":" (map (p: "${p}/lib/xine/plugins") l);
+
+  self = stdenv.mkDerivation rec {
+    pname = "vdr-xineliboutput";
+    version = "2.3.0";
+
+    src = fetchurl {
+      url = "mirror://sourceforge/project/xineliboutput/xineliboutput/${pname}-${version}/${pname}-${version}.tgz";
+      sha256 = "sha256-GnTaGaIbBufZP2npa9mAbrO1ccMf1RzhbvjrWhKBTjg=";
+    };
+
+    postPatch = ''
+      # pkg-config is called with opengl, which do not contain needed glx symbols
+      substituteInPlace configure \
+        --replace "X11  opengl" "X11  gl"
+    '';
+
+    # configure don't accept argument --prefix
+    dontAddPrefix = true;
+
+    postConfigure = ''
+      sed -i config.mak \
+        -e 's,XINEPLUGINDIR=/[^/]*/[^/]*/[^/]*/,XINEPLUGINDIR=/,'
+    '';
+
+    makeFlags = [ "DESTDIR=$(out)" ];
+
+    postFixup = ''
+      for f in $out/bin/*; do
+        wrapProgram $f \
+          --prefix XINE_PLUGIN_PATH ":" "${
+            makeXinePluginPath [
+              "$out"
+              xine-lib
+            ]
+          }"
+      done
+    '';
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    buildInputs = [
+      dbus-glib
+      ffmpeg
+      libcap
+      libextractor
+      libjpeg
+      libglvnd
+      libGLU
+      libvdpau
+      libxext
+      libxrandr
+      libxrender
+      libx11
+      vdr
+      xine-lib
+      avahi
+      wayland
+    ];
+
+    passthru.requiredXinePlugins = [
+      xine-lib
+      self
+    ];
+
+    meta = {
+      homepage = "https://sourceforge.net/projects/xineliboutput/";
+      description = "Xine-lib based software output device for VDR";
+      maintainers = [ lib.maintainers.ck3d ];
+      license = lib.licenses.gpl2;
+      inherit (vdr.meta) platforms;
+    };
+  };
+in
+self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 004ebed33d9d..6efba7d078f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10252,8 +10252,7 @@ with pkgs;
         done
       '';
 
-  vdr = callPackage ../applications/video/vdr { };
-  vdrPlugins = recurseIntoAttrs (callPackage ../applications/video/vdr/plugins.nix { });
+  vdrPlugins = recurseIntoAttrs (callPackage ../by-name/vd/vdr/plugins.nix { });
   compressDrv = callPackage ../build-support/compress-drv { };
 
   compressDrvWeb = callPackage ../build-support/compress-drv/web.nix { };
