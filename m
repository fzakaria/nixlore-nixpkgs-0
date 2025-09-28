From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: migrate callPackage to by-name
Date: Sun, 28 Sep 2025 01:27:08 +0000
Message-ID: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
In-Reply-To: <446807@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807/commits/e9bd3931c33fd5d50333bea4764137c10bc458a0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix     | 162 ---------
 pkgs/applications/misc/lutris/fhsenv.nix      | 323 ------------------
 .../networking/syncplay/default.nix           |  61 ----
 .../syncplay/trusted_certificates.patch       |  12 -
 .../i3/kitti3-fix-build-system.patch          |  21 --
 .../window-managers/i3/kitti3.nix             |  62 ----
 .../fo/fortran-language-server/package.nix    |  31 ++
 .../ki/kitti3/kitti3-fix-build-system.patch   |  21 ++
 pkgs/by-name/ki/kitti3/package.nix            |  60 ++++
 pkgs/by-name/lu/lutris-free/package.nix       |   7 +
 pkgs/by-name/lu/lutris-unwrapped/package.nix  | 143 ++++++++
 pkgs/by-name/lu/lutris/package.nix            | 323 ++++++++++++++++++
 pkgs/by-name/mi/minijail-tools/package.nix    |  47 +++
 pkgs/by-name/mt/mtprotoproxy/package.nix      |  40 +++
 pkgs/by-name/ni/nix-visualize/package.nix     |  45 +++
 pkgs/by-name/nx/nxdomain/package.nix          |  37 ++
 pkgs/by-name/rs/rshell/package.nix            |  28 ++
 pkgs/by-name/sc/scfbuild/package.nix          |  45 +++
 pkgs/by-name/sp/spf-engine/package.nix        |  40 +++
 pkgs/by-name/st/steamback/package.nix         |  61 ++++
 pkgs/by-name/sy/syncplay-nogui/package.nix    |   7 +
 pkgs/by-name/sy/syncplay/package.nix          |  58 ++++
 .../sy/syncplay/trusted_certificates.patch    |  12 +
 pkgs/development/embedded/rshell/default.nix  |  30 --
 .../fortran-language-server/default.nix       |  27 --
 pkgs/servers/mail/spf-engine/default.nix      |  43 ---
 pkgs/servers/mtprotoproxy/default.nix         |  43 ---
 pkgs/tools/games/steamback/default.nix        |  73 ----
 pkgs/tools/misc/scfbuild/default.nix          |  49 ---
 pkgs/tools/networking/nxdomain/default.nix    |  37 --
 .../nix-visualize/default.nix                 |  50 ---
 pkgs/tools/system/minijail/tools.nix          |  47 ---
 pkgs/top-level/all-packages.nix               |  34 --
 33 files changed, 1005 insertions(+), 1074 deletions(-)
 delete mode 100644 pkgs/applications/misc/lutris/default.nix
 delete mode 100644 pkgs/applications/misc/lutris/fhsenv.nix
 delete mode 100644 pkgs/applications/networking/syncplay/default.nix
 delete mode 100644 pkgs/applications/networking/syncplay/trusted_certificates.patch
 delete mode 100644 pkgs/applications/window-managers/i3/kitti3-fix-build-system.patch
 delete mode 100644 pkgs/applications/window-managers/i3/kitti3.nix
 create mode 100644 pkgs/by-name/fo/fortran-language-server/package.nix
 create mode 100644 pkgs/by-name/ki/kitti3/kitti3-fix-build-system.patch
 create mode 100644 pkgs/by-name/ki/kitti3/package.nix
 create mode 100644 pkgs/by-name/lu/lutris-free/package.nix
 create mode 100644 pkgs/by-name/lu/lutris-unwrapped/package.nix
 create mode 100644 pkgs/by-name/lu/lutris/package.nix
 create mode 100644 pkgs/by-name/mi/minijail-tools/package.nix
 create mode 100644 pkgs/by-name/mt/mtprotoproxy/package.nix
 create mode 100644 pkgs/by-name/ni/nix-visualize/package.nix
 create mode 100644 pkgs/by-name/nx/nxdomain/package.nix
 create mode 100644 pkgs/by-name/rs/rshell/package.nix
 create mode 100644 pkgs/by-name/sc/scfbuild/package.nix
 create mode 100644 pkgs/by-name/sp/spf-engine/package.nix
 create mode 100644 pkgs/by-name/st/steamback/package.nix
 create mode 100644 pkgs/by-name/sy/syncplay-nogui/package.nix
 create mode 100644 pkgs/by-name/sy/syncplay/package.nix
 create mode 100644 pkgs/by-name/sy/syncplay/trusted_certificates.patch
 delete mode 100644 pkgs/development/embedded/rshell/default.nix
 delete mode 100644 pkgs/development/tools/language-servers/fortran-language-server/default.nix
 delete mode 100644 pkgs/servers/mail/spf-engine/default.nix
 delete mode 100644 pkgs/servers/mtprotoproxy/default.nix
 delete mode 100644 pkgs/tools/games/steamback/default.nix
 delete mode 100644 pkgs/tools/misc/scfbuild/default.nix
 delete mode 100644 pkgs/tools/networking/nxdomain/default.nix
 delete mode 100644 pkgs/tools/package-management/nix-visualize/default.nix
 delete mode 100644 pkgs/tools/system/minijail/tools.nix

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
deleted file mode 100644
index f91c0fc58be1..000000000000
--- a/pkgs/applications/misc/lutris/default.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{
-  buildPythonApplication,
-  lib,
-  fetchFromGitHub,
-
-  # build inputs
-  atk,
-  file,
-  glib,
-  gdk-pixbuf,
-  glib-networking,
-  gnome-desktop,
-  gobject-introspection,
-  gst_all_1,
-  gtk3,
-  libnotify,
-  pango,
-  webkitgtk_4_1,
-  wrapGAppsHook3,
-  meson,
-  ninja,
-
-  # check inputs
-  xvfb-run,
-  nose2,
-  flake8,
-
-  # python dependencies
-  certifi,
-  dbus-python,
-  distro,
-  evdev,
-  lxml,
-  pillow,
-  pygobject3,
-  pypresence,
-  pyyaml,
-  requests,
-  protobuf,
-  moddb,
-
-  # commands that lutris needs
-  xrandr,
-  pciutils,
-  psmisc,
-  mesa-demos,
-  vulkan-tools,
-  pulseaudio,
-  p7zip,
-  xgamma,
-  gettext,
-  libstrangle,
-  fluidsynth,
-  xorgserver,
-  xorg,
-  util-linux,
-  pkg-config,
-  desktop-file-utils,
-  appstream-glib,
-}:
-
-let
-  # See lutris/util/linux.py
-  requiredTools = [
-    xrandr
-    pciutils
-    psmisc
-    mesa-demos
-    vulkan-tools
-    pulseaudio
-    p7zip
-    xgamma
-    libstrangle
-    fluidsynth
-    xorgserver
-    xorg.setxkbmap
-    xorg.xkbcomp
-    # bypass mount suid wrapper which does not work in fhsenv
-    util-linux
-  ];
-in
-buildPythonApplication rec {
-  pname = "lutris-unwrapped";
-  version = "0.5.19";
-
-  src = fetchFromGitHub {
-    owner = "lutris";
-    repo = "lutris";
-    rev = "v${version}";
-    hash = "sha256-CAXKnx5+60MITRM8enkYgFl5ZKM6HCXhCYNyG7kHhuQ=";
-  };
-
-  format = "other";
-
-  nativeBuildInputs = [
-    appstream-glib
-    desktop-file-utils
-    gettext
-    glib
-    gobject-introspection
-    meson
-    ninja
-    wrapGAppsHook3
-    pkg-config
-  ];
-  buildInputs = [
-    atk
-    gdk-pixbuf
-    glib-networking
-    gnome-desktop
-    gtk3
-    libnotify
-    pango
-    webkitgtk_4_1
-  ]
-  ++ (with gst_all_1; [
-    gst-libav
-    gst-plugins-bad
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
-    gstreamer
-  ]);
-
-  # See `install_requires` in https://github.com/lutris/lutris/blob/master/setup.py
-  propagatedBuildInputs = [
-    certifi
-    dbus-python
-    distro
-    evdev
-    lxml
-    pillow
-    pygobject3
-    pypresence
-    pyyaml
-    requests
-    protobuf
-    moddb
-  ];
-
-  postPatch = ''
-    substituteInPlace lutris/util/magic.py \
-      --replace '"libmagic.so.1"' "'${lib.getLib file}/lib/libmagic.so.1'"
-  '';
-
-  # avoid double wrapping
-  dontWrapGApps = true;
-  makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath requiredTools}"
-    "--prefix APPIMAGE_EXTRACT_AND_RUN : 1"
-    "\${gappsWrapperArgs[@]}"
-  ];
-
-  meta = {
-    homepage = "https://lutris.net";
-    description = "Open Source gaming platform for GNU/Linux";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ rapiteanu ];
-    platforms = lib.platforms.linux;
-    mainProgram = "lutris";
-  };
-}
diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
deleted file mode 100644
index 28035da8dce6..000000000000
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ /dev/null
@@ -1,323 +0,0 @@
-{
-  lib,
-  buildFHSEnv,
-  lutris-unwrapped,
-  extraPkgs ? pkgs: [ ],
-  extraLibraries ? pkgs: [ ],
-  steamSupport ? true,
-}:
-
-let
-
-  qt5Deps =
-    pkgs: with pkgs.qt5; [
-      qtbase
-      qtmultimedia
-    ];
-  qt6Deps = pkgs: with pkgs.qt6; [ qtbase ];
-  gnomeDeps =
-    pkgs: with pkgs; [
-      zenity
-      gtksourceview
-      gnome-desktop
-      libgnome-keyring
-      webkitgtk_4_1
-      adwaita-icon-theme
-    ];
-  xorgDeps =
-    pkgs: with pkgs.xorg; [
-      libX11
-      libXrender
-      libXrandr
-      libxcb
-      libXmu
-      libpthreadstubs
-      libXext
-      libXdmcp
-      libXxf86vm
-      libXinerama
-      libSM
-      libXv
-      libXaw
-      libXi
-      libXcursor
-      libXcomposite
-      libXfixes
-      libXtst
-      libXScrnSaver
-      libICE
-      libXt
-    ];
-  gstreamerDeps =
-    pkgs: with pkgs.gst_all_1; [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-ugly
-      gst-plugins-bad
-      gst-libav
-    ];
-
-in
-buildFHSEnv {
-  pname = "lutris";
-  inherit (lutris-unwrapped) version;
-
-  runScript = "lutris";
-
-  # Many native and WINE games need 32bit
-  multiArch = true;
-
-  targetPkgs =
-    pkgs:
-    with pkgs;
-    [
-      lutris-unwrapped
-
-      # Appimages
-      fuse
-
-      # Adventure Game Studio
-      allegro
-
-      # Battle.net
-      jansson
-
-      # Curl
-      libnghttp2
-
-      # Desmume
-      lua
-      agg
-      soundtouch
-      openal
-      desktop-file-utils
-      atk
-
-      # DGen // TODO: libarchive is broken
-
-      # Dolphin
-      bluez
-      ffmpeg_6
-      gettext
-      portaudio
-      miniupnpc
-      mbedtls
-      lzo
-      sfml
-      gsm
-      wavpack
-      orc
-      nettle
-      gmp
-      pcre
-      vulkan-loader
-      zstd
-
-      # DOSBox
-      SDL_net
-      SDL_sound
-
-      # GOG
-      glib-networking
-
-      # Higan // TODO: "higan is not available for the x86_64 architecture"
-
-      # Libretro
-      fluidsynth
-      hidapi
-      libgbm
-      libdrm
-
-      # MAME
-      fontconfig
-      SDL2_ttf
-
-      # Mednafen
-      libglut
-      mesa_glu
-
-      # MESS
-      expat
-
-      # Minecraft
-      nss
-
-      # Mupen64Plus
-      boost
-      dash
-
-      # Overwatch 2
-      libunwind
-
-      # PPSSPP
-      glew
-      snappy
-
-      # Redream // "redream is not available for the x86_64 architecture"
-
-      # RPCS3
-      llvm
-      e2fsprogs
-      libgpg-error
-
-      # ScummVM
-      nasm
-      sndio
-
-      # ResidualVM is now merged with ScummVM and therefore does not exist anymore
-      flac
-
-      # Snes9x
-      libepoxy
-      minizip
-
-      # Vice
-      bison
-      flex
-
-      # WINE
-      xorg.xrandr
-      perl
-      which
-      p7zip
-      gnused
-      gnugrep
-      psmisc
-      opencl-headers
-
-      # ZDOOM
-      soundfont-fluid
-      bzip2
-      game-music-emu
-    ]
-    ++ qt5Deps pkgs
-    ++ qt6Deps pkgs
-    ++ gnomeDeps pkgs
-    ++ lib.optional steamSupport pkgs.steam
-    ++ extraPkgs pkgs;
-
-  multiPkgs =
-    pkgs:
-    with pkgs;
-    [
-      # Common
-      libsndfile
-      libtheora
-      libogg
-      libvorbis
-      libopus
-      libGLU
-      libpcap
-      libpulseaudio
-      libao
-      libevdev
-      udev
-      libgcrypt
-      libxml2
-      libusb1
-      libpng
-      libmpeg2
-      libv4l
-      libjpeg
-      libxkbcommon
-      libass
-      libcdio
-      libjack2
-      libsamplerate
-      libzip
-      libmad
-      libaio
-      libcap
-      libtiff
-      libva
-      libgphoto2
-      libxslt
-      libsndfile
-      giflib
-      zlib
-      glib
-      alsa-lib
-      zziplib
-      bash
-      dbus
-      keyutils
-      zip
-      cabextract
-      freetype
-      unzip
-      coreutils
-      readline
-      gcc
-      SDL
-      SDL2
-      curl
-      graphite2
-      gtk2
-      gtk3
-      udev
-      ncurses
-      wayland
-      libglvnd
-      vulkan-loader
-      xdg-utils
-      sqlite
-      gnutls
-      p11-kit
-      libbsd
-      harfbuzz
-
-      # PCSX2 // TODO: "libgobject-2.0.so.0: wrong ELF class: ELFCLASS64"
-
-      # WINE
-      cups
-      lcms2
-      mpg123
-      cairo
-      unixODBC
-      samba4
-      sane-backends
-      openldap
-      ocl-icd
-      util-linux
-      libkrb5
-
-      # Proton
-      libselinux
-
-      # Winetricks
-      fribidi
-      pango
-    ]
-    ++ xorgDeps pkgs
-    ++ gstreamerDeps pkgs
-    ++ extraLibraries pkgs;
-
-  extraInstallCommands = ''
-    mkdir -p $out/share
-    ln -sf ${lutris-unwrapped}/share/applications $out/share
-    ln -sf ${lutris-unwrapped}/share/icons $out/share
-  '';
-
-  # allows for some gui applications to share IPC
-  # this fixes certain issues where they don't render correctly
-  unshareIpc = false;
-
-  # Some applications such as Natron need access to MIT-SHM or other
-  # shared memory mechanisms. Unsharing the pid namespace
-  # breaks the ability for application to reference shared memory.
-  unsharePid = false;
-
-  meta = {
-    inherit (lutris-unwrapped.meta)
-      homepage
-      description
-      platforms
-      license
-      maintainers
-      broken
-      ;
-
-    mainProgram = "lutris";
-  };
-}
diff --git a/pkgs/applications/networking/syncplay/default.nix b/pkgs/applications/networking/syncplay/default.nix
deleted file mode 100644
index 8ad4528894bf..000000000000
--- a/pkgs/applications/networking/syncplay/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildPythonApplication,
-  pem,
-  pyside6,
-  twisted,
-  certifi,
-  qt6,
-  appnope,
-  enableGUI ? true,
-}:
-
-buildPythonApplication rec {
-  pname = "syncplay";
-  version = "1.7.4";
-
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "Syncplay";
-    repo = "syncplay";
-    tag = "v${version}";
-    sha256 = "sha256-23OTj+KUmYtrhzIS4A9Gq/tClOLwaeo50+Fcm1tn47M=";
-  };
-
-  patches = [
-    ./trusted_certificates.patch
-  ];
-
-  buildInputs = lib.optionals enableGUI [
-    (if stdenv.hostPlatform.isLinux then qt6.qtwayland else qt6.qtbase)
-  ];
-  propagatedBuildInputs = [
-    certifi
-    pem
-    twisted
-  ]
-  ++ twisted.optional-dependencies.tls
-  ++ lib.optional enableGUI pyside6
-  ++ lib.optional (stdenv.hostPlatform.isDarwin && enableGUI) appnope;
-  nativeBuildInputs = lib.optionals enableGUI [ qt6.wrapQtAppsHook ];
-
-  makeFlags = [
-    "DESTDIR="
-    "PREFIX=$(out)"
-  ];
-
-  postFixup = lib.optionalString enableGUI ''
-    wrapQtApp $out/bin/syncplay
-  '';
-
-  meta = {
-    homepage = "https://syncplay.pl/";
-    description = "Free software that synchronises media players";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ assistant ];
-  };
-}
diff --git a/pkgs/applications/networking/syncplay/trusted_certificates.patch b/pkgs/applications/networking/syncplay/trusted_certificates.patch
deleted file mode 100644
index 4cf613080024..000000000000
--- a/pkgs/applications/networking/syncplay/trusted_certificates.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/syncplay/client.py b/syncplay/client.py
-index b7cb245..be72d94 100755
---- a/syncplay/client.py
-+++ b/syncplay/client.py
-@@ -848,6 +848,7 @@ class SyncplayClient(object):
-         self._endpoint = HostnameEndpoint(reactor, host, port)
-         try:
-             certs = pem.parse_file(SSL_CERT_FILE)
-+            certs = [cert for cert in certs if type(cert) is pem.Certificate]
-             trustRoot = trustRootFromCertificates([Certificate.loadPEM(str(cert)) for cert in certs])
-             self.protocolFactory.options = optionsForClientTLS(hostname=host, trustRoot=trustRoot)
-             self._clientSupportsTLS = True
diff --git a/pkgs/applications/window-managers/i3/kitti3-fix-build-system.patch b/pkgs/applications/window-managers/i3/kitti3-fix-build-system.patch
deleted file mode 100644
index 06a2ac60bb32..000000000000
--- a/pkgs/applications/window-managers/i3/kitti3-fix-build-system.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-commit 410e98569c87469672086d4144f7ca0f2ee08fb7
-Author: Michael Hoang <enzime@users.noreply.github.com>
-Date:   Sun May 21 00:13:37 2023 +1000
-
-    Allow project to be built with just `pip`
----
- pyproject.toml | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/pyproject.toml b/pyproject.toml
-index 10ed786..574e42a 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -1,3 +1,7 @@
-+[build-system]
-+requires = ["poetry-core"]
-+build-backend = "poetry.core.masonry.api"
-+
- [tool.poetry]
- name = "kitti3"
- version = "0.5.1"
diff --git a/pkgs/applications/window-managers/i3/kitti3.nix b/pkgs/applications/window-managers/i3/kitti3.nix
deleted file mode 100644
index 50e71aa49edd..000000000000
--- a/pkgs/applications/window-managers/i3/kitti3.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  buildPythonApplication,
-  fetchFromGitHub,
-  i3ipc,
-  lib,
-  poetry-core,
-  writeScript,
-}:
-
-buildPythonApplication rec {
-  pname = "kitti3";
-  version = "0.5.1-unstable-2021-09-10";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "LandingEllipse";
-    repo = "kitti3";
-    rev = "f9f94c8b9f8b61a9d085206ada470cfe755a2a92";
-    hash = "sha256-bcIzbDpIe2GKS9EcVqpjwz0IG2ixNMn06OIQpZ7PeH0=";
-  };
-
-  patches = [
-    # Fixes `build-system` not being specified in `pyproject.toml`
-    # https://github.com/LandingEllipse/kitti3/pull/25
-    ./kitti3-fix-build-system.patch
-  ];
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  propagatedBuildInputs = [
-    i3ipc
-  ];
-
-  passthru.updateScript = writeScript "update-kitti3" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p git common-updater-scripts perl tomlq
-    tmpdir="$(mktemp -d)"
-    trap "rm -rf $tmpdir" EXIT
-    git clone --depth=1 "${src.gitRepoUrl}" "$tmpdir"
-    pushd "$tmpdir"
-    newVersionNumber=$(perl -ne 'print if s/version = "([\d.]+)"/$1/' pyproject.toml)
-    newRevision=$(git show -s --pretty='format:%H')
-    newDate=$(git show -s --pretty='format:%cs')
-    newVersion="$newVersionNumber-unstable-$newDate"
-    echo "newVersion = $newVersion" >&2
-    echo "newRevision = $newRevision" >&2
-    popd
-    update-source-version --rev="$newRevision" "kitti3" "$newVersion"
-    perl -pe 's/^(.*version = ")([\d\.]+)(.*)$/''${1}'"''${newVersion}"'";/' \
-      -i 'pkgs/applications/window-managers/i3/kitti3.nix'
-  '';
-
-  meta = {
-    homepage = "https://github.com/LandingEllipse/kitti3";
-    description = "Kitty drop-down service for sway & i3wm";
-    mainProgram = "kitti3";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/fo/fortran-language-server/package.nix b/pkgs/by-name/fo/fortran-language-server/package.nix
new file mode 100644
index 000000000000..2cbc117a12f0
--- /dev/null
+++ b/pkgs/by-name/fo/fortran-language-server/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "fortran-language-server";
+  version = "1.12.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7Dkh7yPX4rULkzfJFxg47YxrCaxuHk+k3TOINHS9T5A=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  checkPhase = "$out/bin/fortls --help 1>/dev/null";
+  pythonImportsCheck = [ "fortls" ];
+
+  meta = {
+    description = "FORTRAN Language Server for the Language Server Protocol";
+    mainProgram = "fortls";
+    homepage = "https://pypi.org/project/fortran-language-server/";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+}
diff --git a/pkgs/by-name/ki/kitti3/kitti3-fix-build-system.patch b/pkgs/by-name/ki/kitti3/kitti3-fix-build-system.patch
new file mode 100644
index 000000000000..06a2ac60bb32
--- /dev/null
+++ b/pkgs/by-name/ki/kitti3/kitti3-fix-build-system.patch
@@ -0,0 +1,21 @@
+commit 410e98569c87469672086d4144f7ca0f2ee08fb7
+Author: Michael Hoang <enzime@users.noreply.github.com>
+Date:   Sun May 21 00:13:37 2023 +1000
+
+    Allow project to be built with just `pip`
+---
+ pyproject.toml | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 10ed786..574e42a 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,3 +1,7 @@
++[build-system]
++requires = ["poetry-core"]
++build-backend = "poetry.core.masonry.api"
++
+ [tool.poetry]
+ name = "kitti3"
+ version = "0.5.1"
diff --git a/pkgs/by-name/ki/kitti3/package.nix b/pkgs/by-name/ki/kitti3/package.nix
new file mode 100644
index 000000000000..90695c800211
--- /dev/null
+++ b/pkgs/by-name/ki/kitti3/package.nix
@@ -0,0 +1,60 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+  writeScript,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "kitti3";
+  version = "0.5.1-unstable-2021-09-10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LandingEllipse";
+    repo = "kitti3";
+    rev = "f9f94c8b9f8b61a9d085206ada470cfe755a2a92";
+    hash = "sha256-bcIzbDpIe2GKS9EcVqpjwz0IG2ixNMn06OIQpZ7PeH0=";
+  };
+
+  patches = [
+    # Fixes `build-system` not being specified in `pyproject.toml`
+    # https://github.com/LandingEllipse/kitti3/pull/25
+    ./kitti3-fix-build-system.patch
+  ];
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = [
+    python3Packages.i3ipc
+  ];
+
+  passthru.updateScript = writeScript "update-kitti3" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p git common-updater-scripts perl tomlq
+    tmpdir="$(mktemp -d)"
+    trap "rm -rf $tmpdir" EXIT
+    git clone --depth=1 "${finalAttrs.src.gitRepoUrl}" "$tmpdir"
+    pushd "$tmpdir"
+    newVersionNumber=$(perl -ne 'print if s/version = "([\d.]+)"/$1/' pyproject.toml)
+    newRevision=$(git show -s --pretty='format:%H')
+    newDate=$(git show -s --pretty='format:%cs')
+    newVersion="$newVersionNumber-unstable-$newDate"
+    echo "newVersion = $newVersion" >&2
+    echo "newRevision = $newRevision" >&2
+    popd
+    update-source-version --rev="$newRevision" "kitti3" "$newVersion"
+    perl -pe 's/^(.*version = ")([\d\.]+)(.*)$/''${1}'"''${newVersion}"'";/' \
+      -i 'pkgs/applications/window-managers/i3/kitti3.nix'
+  '';
+
+  meta = {
+    homepage = "https://github.com/LandingEllipse/kitti3";
+    description = "Kitty drop-down service for sway & i3wm";
+    mainProgram = "kitti3";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/lu/lutris-free/package.nix b/pkgs/by-name/lu/lutris-free/package.nix
new file mode 100644
index 000000000000..c4a8ba959acc
--- /dev/null
+++ b/pkgs/by-name/lu/lutris-free/package.nix
@@ -0,0 +1,7 @@
+{
+  lutris,
+}:
+
+lutris.override {
+  steamSupport = false;
+}
diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
new file mode 100644
index 000000000000..a701967a14ae
--- /dev/null
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -0,0 +1,143 @@
+{
+  python3Packages,
+  lib,
+  fetchFromGitHub,
+
+  # build inputs
+  atk,
+  file,
+  glib,
+  gdk-pixbuf,
+  glib-networking,
+  gnome-desktop,
+  gobject-introspection,
+  gst_all_1,
+  gtk3,
+  libnotify,
+  pango,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  meson,
+  ninja,
+
+  # commands that lutris needs
+  xrandr,
+  pciutils,
+  psmisc,
+  mesa-demos,
+  vulkan-tools,
+  pulseaudio,
+  p7zip,
+  xgamma,
+  gettext,
+  libstrangle,
+  fluidsynth,
+  xorgserver,
+  xorg,
+  util-linux,
+  pkg-config,
+  desktop-file-utils,
+  appstream-glib,
+}:
+
+let
+  # See lutris/util/linux.py
+  requiredTools = [
+    xrandr
+    pciutils
+    psmisc
+    mesa-demos
+    vulkan-tools
+    pulseaudio
+    p7zip
+    xgamma
+    libstrangle
+    fluidsynth
+    xorgserver
+    xorg.setxkbmap
+    xorg.xkbcomp
+    # bypass mount suid wrapper which does not work in fhsenv
+    util-linux
+  ];
+in
+python3Packages.buildPythonApplication rec {
+  pname = "lutris-unwrapped";
+  version = "0.5.19";
+
+  src = fetchFromGitHub {
+    owner = "lutris";
+    repo = "lutris";
+    tag = "v${version}";
+    hash = "sha256-CAXKnx5+60MITRM8enkYgFl5ZKM6HCXhCYNyG7kHhuQ=";
+  };
+
+  format = "other";
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    gettext
+    glib
+    gobject-introspection
+    meson
+    ninja
+    wrapGAppsHook3
+    pkg-config
+  ];
+  buildInputs = [
+    atk
+    gdk-pixbuf
+    glib-networking
+    gnome-desktop
+    gtk3
+    libnotify
+    pango
+    webkitgtk_4_1
+  ]
+  ++ (with gst_all_1; [
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gstreamer
+  ]);
+
+  # See `install_requires` in https://github.com/lutris/lutris/blob/master/setup.py
+  dependencies = with python3Packages; [
+    certifi
+    dbus-python
+    distro
+    evdev
+    lxml
+    pillow
+    pygobject3
+    pypresence
+    pyyaml
+    requests
+    protobuf
+    moddb
+  ];
+
+  postPatch = ''
+    substituteInPlace lutris/util/magic.py \
+      --replace '"libmagic.so.1"' "'${lib.getLib file}/lib/libmagic.so.1'"
+  '';
+
+  # avoid double wrapping
+  dontWrapGApps = true;
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath requiredTools}"
+    "--prefix APPIMAGE_EXTRACT_AND_RUN : 1"
+    "\${gappsWrapperArgs[@]}"
+  ];
+
+  meta = {
+    homepage = "https://lutris.net";
+    description = "Open Source gaming platform for GNU/Linux";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rapiteanu ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lutris";
+  };
+}
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
new file mode 100644
index 000000000000..28035da8dce6
--- /dev/null
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -0,0 +1,323 @@
+{
+  lib,
+  buildFHSEnv,
+  lutris-unwrapped,
+  extraPkgs ? pkgs: [ ],
+  extraLibraries ? pkgs: [ ],
+  steamSupport ? true,
+}:
+
+let
+
+  qt5Deps =
+    pkgs: with pkgs.qt5; [
+      qtbase
+      qtmultimedia
+    ];
+  qt6Deps = pkgs: with pkgs.qt6; [ qtbase ];
+  gnomeDeps =
+    pkgs: with pkgs; [
+      zenity
+      gtksourceview
+      gnome-desktop
+      libgnome-keyring
+      webkitgtk_4_1
+      adwaita-icon-theme
+    ];
+  xorgDeps =
+    pkgs: with pkgs.xorg; [
+      libX11
+      libXrender
+      libXrandr
+      libxcb
+      libXmu
+      libpthreadstubs
+      libXext
+      libXdmcp
+      libXxf86vm
+      libXinerama
+      libSM
+      libXv
+      libXaw
+      libXi
+      libXcursor
+      libXcomposite
+      libXfixes
+      libXtst
+      libXScrnSaver
+      libICE
+      libXt
+    ];
+  gstreamerDeps =
+    pkgs: with pkgs.gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-ugly
+      gst-plugins-bad
+      gst-libav
+    ];
+
+in
+buildFHSEnv {
+  pname = "lutris";
+  inherit (lutris-unwrapped) version;
+
+  runScript = "lutris";
+
+  # Many native and WINE games need 32bit
+  multiArch = true;
+
+  targetPkgs =
+    pkgs:
+    with pkgs;
+    [
+      lutris-unwrapped
+
+      # Appimages
+      fuse
+
+      # Adventure Game Studio
+      allegro
+
+      # Battle.net
+      jansson
+
+      # Curl
+      libnghttp2
+
+      # Desmume
+      lua
+      agg
+      soundtouch
+      openal
+      desktop-file-utils
+      atk
+
+      # DGen // TODO: libarchive is broken
+
+      # Dolphin
+      bluez
+      ffmpeg_6
+      gettext
+      portaudio
+      miniupnpc
+      mbedtls
+      lzo
+      sfml
+      gsm
+      wavpack
+      orc
+      nettle
+      gmp
+      pcre
+      vulkan-loader
+      zstd
+
+      # DOSBox
+      SDL_net
+      SDL_sound
+
+      # GOG
+      glib-networking
+
+      # Higan // TODO: "higan is not available for the x86_64 architecture"
+
+      # Libretro
+      fluidsynth
+      hidapi
+      libgbm
+      libdrm
+
+      # MAME
+      fontconfig
+      SDL2_ttf
+
+      # Mednafen
+      libglut
+      mesa_glu
+
+      # MESS
+      expat
+
+      # Minecraft
+      nss
+
+      # Mupen64Plus
+      boost
+      dash
+
+      # Overwatch 2
+      libunwind
+
+      # PPSSPP
+      glew
+      snappy
+
+      # Redream // "redream is not available for the x86_64 architecture"
+
+      # RPCS3
+      llvm
+      e2fsprogs
+      libgpg-error
+
+      # ScummVM
+      nasm
+      sndio
+
+      # ResidualVM is now merged with ScummVM and therefore does not exist anymore
+      flac
+
+      # Snes9x
+      libepoxy
+      minizip
+
+      # Vice
+      bison
+      flex
+
+      # WINE
+      xorg.xrandr
+      perl
+      which
+      p7zip
+      gnused
+      gnugrep
+      psmisc
+      opencl-headers
+
+      # ZDOOM
+      soundfont-fluid
+      bzip2
+      game-music-emu
+    ]
+    ++ qt5Deps pkgs
+    ++ qt6Deps pkgs
+    ++ gnomeDeps pkgs
+    ++ lib.optional steamSupport pkgs.steam
+    ++ extraPkgs pkgs;
+
+  multiPkgs =
+    pkgs:
+    with pkgs;
+    [
+      # Common
+      libsndfile
+      libtheora
+      libogg
+      libvorbis
+      libopus
+      libGLU
+      libpcap
+      libpulseaudio
+      libao
+      libevdev
+      udev
+      libgcrypt
+      libxml2
+      libusb1
+      libpng
+      libmpeg2
+      libv4l
+      libjpeg
+      libxkbcommon
+      libass
+      libcdio
+      libjack2
+      libsamplerate
+      libzip
+      libmad
+      libaio
+      libcap
+      libtiff
+      libva
+      libgphoto2
+      libxslt
+      libsndfile
+      giflib
+      zlib
+      glib
+      alsa-lib
+      zziplib
+      bash
+      dbus
+      keyutils
+      zip
+      cabextract
+      freetype
+      unzip
+      coreutils
+      readline
+      gcc
+      SDL
+      SDL2
+      curl
+      graphite2
+      gtk2
+      gtk3
+      udev
+      ncurses
+      wayland
+      libglvnd
+      vulkan-loader
+      xdg-utils
+      sqlite
+      gnutls
+      p11-kit
+      libbsd
+      harfbuzz
+
+      # PCSX2 // TODO: "libgobject-2.0.so.0: wrong ELF class: ELFCLASS64"
+
+      # WINE
+      cups
+      lcms2
+      mpg123
+      cairo
+      unixODBC
+      samba4
+      sane-backends
+      openldap
+      ocl-icd
+      util-linux
+      libkrb5
+
+      # Proton
+      libselinux
+
+      # Winetricks
+      fribidi
+      pango
+    ]
+    ++ xorgDeps pkgs
+    ++ gstreamerDeps pkgs
+    ++ extraLibraries pkgs;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    ln -sf ${lutris-unwrapped}/share/applications $out/share
+    ln -sf ${lutris-unwrapped}/share/icons $out/share
+  '';
+
+  # allows for some gui applications to share IPC
+  # this fixes certain issues where they don't render correctly
+  unshareIpc = false;
+
+  # Some applications such as Natron need access to MIT-SHM or other
+  # shared memory mechanisms. Unsharing the pid namespace
+  # breaks the ability for application to reference shared memory.
+  unsharePid = false;
+
+  meta = {
+    inherit (lutris-unwrapped.meta)
+      homepage
+      description
+      platforms
+      license
+      maintainers
+      broken
+      ;
+
+    mainProgram = "lutris";
+  };
+}
diff --git a/pkgs/by-name/mi/minijail-tools/package.nix b/pkgs/by-name/mi/minijail-tools/package.nix
new file mode 100644
index 000000000000..c050c48c7048
--- /dev/null
+++ b/pkgs/by-name/mi/minijail-tools/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  pkgsBuildTarget,
+  pkgsBuildHost,
+  minijail,
+}:
+
+let
+  targetClang = pkgsBuildTarget.targetPackages.clangStdenv.cc;
+in
+
+python3Packages.buildPythonApplication {
+  format = "setuptools";
+  pname = "minijail-tools";
+  inherit (minijail) version src;
+
+  postPatch = ''
+    substituteInPlace Makefile --replace /bin/echo echo
+  '';
+
+  postConfigure = ''
+    substituteInPlace tools/compile_seccomp_policy.py \
+        --replace "'constants.json'" "'$out/share/constants.json'"
+  '';
+
+  preBuild = ''
+    make libconstants.gen.c libsyscalls.gen.c
+    ${targetClang}/bin/${targetClang.targetPrefix}cc -S -emit-llvm \
+        libconstants.gen.c libsyscalls.gen.c
+    ${pkgsBuildHost.python3.interpreter} tools/generate_constants_json.py \
+        --output constants.json \
+        libconstants.gen.ll libsyscalls.gen.ll
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -v constants.json $out/share/constants.json
+  '';
+
+  meta = {
+    homepage = "https://android.googlesource.com/platform/external/minijail/+/refs/heads/master/tools/";
+    description = "Set of tools for minijail";
+    license = lib.licenses.asl20;
+    inherit (minijail.meta) maintainers platforms;
+  };
+}
diff --git a/pkgs/by-name/mt/mtprotoproxy/package.nix b/pkgs/by-name/mt/mtprotoproxy/package.nix
new file mode 100644
index 000000000000..bd69fbea102d
--- /dev/null
+++ b/pkgs/by-name/mt/mtprotoproxy/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mtprotoproxy";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "alexbers";
+    repo = "mtprotoproxy";
+    rev = "v${version}";
+    sha256 = "sha256-tQ6e1Y25V4qAqBvhhKdirSCYzeALfH+PhNtcHTuBurs=";
+  };
+
+  nativeBuildInputs = with python3Packages; [ wrapPython ];
+  pythonPath = with python3Packages; [
+    pyaes
+    pycrypto
+    uvloop
+  ];
+
+  installPhase = ''
+    install -Dm755 mtprotoproxy.py $out/bin/mtprotoproxy
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    description = "Async MTProto proxy for Telegram";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/alexbers/mtprotoproxy";
+    platforms = python3.meta.platforms;
+    maintainers = [ ];
+    mainProgram = "mtprotoproxy";
+  };
+}
diff --git a/pkgs/by-name/ni/nix-visualize/package.nix b/pkgs/by-name/ni/nix-visualize/package.nix
new file mode 100644
index 000000000000..c031036333ca
--- /dev/null
+++ b/pkgs/by-name/ni/nix-visualize/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  version = "1.0.5-unstable-2024-01-17";
+  pname = "nix-visualize";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "craigmbooth";
+    repo = "nix-visualize";
+    rev = "5b9beae330ac940df56433d347494505e2038904";
+    hash = "sha256-VgEsR/Odddc7v6oq2tNcVwCYm08PhiqhZJueuEYCR0o=";
+  };
+
+  postInstall = ''
+    wrapProgram $out/bin/nix-visualize \
+      --prefix PATH : ${lib.makeBinPath [ nix ]}
+  '';
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    matplotlib
+    networkx
+    pandas
+    pygraphviz
+  ];
+
+  pythonImportsCheck = [ "nix_visualize" ];
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Generate dependency graphs of a given nix package";
+    mainProgram = "nix-visualize";
+    homepage = "https://github.com/craigmbooth/nix-visualize";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ henrirosten ];
+  };
+}
diff --git a/pkgs/by-name/nx/nxdomain/package.nix b/pkgs/by-name/nx/nxdomain/package.nix
new file mode 100644
index 000000000000..df9a6b872fbf
--- /dev/null
+++ b/pkgs/by-name/nx/nxdomain/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nxdomain";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0va7nkbdjgzrf7fnbxkh1140pbc62wyj86rdrrh5wmg3phiziqkb";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [ dnspython ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  postCheck = ''
+    echo example.org > simple.list
+    python -m nxdomain --format dnsmasq --out dnsmasq.conf --simple ./simple.list
+    grep -q 'address=/example.org/' dnsmasq.conf
+  '';
+
+  meta = {
+    homepage = "https://github.com/zopieux/nxdomain";
+    description = "Domain (ad) block list creator";
+    mainProgram = "nxdomain";
+    platforms = lib.platforms.all;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ zopieux ];
+  };
+}
diff --git a/pkgs/by-name/rs/rshell/package.nix b/pkgs/by-name/rs/rshell/package.nix
new file mode 100644
index 000000000000..560681e8c67b
--- /dev/null
+++ b/pkgs/by-name/rs/rshell/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rshell";
+  version = "0.0.36";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SmbYNSB0eVUOWdDdPoMAPQTE7KeKTkklD4h+0t1LC/U=";
+  };
+
+  dependencies = with python3Packages; [
+    pyserial
+    pyudev
+  ];
+
+  meta = {
+    homepage = "https://github.com/dhylands/rshell";
+    description = "Remote Shell for MicroPython";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ c0deaddict ];
+  };
+}
diff --git a/pkgs/by-name/sc/scfbuild/package.nix b/pkgs/by-name/sc/scfbuild/package.nix
new file mode 100644
index 000000000000..1f3f6b3a4b32
--- /dev/null
+++ b/pkgs/by-name/sc/scfbuild/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  python3,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "scfbuild";
+  version = "2.0.0";
+
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "13rac1";
+    repo = "scfbuild";
+    rev = "6d84339512a892972185d894704efa67dd82e87a";
+    sha256 = "0wkyzkhshlax9rvdmn441gv87n9abfr0qqmgs8bkg9kbcjb4bhad";
+  };
+
+  dependencies = with python3Packages; [
+    pyyaml
+    fonttools
+    fontforge
+    setuptools
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/${python3.sitePackages}
+    cp -r scfbuild $out/${python3.sitePackages}
+    cp -r bin $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "SVGinOT color font builder";
+    homepage = "https://github.com/13rac1/scfbuild";
+    license = lib.licenses.gpl3;
+    maintainers = [ ];
+    mainProgram = "scfbuild";
+  };
+}
diff --git a/pkgs/by-name/sp/spf-engine/package.nix b/pkgs/by-name/sp/spf-engine/package.nix
new file mode 100644
index 000000000000..2f948bf3178a
--- /dev/null
+++ b/pkgs/by-name/sp/spf-engine/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3Packages,
+  fetchurl,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "spf-engine";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchurl {
+    url = "https://launchpad.net/${pname}/${lib.versions.majorMinor version}/${version}/+download/spf-engine-${version}.tar.gz";
+    hash = "sha256-HUuMxYFCqItLFgMSnrkwfmJWqgFGyI1RWgmljb+jkWk=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.flit-core
+  ];
+
+  dependencies = with python3Packages; [
+    pyspf
+    dnspython
+    authres
+    pymilter
+  ];
+
+  pythonImportsCheck = [
+    "spf_engine"
+    "spf_engine.milter_spf"
+    "spf_engine.policyd_spf"
+  ];
+
+  meta = {
+    homepage = "https://launchpad.net/spf-engine/";
+    description = "Postfix policy engine for Sender Policy Framework (SPF) checking";
+    maintainers = [ ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/by-name/st/steamback/package.nix b/pkgs/by-name/st/steamback/package.nix
new file mode 100644
index 000000000000..c60282daaf59
--- /dev/null
+++ b/pkgs/by-name/st/steamback/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "steamback";
+  version = "0.3.6";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hvMPSxIfwwQqo80JCpYhcbVY4kXs5jWtjjafVSMrw6o=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    psutil
+    async-tkinter-loop
+    timeago
+    platformdirs
+    sv-ttk
+    pillow
+  ];
+
+  pythonRelaxDeps = [
+    "async-tkinter-loop"
+    "platformdirs"
+    "pillow"
+    "psutil"
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    $out/bin/steamback --help
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "steamback"
+    "steamback.gui"
+    "steamback.test"
+    "steamback.util"
+  ];
+
+  meta = {
+    description = "Decky plugin to add versioned save-game snapshots to Steam-cloud enabled games";
+    mainProgram = "steamback";
+    homepage = "https://github.com/geeksville/steamback";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ AngryAnt ];
+  };
+}
diff --git a/pkgs/by-name/sy/syncplay-nogui/package.nix b/pkgs/by-name/sy/syncplay-nogui/package.nix
new file mode 100644
index 000000000000..f993c880f49d
--- /dev/null
+++ b/pkgs/by-name/sy/syncplay-nogui/package.nix
@@ -0,0 +1,7 @@
+{
+  syncplay,
+}:
+
+syncplay.override {
+  enableGUI = false;
+}
diff --git a/pkgs/by-name/sy/syncplay/package.nix b/pkgs/by-name/sy/syncplay/package.nix
new file mode 100644
index 000000000000..98bec9f4b631
--- /dev/null
+++ b/pkgs/by-name/sy/syncplay/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  qt6,
+  enableGUI ? true,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "syncplay";
+  version = "1.7.4";
+
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "Syncplay";
+    repo = "syncplay";
+    tag = "v${version}";
+    sha256 = "sha256-23OTj+KUmYtrhzIS4A9Gq/tClOLwaeo50+Fcm1tn47M=";
+  };
+
+  patches = [
+    ./trusted_certificates.patch
+  ];
+
+  buildInputs = lib.optionals enableGUI [
+    (if stdenv.hostPlatform.isLinux then qt6.qtwayland else qt6.qtbase)
+  ];
+  dependencies =
+    with python3Packages;
+    [
+      certifi
+      pem
+      twisted
+    ]
+    ++ twisted.optional-dependencies.tls
+    ++ lib.optional enableGUI pyside6
+    ++ lib.optional (stdenv.hostPlatform.isDarwin && enableGUI) appnope;
+  nativeBuildInputs = lib.optionals enableGUI [ qt6.wrapQtAppsHook ];
+
+  makeFlags = [
+    "DESTDIR="
+    "PREFIX=$(out)"
+  ];
+
+  postFixup = lib.optionalString enableGUI ''
+    wrapQtApp $out/bin/syncplay
+  '';
+
+  meta = {
+    homepage = "https://syncplay.pl/";
+    description = "Free software that synchronises media players";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ assistant ];
+  };
+}
diff --git a/pkgs/by-name/sy/syncplay/trusted_certificates.patch b/pkgs/by-name/sy/syncplay/trusted_certificates.patch
new file mode 100644
index 000000000000..4cf613080024
--- /dev/null
+++ b/pkgs/by-name/sy/syncplay/trusted_certificates.patch
@@ -0,0 +1,12 @@
+diff --git a/syncplay/client.py b/syncplay/client.py
+index b7cb245..be72d94 100755
+--- a/syncplay/client.py
++++ b/syncplay/client.py
+@@ -848,6 +848,7 @@ class SyncplayClient(object):
+         self._endpoint = HostnameEndpoint(reactor, host, port)
+         try:
+             certs = pem.parse_file(SSL_CERT_FILE)
++            certs = [cert for cert in certs if type(cert) is pem.Certificate]
+             trustRoot = trustRootFromCertificates([Certificate.loadPEM(str(cert)) for cert in certs])
+             self.protocolFactory.options = optionsForClientTLS(hostname=host, trustRoot=trustRoot)
+             self._clientSupportsTLS = True
diff --git a/pkgs/development/embedded/rshell/default.nix b/pkgs/development/embedded/rshell/default.nix
deleted file mode 100644
index b9826336d9c6..000000000000
--- a/pkgs/development/embedded/rshell/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  pyserial,
-  pyudev,
-}:
-
-buildPythonApplication rec {
-  pname = "rshell";
-  version = "0.0.36";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-SmbYNSB0eVUOWdDdPoMAPQTE7KeKTkklD4h+0t1LC/U=";
-  };
-
-  propagatedBuildInputs = [
-    pyserial
-    pyudev
-  ];
-
-  meta = {
-    homepage = "https://github.com/dhylands/rshell";
-    description = "Remote Shell for MicroPython";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ c0deaddict ];
-  };
-}
diff --git a/pkgs/development/tools/language-servers/fortran-language-server/default.nix b/pkgs/development/tools/language-servers/fortran-language-server/default.nix
deleted file mode 100644
index 59abe18298f8..000000000000
--- a/pkgs/development/tools/language-servers/fortran-language-server/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonApplication,
-}:
-
-buildPythonApplication rec {
-  pname = "fortran-language-server";
-  version = "1.12.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "7Dkh7yPX4rULkzfJFxg47YxrCaxuHk+k3TOINHS9T5A=";
-  };
-
-  checkPhase = "$out/bin/fortls --help 1>/dev/null";
-  pythonImportsCheck = [ "fortls" ];
-
-  meta = {
-    description = "FORTRAN Language Server for the Language Server Protocol";
-    mainProgram = "fortls";
-    homepage = "https://pypi.org/project/fortran-language-server/";
-    license = [ lib.licenses.mit ];
-    maintainers = [ lib.maintainers.sheepforce ];
-  };
-}
diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
deleted file mode 100644
index a6b21036c141..000000000000
--- a/pkgs/servers/mail/spf-engine/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchurl,
-  flit-core,
-  pyspf,
-  dnspython,
-  authres,
-  pymilter,
-}:
-
-buildPythonApplication rec {
-  pname = "spf-engine";
-  version = "3.1.0";
-  pyproject = true;
-
-  src = fetchurl {
-    url = "https://launchpad.net/${pname}/${lib.versions.majorMinor version}/${version}/+download/spf-engine-${version}.tar.gz";
-    hash = "sha256-HUuMxYFCqItLFgMSnrkwfmJWqgFGyI1RWgmljb+jkWk=";
-  };
-
-  nativeBuildInputs = [ flit-core ];
-
-  propagatedBuildInputs = [
-    pyspf
-    dnspython
-    authres
-    pymilter
-  ];
-
-  pythonImportsCheck = [
-    "spf_engine"
-    "spf_engine.milter_spf"
-    "spf_engine.policyd_spf"
-  ];
-
-  meta = {
-    homepage = "https://launchpad.net/spf-engine/";
-    description = "Postfix policy engine for Sender Policy Framework (SPF) checking";
-    maintainers = [ ];
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/mtprotoproxy/default.nix b/pkgs/servers/mtprotoproxy/default.nix
deleted file mode 100644
index 79fad4195681..000000000000
--- a/pkgs/servers/mtprotoproxy/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python,
-  pyaes,
-  pycrypto,
-  uvloop,
-  wrapPython,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mtprotoproxy";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "alexbers";
-    repo = "mtprotoproxy";
-    rev = "v${version}";
-    sha256 = "sha256-tQ6e1Y25V4qAqBvhhKdirSCYzeALfH+PhNtcHTuBurs=";
-  };
-
-  nativeBuildInputs = [ wrapPython ];
-  pythonPath = [
-    pyaes
-    pycrypto
-    uvloop
-  ];
-
-  installPhase = ''
-    install -Dm755 mtprotoproxy.py $out/bin/mtprotoproxy
-    wrapPythonPrograms
-  '';
-
-  meta = {
-    description = "Async MTProto proxy for Telegram";
-    license = lib.licenses.mit;
-    homepage = "https://github.com/alexbers/mtprotoproxy";
-    platforms = python.meta.platforms;
-    maintainers = [ ];
-    mainProgram = "mtprotoproxy";
-  };
-}
diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
deleted file mode 100644
index 05f77f0e65a6..000000000000
--- a/pkgs/tools/games/steamback/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  setuptools,
-  setuptools-scm,
-  wheel,
-  pillow,
-  psutil,
-  async-tkinter-loop,
-  timeago,
-  platformdirs,
-  sv-ttk,
-}:
-
-buildPythonApplication rec {
-  pname = "steamback";
-  version = "0.3.6";
-  format = "pyproject";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hvMPSxIfwwQqo80JCpYhcbVY4kXs5jWtjjafVSMrw6o=";
-  };
-
-  build-system = [
-    setuptools-scm
-    wheel
-  ];
-
-  buildInputs = [
-    setuptools
-    pillow
-  ];
-
-  dependencies = [
-    psutil
-    async-tkinter-loop
-    timeago
-    platformdirs
-    sv-ttk
-  ];
-
-  pythonRelaxDeps = [
-    "async-tkinter-loop"
-    "platformdirs"
-    "Pillow"
-    "psutil"
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    $out/bin/steamback --help
-
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [
-    "steamback"
-    "steamback.gui"
-    "steamback.test"
-    "steamback.util"
-  ];
-
-  meta = {
-    description = "Decky plugin to add versioned save-game snapshots to Steam-cloud enabled games";
-    mainProgram = "steamback";
-    homepage = "https://github.com/geeksville/steamback";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ AngryAnt ];
-  };
-}
diff --git a/pkgs/tools/misc/scfbuild/default.nix b/pkgs/tools/misc/scfbuild/default.nix
deleted file mode 100644
index 99b17307263e..000000000000
--- a/pkgs/tools/misc/scfbuild/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  python,
-  pyyaml,
-  fonttools,
-  fontforge,
-  setuptools,
-}:
-
-buildPythonApplication {
-  pname = "scfbuild";
-  version = "2.0.0";
-
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "13rac1";
-    repo = "scfbuild";
-    rev = "6d84339512a892972185d894704efa67dd82e87a";
-    sha256 = "0wkyzkhshlax9rvdmn441gv87n9abfr0qqmgs8bkg9kbcjb4bhad";
-  };
-
-  propagatedBuildInputs = [
-    pyyaml
-    fonttools
-    fontforge
-    setuptools
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/${python.sitePackages}
-    cp -r scfbuild $out/${python.sitePackages}
-    cp -r bin $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "SVGinOT color font builder";
-    homepage = "https://github.com/13rac1/scfbuild";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    mainProgram = "scfbuild";
-  };
-}
diff --git a/pkgs/tools/networking/nxdomain/default.nix b/pkgs/tools/networking/nxdomain/default.nix
deleted file mode 100644
index 636ef4100963..000000000000
--- a/pkgs/tools/networking/nxdomain/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  dnspython,
-  pytestCheckHook,
-}:
-
-buildPythonApplication rec {
-  pname = "nxdomain";
-  version = "1.0.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0va7nkbdjgzrf7fnbxkh1140pbc62wyj86rdrrh5wmg3phiziqkb";
-  };
-
-  propagatedBuildInputs = [ dnspython ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  postCheck = ''
-    echo example.org > simple.list
-    python -m nxdomain --format dnsmasq --out dnsmasq.conf --simple ./simple.list
-    grep -q 'address=/example.org/' dnsmasq.conf
-  '';
-
-  meta = {
-    homepage = "https://github.com/zopieux/nxdomain";
-    description = "Domain (ad) block list creator";
-    mainProgram = "nxdomain";
-    platforms = lib.platforms.all;
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ zopieux ];
-  };
-}
diff --git a/pkgs/tools/package-management/nix-visualize/default.nix b/pkgs/tools/package-management/nix-visualize/default.nix
deleted file mode 100644
index 999b03a637f0..000000000000
--- a/pkgs/tools/package-management/nix-visualize/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  nix,
-  python,
-  matplotlib,
-  networkx,
-  pandas,
-  pygraphviz,
-  setuptools,
-}:
-
-python.pkgs.buildPythonApplication {
-  version = "1.0.5-unstable-2024-01-17";
-  pname = "nix-visualize";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "craigmbooth";
-    repo = "nix-visualize";
-    rev = "5b9beae330ac940df56433d347494505e2038904";
-    hash = "sha256-VgEsR/Odddc7v6oq2tNcVwCYm08PhiqhZJueuEYCR0o=";
-  };
-
-  postInstall = ''
-    wrapProgram $out/bin/nix-visualize \
-      --prefix PATH : ${lib.makeBinPath [ nix ]}
-  '';
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    matplotlib
-    networkx
-    pandas
-    pygraphviz
-  ];
-
-  pythonImportsCheck = [ "nix_visualize" ];
-  # No tests
-  doCheck = false;
-
-  meta = {
-    description = "Generate dependency graphs of a given nix package";
-    mainProgram = "nix-visualize";
-    homepage = "https://github.com/craigmbooth/nix-visualize";
-    license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ henrirosten ];
-  };
-}
diff --git a/pkgs/tools/system/minijail/tools.nix b/pkgs/tools/system/minijail/tools.nix
deleted file mode 100644
index d80ab9e103e6..000000000000
--- a/pkgs/tools/system/minijail/tools.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  pkgsBuildTarget,
-  python,
-  minijail,
-}:
-
-let
-  targetClang = pkgsBuildTarget.targetPackages.clangStdenv.cc;
-in
-
-buildPythonApplication {
-  format = "setuptools";
-  pname = "minijail-tools";
-  inherit (minijail) version src;
-
-  postPatch = ''
-    substituteInPlace Makefile --replace /bin/echo echo
-  '';
-
-  postConfigure = ''
-    substituteInPlace tools/compile_seccomp_policy.py \
-        --replace "'constants.json'" "'$out/share/constants.json'"
-  '';
-
-  preBuild = ''
-    make libconstants.gen.c libsyscalls.gen.c
-    ${targetClang}/bin/${targetClang.targetPrefix}cc -S -emit-llvm \
-        libconstants.gen.c libsyscalls.gen.c
-    ${python.pythonOnBuildForHost.interpreter} tools/generate_constants_json.py \
-        --output constants.json \
-        libconstants.gen.ll libsyscalls.gen.ll
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share
-    cp -v constants.json $out/share/constants.json
-  '';
-
-  meta = {
-    homepage = "https://android.googlesource.com/platform/external/minijail/+/refs/heads/master/tools/";
-    description = "Set of tools for minijail";
-    license = lib.licenses.asl20;
-    inherit (minijail.meta) maintainers platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19b97af60743..b6f1ae8f8ce7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3224,8 +3224,6 @@ with pkgs;
 
   minijail = callPackage ../tools/system/minijail { };
 
-  minijail-tools = python3.pkgs.callPackage ../tools/system/minijail/tools.nix { };
-
   mir-qualia = callPackage ../tools/text/mir-qualia {
     pythonPackages = python3Packages;
   };
@@ -3370,8 +3368,6 @@ with pkgs;
 
   nwdiag = with python3Packages; toPythonApplication nwdiag;
 
-  nxdomain = python3.pkgs.callPackage ../tools/networking/nxdomain { };
-
   ofono-phonesim = libsForQt5.callPackage ../development/tools/ofono-phonesim { };
 
   ola = callPackage ../applications/misc/ola {
@@ -3715,8 +3711,6 @@ with pkgs;
     };
   };
 
-  scfbuild = python3.pkgs.callPackage ../tools/misc/scfbuild { };
-
   segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
 
   semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
@@ -5804,10 +5798,6 @@ with pkgs;
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
 
-  fortran-language-server =
-    python3.pkgs.callPackage ../development/tools/language-servers/fortran-language-server
-      { };
-
   inherit (callPackages ../development/tools/language-servers/nixd { }) nixf nixt nixd;
 
   antlr2 = callPackage ../development/tools/parsing/antlr/2.7.7.nix { };
@@ -8189,8 +8179,6 @@ with pkgs;
     };
   };
 
-  rshell = python3.pkgs.callPackage ../development/embedded/rshell { };
-
   SDL = SDL_compat;
   SDL2 = sdl2-compat;
 
@@ -9023,8 +9011,6 @@ with pkgs;
 
   mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
 
-  mtprotoproxy = python3.pkgs.callPackage ../servers/mtprotoproxy { };
-
   moodle = callPackage ../servers/web-apps/moodle { };
 
   moodle-utils = callPackage ../servers/web-apps/moodle/moodle-utils.nix { };
@@ -9353,8 +9339,6 @@ with pkgs;
 
   public-inbox = perlPackages.callPackage ../servers/mail/public-inbox { };
 
-  spf-engine = python3.pkgs.callPackage ../servers/mail/spf-engine { };
-
   pypiserver = with python3Packages; toPythonApplication pypiserver;
 
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
@@ -10925,8 +10909,6 @@ with pkgs;
 
   i3-wk-switch = callPackage ../applications/window-managers/i3/wk-switch.nix { };
 
-  kitti3 = python3.pkgs.callPackage ../applications/window-managers/i3/kitti3.nix { };
-
   waybox = callPackage ../by-name/wa/waybox/package.nix {
     wlroots = wlroots_0_17;
   };
@@ -11212,14 +11194,6 @@ with pkgs;
 
   luddite = with python3Packages; toPythonApplication luddite;
 
-  lutris-unwrapped = python3.pkgs.callPackage ../applications/misc/lutris {
-    inherit (pkgs) meson;
-  };
-  lutris = callPackage ../applications/misc/lutris/fhsenv.nix { };
-  lutris-free = lutris.override {
-    steamSupport = false;
-  };
-
   lxi-tools = callPackage ../tools/networking/lxi-tools { };
   lxi-tools-gui = callPackage ../tools/networking/lxi-tools { withGui = true; };
 
@@ -11861,10 +11835,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  syncplay = python3.pkgs.callPackage ../applications/networking/syncplay { };
-
-  syncplay-nogui = syncplay.override { enableGUI = false; };
-
   inherit
     (callPackages ../applications/networking/syncthing {
       inherit (darwin) autoSignDarwinBinariesHook;
@@ -12763,8 +12733,6 @@ with pkgs;
   steam-run = steam.run;
   steam-run-free = steam.run-free;
 
-  steamback = python3.pkgs.callPackage ../tools/games/steamback { };
-
   protonup-ng = with python3Packages; toPythonApplication protonup-ng;
 
   stuntrally = callPackage ../games/stuntrally { boost = boost183; };
@@ -13688,8 +13656,6 @@ with pkgs;
     else
       haskell.lib.compose.justStaticExecutables haskellPackages.nix-serve-ng;
 
-  nix-visualize = python3.pkgs.callPackage ../tools/package-management/nix-visualize { };
-
   nixpkgs-manual = callPackage ../../doc/doc-support/package.nix { };
 
   nixos-artwork = recurseIntoAttrs (callPackage ../data/misc/nixos-artwork { });
