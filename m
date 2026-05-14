From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] various: migrate to pkgs/by-name
Date: Thu, 14 May 2026 01:52:43 +0000
Message-ID: <519976.patch.b8669052e486@nixpkgs.nixlore.dev>
In-Reply-To: <519976@nixpkgs.nixlore.dev>
References: <519976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519976/commits/b8669052e486881f9d4920fdf08e040d51fdb1ce
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/pinegrow/default.nix | 111 -------
 pkgs/applications/graphics/nufraw/default.nix |  96 ------
 .../graphics/nufraw/nufraw.thumbnailer        |   4 -
 .../pantalaimon/default.nix                   |  96 ------
 .../science/physics/crystfel/default.nix      | 302 ------------------
 .../libccp4-use-hardcoded-syminfo-lib.patch   |  40 ---
 .../link-to-argp-standalone-if-needed.patch   |  22 --
 pkgs/applications/video/tartube/default.nix   |  81 -----
 .../ac/acl2/0001-path-changes-for-nix.patch   |  56 ++++
 .../0001-Support-shared-library-build.patch   |  46 +++
 .../ac/acl2/libipasirglucose4/default.nix     |  47 +++
 pkgs/by-name/ac/acl2/package.nix              | 208 ++++++++++++
 .../libccp4-use-hardcoded-syminfo-lib.patch   |  40 +++
 .../link-to-argp-standalone-if-needed.patch   |  22 ++
 pkgs/by-name/cr/crystfel/package.nix          | 302 ++++++++++++++++++
 pkgs/by-name/gr/graphviz/package.nix          | 147 +++++++++
 pkgs/by-name/ip/ipu6-camera-hal/package.nix   | 102 ++++++
 pkgs/by-name/ja/jabcode/package.nix           |  64 ++++
 pkgs/by-name/li/libint/package.nix            | 261 +++++++++++++++
 .../li/librealsense/0001-fix-pybind11.patch   |  31 ++
 .../li/librealsense/install-presets.patch     |  13 +
 pkgs/by-name/li/librealsense/package.nix      | 196 ++++++++++++
 .../py_pybind11_no_external_download.patch    |  15 +
 pkgs/by-name/mi/miniupnpd/package.nix         | 128 ++++++++
 pkgs/by-name/mt/mtr/package.nix               |  70 ++++
 pkgs/by-name/nu/nufraw/nufraw.thumbnailer     |   4 +
 pkgs/by-name/nu/nufraw/package.nix            |  96 ++++++
 pkgs/by-name/nw/nwjs/package.nix              | 179 +++++++++++
 pkgs/by-name/pa/pantalaimon/package.nix       |  96 ++++++
 pkgs/by-name/pi/pinegrow/package.nix          | 111 +++++++
 pkgs/by-name/qu/quarto/package.nix            | 118 +++++++
 pkgs/by-name/ta/tartube/package.nix           |  81 +++++
 .../acl2/0001-path-changes-for-nix.patch      |  56 ----
 .../development/interpreters/acl2/default.nix | 208 ------------
 .../0001-Support-shared-library-build.patch   |  46 ---
 .../acl2/libipasirglucose4/default.nix        |  47 ---
 .../libraries/ipu6-camera-hal/default.nix     | 102 ------
 .../development/libraries/jabcode/default.nix |  64 ----
 pkgs/development/libraries/libint/default.nix | 261 ---------------
 .../librealsense/0001-fix-pybind11.patch      |  31 --
 .../libraries/librealsense/default.nix        | 196 ------------
 .../librealsense/install-presets.patch        |  13 -
 .../py_pybind11_no_external_download.patch    |  15 -
 pkgs/development/libraries/quarto/default.nix | 118 -------
 pkgs/development/tools/nwjs/default.nix       | 179 -----------
 pkgs/tools/graphics/graphviz/default.nix      | 147 ---------
 pkgs/tools/networking/miniupnpd/default.nix   | 128 --------
 pkgs/tools/networking/mtr/default.nix         |  70 ----
 pkgs/top-level/all-packages.nix               |  28 --
 49 files changed, 2433 insertions(+), 2461 deletions(-)
 delete mode 100644 pkgs/applications/editors/pinegrow/default.nix
 delete mode 100644 pkgs/applications/graphics/nufraw/default.nix
 delete mode 100644 pkgs/applications/graphics/nufraw/nufraw.thumbnailer
 delete mode 100644 pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
 delete mode 100644 pkgs/applications/science/physics/crystfel/default.nix
 delete mode 100644 pkgs/applications/science/physics/crystfel/libccp4-use-hardcoded-syminfo-lib.patch
 delete mode 100644 pkgs/applications/science/physics/crystfel/link-to-argp-standalone-if-needed.patch
 delete mode 100644 pkgs/applications/video/tartube/default.nix
 create mode 100644 pkgs/by-name/ac/acl2/0001-path-changes-for-nix.patch
 create mode 100644 pkgs/by-name/ac/acl2/libipasirglucose4/0001-Support-shared-library-build.patch
 create mode 100644 pkgs/by-name/ac/acl2/libipasirglucose4/default.nix
 create mode 100644 pkgs/by-name/ac/acl2/package.nix
 create mode 100644 pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch
 create mode 100644 pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch
 create mode 100644 pkgs/by-name/cr/crystfel/package.nix
 create mode 100644 pkgs/by-name/gr/graphviz/package.nix
 create mode 100644 pkgs/by-name/ip/ipu6-camera-hal/package.nix
 create mode 100644 pkgs/by-name/ja/jabcode/package.nix
 create mode 100644 pkgs/by-name/li/libint/package.nix
 create mode 100644 pkgs/by-name/li/librealsense/0001-fix-pybind11.patch
 create mode 100644 pkgs/by-name/li/librealsense/install-presets.patch
 create mode 100644 pkgs/by-name/li/librealsense/package.nix
 create mode 100644 pkgs/by-name/li/librealsense/py_pybind11_no_external_download.patch
 create mode 100644 pkgs/by-name/mi/miniupnpd/package.nix
 create mode 100644 pkgs/by-name/mt/mtr/package.nix
 create mode 100644 pkgs/by-name/nu/nufraw/nufraw.thumbnailer
 create mode 100644 pkgs/by-name/nu/nufraw/package.nix
 create mode 100644 pkgs/by-name/nw/nwjs/package.nix
 create mode 100644 pkgs/by-name/pa/pantalaimon/package.nix
 create mode 100644 pkgs/by-name/pi/pinegrow/package.nix
 create mode 100644 pkgs/by-name/qu/quarto/package.nix
 create mode 100644 pkgs/by-name/ta/tartube/package.nix
 delete mode 100644 pkgs/development/interpreters/acl2/0001-path-changes-for-nix.patch
 delete mode 100644 pkgs/development/interpreters/acl2/default.nix
 delete mode 100644 pkgs/development/interpreters/acl2/libipasirglucose4/0001-Support-shared-library-build.patch
 delete mode 100644 pkgs/development/interpreters/acl2/libipasirglucose4/default.nix
 delete mode 100644 pkgs/development/libraries/ipu6-camera-hal/default.nix
 delete mode 100644 pkgs/development/libraries/jabcode/default.nix
 delete mode 100644 pkgs/development/libraries/libint/default.nix
 delete mode 100644 pkgs/development/libraries/librealsense/0001-fix-pybind11.patch
 delete mode 100644 pkgs/development/libraries/librealsense/default.nix
 delete mode 100644 pkgs/development/libraries/librealsense/install-presets.patch
 delete mode 100644 pkgs/development/libraries/librealsense/py_pybind11_no_external_download.patch
 delete mode 100644 pkgs/development/libraries/quarto/default.nix
 delete mode 100644 pkgs/development/tools/nwjs/default.nix
 delete mode 100644 pkgs/tools/graphics/graphviz/default.nix
 delete mode 100644 pkgs/tools/networking/miniupnpd/default.nix
 delete mode 100644 pkgs/tools/networking/mtr/default.nix

diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
deleted file mode 100644
index fdcb41335c28..000000000000
--- a/pkgs/applications/editors/pinegrow/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  unzip,
-  udev,
-  nwjs,
-  gcc-unwrapped,
-  autoPatchelfHook,
-  gsettings-desktop-schemas,
-  gtk3,
-  wrapGAppsHook3,
-  makeWrapper,
-  pinegrowVersion ? "7",
-}:
-
-let
-  # major version upgrade requires a new license. So keep version 6 around.
-  versions = {
-    "6" = {
-      version = "6.8";
-      src = fetchurl {
-        url = "https://download.pinegrow.com/PinegrowLinux64.${versions."6".version}.zip";
-        hash = "sha256-gqRmu0VR8Aj57UwYYLKICd4FnYZMhM6pTTSGIY5MLMk=";
-      };
-    };
-    "7" = {
-      version = "7.8";
-      src = fetchurl {
-        url = "https://github.com/Pinegrow/PinegrowReleases/releases/download/pg${
-          builtins.substring 0 4 (versions."7".version)
-        }/PinegrowLinux64.${versions."7".version}.zip";
-        hash = "sha256-tYQfPfzKRwClNwgSoJfMwG3LHhi3O/iFuuwIVHS8OXk=";
-      };
-    };
-  };
-in
-
-stdenv.mkDerivation {
-  pname = "pinegrow";
-  # deactivate auto update, because an old 6.21 version is getting mixed up
-  # see e.g. https://github.com/NixOS/nixpkgs/pull/184460
-  version = versions.${pinegrowVersion}.version; # nixpkgs-update: no auto update
-
-  src = versions.${pinegrowVersion}.src;
-
-  nativeBuildInputs = [
-    unzip
-    autoPatchelfHook
-    makeWrapper
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    udev
-    nwjs
-    gcc-unwrapped
-    gsettings-desktop-schemas
-    gtk3
-  ];
-
-  dontWrapGApps = true;
-  makeWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        gcc-unwrapped.lib
-        gtk3
-        udev
-      ]
-    }"
-    "--prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}"
-  ];
-
-  sourceRoot = ".";
-
-  dontUnpack = true;
-
-  # Extract and copy executable in $out/bin
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/applications $out/bin $out/opt/bin
-    # we can't unzip it in $out/lib, because nw.js will start with
-    # an empty screen. Therefore it will be unzipped in a non-typical
-    # folder and symlinked.
-    unzip -q $src -d $out/opt/pinegrow
-    substituteInPlace $out/opt/pinegrow/Pinegrow.desktop \
-      --replace 'Exec=sh -c "$(dirname %k)/PinegrowLibrary"' 'Exec=sh -c "$out/bin/pinegrow"'
-    mv $out/opt/pinegrow/Pinegrow.desktop $out/share/applications/pinegrow.desktop
-    ln -s $out/opt/pinegrow/PinegrowLibrary $out/bin/pinegrow
-
-    runHook postInstall
-  '';
-
-  # GSETTINGS_SCHEMAS_PATH is not set in installPhase
-  preFixup = ''
-    wrapProgram $out/bin/pinegrow \
-      ''${makeWrapperArgs[@]} \
-      ''${gappsWrapperArgs[@]}
-  '';
-
-  meta = {
-    homepage = "https://pinegrow.com";
-    description = "UI Web Editor";
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = with lib.licenses; [ unfreeRedistributable ];
-    maintainers = with lib.maintainers; [ gador ];
-    mainProgram = "pinegrow";
-  };
-}
diff --git a/pkgs/applications/graphics/nufraw/default.nix b/pkgs/applications/graphics/nufraw/default.nix
deleted file mode 100644
index 7d13351ba0ee..000000000000
--- a/pkgs/applications/graphics/nufraw/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-
-  autoreconfHook,
-  bzip2,
-  cfitsio,
-  exiv2,
-  gettext,
-  gtk2,
-  gtkimageview,
-  lcms2,
-  lensfun,
-  libjpeg,
-  libtiff,
-  perl,
-  pkg-config,
-  zlib,
-
-  addThumbnailer ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nufraw";
-  version = "0.43-3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/nufraw/nufraw-${finalAttrs.version}.tar.gz";
-    sha256 = "0b63qvw9r8kaqw36bk3a9zwxc41h8fr6498indkw4glrj0awqz9c";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gettext
-    perl
-    pkg-config
-  ];
-
-  buildInputs = [
-    bzip2
-    cfitsio
-    exiv2
-    gtk2
-    gtkimageview
-    lcms2
-    lensfun
-    libjpeg
-    libtiff
-    zlib
-  ];
-
-  configureFlags = [
-    "--enable-contrast"
-    "--enable-dst-correction"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing -Wno-error=incompatible-pointer-types -std=gnu17";
-
-  postInstall = lib.optionalString addThumbnailer ''
-    mkdir -p $out/share/thumbnailers
-    substituteAll ${./nufraw.thumbnailer} $out/share/thumbnailers/nufraw.thumbnailer
-  '';
-
-  patches = [
-    # Fixes an upstream issue where headers with templates were included in an extern-C scope
-    # which caused the build to fail
-    (fetchpatch {
-      name = "0001-nufraw-glib-2.70.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/gimp-nufraw/-/raw/3405bc864752dbd04f2d182a21b4108d6cc3aa95/0001-nufraw-glib-2.70.patch";
-      hash = "sha256-XgzgjikWTcqymHa7bKmruNZaeb2/lpN19HXoRUt5rTk=";
-    })
-  ]
-  ++ lib.optionals (lib.versionAtLeast exiv2.version "0.28") [
-    (fetchpatch {
-      name = "0002-exiv2-error.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/gimp-nufraw/-/raw/3405bc864752dbd04f2d182a21b4108d6cc3aa95/0002-exiv2-error.patch";
-      hash = "sha256-40/Wwk1sWiaIWp077EYgP8jFO4k1cvf30heRDMYJw3M=";
-    })
-  ];
-
-  meta = {
-    homepage = "https://nufraw.sourceforge.io/";
-    description = "Utility to read and manipulate raw images from digital cameras";
-    longDescription = ''
-      A new version of the popular raw digital images manipulator ufraw.
-      Forks from the version 0.23 of ufraw (that's why the first nufraw version is the 0.24).
-      Nufraw offers the same features (gimp plugin, batch, ecc) and the same quality of
-      ufraw in a brand new improved user interface.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ asbachb ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/graphics/nufraw/nufraw.thumbnailer b/pkgs/applications/graphics/nufraw/nufraw.thumbnailer
deleted file mode 100644
index 34b2adc43aee..000000000000
--- a/pkgs/applications/graphics/nufraw/nufraw.thumbnailer
+++ /dev/null
@@ -1,4 +0,0 @@
-[Thumbnailer Entry]
-TryExec=@out@/bin/nufraw-batch
-Exec=@out@/bin/nufraw-batch --silent --size %s --out-type=png --noexif --output=%o --embedded-image %i
-MimeType=image/x-canon-cr2;image/x-canon-crw;image/x-minolta-mrw;image/x-nikon-nef;image/x-pentax-pef;image/x-panasonic-rw2;image/x-panasonic-raw2;image/x-samsung-srw;image/x-olympus-orf;image/x-sony-arw
diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
deleted file mode 100644
index d4dccd139d94..000000000000
--- a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchFromGitHub,
-  installShellFiles,
-  nixosTests,
-  enableDbusUi ? true,
-  wrapGAppsHook3,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pantalaimon";
-  version = "0.10.6";
-  pyproject = true;
-
-  # pypi tarball miss tests
-  src = fetchFromGitHub {
-    owner = "matrix-org";
-    repo = "pantalaimon";
-    rev = version;
-    hash = "sha256-g+ZWarZnjlSOpD75yf53Upqj1qDlil7pdbfEsMAsjh0=";
-  };
-
-  build-system = [
-    installShellFiles
-  ]
-  ++ (with python3Packages; [
-    setuptools
-  ]);
-
-  pythonRelaxDeps = [
-    "matrix-nio"
-  ];
-
-  dependencies =
-    with python3Packages;
-    [
-      aiohttp
-      attrs
-      cachetools
-      click
-      janus
-      keyring
-      logbook
-      (matrix-nio.override { withOlm = true; })
-      peewee
-      platformdirs
-      prompt-toolkit
-    ]
-    ++ lib.optionals enableDbusUi optional-dependencies.ui;
-
-  optional-dependencies.ui = with python3Packages; [
-    dbus-python
-    notify2
-    pygobject3
-    pydbus
-  ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      aioresponses
-      faker
-      pytest-aiohttp
-      pytestCheckHook
-    ]
-    ++ lib.concatAttrValues optional-dependencies;
-
-  nativeBuildInputs = lib.optionals enableDbusUi [
-    wrapGAppsHook3
-  ];
-
-  dontWrapGApps = enableDbusUi;
-  makeWrapperArgs = lib.optionals enableDbusUi [
-    "\${gappsWrapperArgs[@]}"
-  ];
-
-  # darwin has difficulty communicating with server, fails some integration tests
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  postInstall = ''
-    installManPage docs/man/*.[1-9]
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) pantalaimon;
-  };
-
-  meta = {
-    description = "End-to-end encryption aware Matrix reverse proxy daemon";
-    homepage = "https://github.com/matrix-org/pantalaimon";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ valodim ];
-  };
-}
diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
deleted file mode 100644
index 1b5fdbd9d8b6..000000000000
--- a/pkgs/applications/science/physics/crystfel/default.nix
+++ /dev/null
@@ -1,302 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchFromGitHub,
-  fetchpatch,
-  fetchzip,
-  cmake,
-  lz4,
-  gfortran,
-  bzip2,
-  hdf5,
-  gsl,
-  unzip,
-  makeWrapper,
-  zlib,
-  meson,
-  ninja,
-  pandoc,
-  eigen,
-  pkg-config,
-  wrapGAppsHook3,
-  flex,
-  bison,
-  doxygen,
-  opencl-headers,
-  ncurses,
-  msgpack-c,
-  fftw,
-  zeromq,
-  ocl-icd,
-  gtk3,
-  gdk-pixbuf,
-  argp-standalone,
-  withGui ? true,
-  withBitshuffle ? true,
-}:
-
-let
-  libccp4 = stdenv.mkDerivation rec {
-    pname = "libccp4";
-    version = "8.0.0";
-    src = fetchurl {
-      url = "https://ftp.ccp4.ac.uk/opensource/libccp4-${version}.tar.gz";
-      hash = "sha256-y4E66GYSoIZjKd6rfO6W6sVz2BvlskA0HUD5rVMi/y0=";
-    };
-    nativeBuildInputs = [
-      meson
-      ninja
-    ];
-    buildInputs = [
-      hdf5
-      gsl
-    ];
-
-    configureFlags = [ "FFLAGS=-fallow-argument-mismatch" ];
-
-    # libccp4 tries to read syminfo.lib by looking at an environment variable, which hinders reproducibility.
-    # We hard-code this by providing a little patch and then passing the absolute path to syminfo.lib as a
-    # preprocessor flag.
-    env.NIX_CFLAGS_COMPILE = "-DNIX_PROVIDED_SYMOP_FILE=\"${placeholder "out"}/share/ccp4/syminfo.lib\"";
-
-    patches = [
-      ./libccp4-use-hardcoded-syminfo-lib.patch
-    ];
-
-    postPatch =
-      let
-        mesonPatch = fetchzip {
-          url = "https://wrapdb.mesonbuild.com/v2/libccp4c_8.0.0-1/get_patch#somefile.zip";
-          hash = "sha256-ohskfKh+972Pl56KtwAeWwHtAaAFNpCzz5vZBAI/vdU=";
-        };
-      in
-      ''
-        cp ${mesonPatch}/meson.build .
-
-        substituteInPlace ccp4/library_utils.c \
-          --replace-fail "  int putenv ();" "  int putenv (char *);"
-      '';
-  };
-  # This is the statically-linked, pre-built binary of mosflm. Compiling it ourselves turns out to be very difficult
-  # since the build process is very hard-coded for a specific machine, architecture, and libraries.
-  mosflm =
-    let
-      version = "7.4.0";
-      src =
-        if stdenv.hostPlatform.isDarwin then
-          fetchurl {
-            url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
-              builtins.replaceStrings [ "." ] [ "" ] version
-            }/downloads/imosflm-${version}-osx-64.zip";
-            hash = "sha256-0sXgA3zSIjhy9+zTiv+K/51yZsIgGorMtKVjdRjW+AM=";
-          }
-        else
-          fetchurl {
-            url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
-              builtins.replaceStrings [ "." ] [ "" ] version
-            }/downloads/imosflm-${version}-linux-64.zip";
-            hash = "sha256-2we0K09W31LKgn9SHLGti50EA/zhbX+CWWuQGCSKW18=";
-          };
-    in
-    stdenv.mkDerivation {
-      pname = "mosflm";
-
-      inherit version src;
-
-      dontBuild = true;
-
-      nativeBuildInputs = [
-        unzip
-        makeWrapper
-      ];
-
-      # mosflm statically links against its own libccp4, which as the syminfo.lib environment variable problem.
-      # Here, we circumvent it by creating a little wrapper script that calls mosflm after setting the SYMINFO variable.
-      installPhase = ''
-        mkdir -p $out/bin
-        cp bin/mosflm $out/bin/mosflm-raw
-        makeWrapper $out/bin/mosflm-raw $out/bin/mosflm --set SYMINFO ${libccp4}/share/syminfo.lib --add-flags -n
-      '';
-    };
-
-  xgandalf = stdenv.mkDerivation rec {
-    pname = "xgandalf";
-    version = "c6c5003ff1086e8c0fb5313660b4f02f3a3aab7b";
-    src = fetchurl {
-      url = "https://gitlab.desy.de/thomas.white/xgandalf/-/archive/${version}/xgandalf-${version}.tar.gz";
-      hash = "sha256-/uZlBwAINSoYqgLQFTMz8rS1Rpadu79JkO6Bu/+Nx9E=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      pkg-config
-      ninja
-    ];
-    buildInputs = [ eigen ];
-  };
-
-  pinkIndexer = stdenv.mkDerivation rec {
-    pname = "pinkindexer";
-    version = "15caa21191e27e989b750b29566e4379bc5cd21a";
-    src = fetchurl {
-      url = "https://gitlab.desy.de/thomas.white/pinkindexer/-/archive/${version}/pinkindexer-${version}.tar.gz";
-      hash = "sha256-v/SCJiHAV05Lc905y/dE8uBXlW+lLX9wau4XORYdbQg=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      pkg-config
-      ninja
-    ];
-    buildInputs = [ eigen ];
-  };
-
-  fdip = stdenv.mkDerivation rec {
-    pname = "fdip";
-    version = "5628fedddd79323b4b26df9b85e9543d83286d4c";
-    src = fetchurl {
-      url = "https://gitlab.desy.de/thomas.white/fdip/-/archive/${version}/fdip-${version}.tar.gz";
-      hash = "sha256-EaihnW7p//ecgMn+KKlfmBeXrnAqs+HdhN+ovuSrtiQ=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      ninja
-      pkg-config
-    ];
-    buildInputs = [ eigen ];
-  };
-
-  hdf5-external-filter-plugins = stdenv.mkDerivation {
-    pname = "HDF5-External-Filter-Plugins";
-    version = "0.1.0";
-    src = fetchFromGitHub {
-      owner = "nexusformat";
-      repo = "HDF5-External-Filter-Plugins";
-      rev = "49e3b65eca772bca77af13ba047d8b577673afba";
-      hash = "sha256-bEzfWdZuHmb0PDzCqy8Dey4tLtq+4coO0sT0GzqrTYI=";
-    };
-
-    patches = [
-      (fetchpatch {
-        url = "https://github.com/spanezz/HDF5-External-Filter-Plugins/commit/6b337fe36da97a3ef72354393687ce3386c0709d.patch";
-        hash = "sha256-wnBEdL/MjEyRHPwaVtuhzY+DW1AFeaUQUmIXh+JaRHo=";
-      })
-    ];
-
-    postPatch = ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail "cmake_minimum_required(VERSION 3.0.0)" \
-                       "cmake_minimum_required(VERSION 3.10)"
-    '';
-
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [
-      hdf5
-      lz4
-      bzip2
-    ];
-
-    cmakeFlags = [
-      "-DENABLE_BITSHUFFLE_PLUGIN=yes"
-      "-DENABLE_LZ4_PLUGIN=yes"
-      "-DENABLE_BZIP2_PLUGIN=yes"
-    ];
-  };
-
-  millepede-ii = stdenv.mkDerivation rec {
-    pname = "millepede-ii";
-    version = "04-13-06";
-    src = fetchurl {
-      url = "https://gitlab.desy.de/claus.kleinwort/millepede-ii/-/archive/V${version}/millepede-ii-V${version}.tar.gz";
-      hash = "sha256-aFoo8AGBsUEN2u3AmnSpTqJ6JeNV6j9vkAFTZ34I+sI=";
-    };
-
-    nativeBuildInputs = [ gfortran ];
-    buildInputs = [ zlib ];
-
-    makeFlags = [ "PREFIX=$(out)" ];
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "crystfel";
-  version = "0.12.0";
-  src = fetchurl {
-    url = "https://www.desy.de/~twhite/crystfel/crystfel-${version}.tar.gz";
-    sha256 = "sha256-H/caXhsIdgsiat3UTi1QMF9J22dtyEB6YEIn9f8wWB4=";
-  };
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    flex
-    bison
-    doxygen
-    opencl-headers
-    makeWrapper
-  ]
-  ++ lib.optionals withGui [ wrapGAppsHook3 ];
-  buildInputs = [
-    hdf5
-    gsl
-    ncurses
-    msgpack-c
-    fftw
-    fdip
-    zeromq
-    ocl-icd
-    libccp4
-    mosflm
-    pinkIndexer
-    xgandalf
-    pandoc
-  ]
-  ++ lib.optionals withGui [
-    gtk3
-    gdk-pixbuf
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    argp-standalone
-  ]
-  ++ lib.optionals withBitshuffle [ hdf5-external-filter-plugins ];
-
-  patches = [
-    # on darwin at least, we need to link to a separate argp library;
-    # this patch adds a test for this and the necessary linker options
-    ./link-to-argp-standalone-if-needed.patch
-  ];
-
-  # CrystFEL calls mosflm by searching PATH for it. We could've create a wrapper script that sets the PATH, but
-  # we'd have to do that for every CrystFEL executable (indexamajig, crystfel, partialator). Better to just
-  # hard-code mosflm's path once.
-  postPatch = ''
-    sed -i -e 's#execlp("mosflm"#execl("${mosflm}/bin/mosflm"#' libcrystfel/src/indexers/mosflm.c;
-  '';
-
-  postInstall = lib.optionalString withBitshuffle ''
-    for file in $out/bin/*; do
-      wrapProgram $file \
-        --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins \
-        --prefix PATH ":" ${lib.makeBinPath [ millepede-ii ]}
-    done
-  '';
-
-  meta = {
-    description = "Data processing for serial crystallography";
-    longDescription = ''
-      CrystFEL is a suite of programs for processing (and simulating) Bragg diffraction data from "serial crystallography" experiments, often (but not always) performed using an X-ray Free-Electron Laser. Compared to rotation data, some of the particular characteristics of such data which call for a specialised software suite are:
-
-      - The sliced, rather than integrated, measurement of intensity data. Many, if not all reflections are partially integrated.
-      - Many patterns (thousands) are required - high throughput is needed.
-      - The crystal orientations in each pattern are random and uncorrelated.
-      - Merging into lower symmetry point groups may require the resolution of indexing ambiguities.'';
-    homepage = "https://www.desy.de/~twhite/crystfel/";
-    changelog = "https://www.desy.de/~twhite/crystfel/changes.html";
-    downloadPage = "https://www.desy.de/~twhite/crystfel/download.html";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ pmiddend ];
-    platforms = lib.platforms.unix;
-  };
-
-}
diff --git a/pkgs/applications/science/physics/crystfel/libccp4-use-hardcoded-syminfo-lib.patch b/pkgs/applications/science/physics/crystfel/libccp4-use-hardcoded-syminfo-lib.patch
deleted file mode 100644
index 1806d9b2b9da..000000000000
--- a/pkgs/applications/science/physics/crystfel/libccp4-use-hardcoded-syminfo-lib.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/ccp4/csymlib.c b/ccp4/csymlib.c
-index 76bc70b..3616121 100644
---- a/ccp4/csymlib.c
-+++ b/ccp4/csymlib.c
-@@ -136,25 +136,7 @@ CCP4SPG *ccp4spg_load_spacegroup(const int numspg, const int ccp4numspg,
-     }
-   }
- 
--  /* Open the symop file: */
--  if (!(symopfile = getenv("SYMINFO"))) {
--    if (debug)
--      printf("Environment variable SYMINFO not set ... guessing location of symmetry file. \n");
--    if (!(ccp4dir = getenv("CLIBD"))) {
--      printf("Environment variable CLIBD not set ... big trouble! \n");
--      return NULL;
--    }
--
--    symopfile = ccp4_utils_malloc((strlen(ccp4dir)+22)*sizeof(char));
--    strcpy(symopfile,ccp4_utils_joinfilenames(ccp4dir,"syminfo.lib"));
--    symopfile[strlen(ccp4dir)+21] = '\0';
--    ccp4printf(1," SYMINFO file set to %s \n",symopfile);
--  } else {
--    if (debug) {
--      ccp4printf(1,"\n Spacegroup information obtained from library file: \n");
--      ccp4printf(1," Logical Name: SYMINFO   Filename: %s\n\n",symopfile);
--    }
--  }
-+  symopfile = NIX_PROVIDED_SYMOP_FILE;
- 
-   filein = fopen(symopfile,"r");
-   if (!filein) {
-@@ -162,8 +144,6 @@ CCP4SPG *ccp4spg_load_spacegroup(const int numspg, const int ccp4numspg,
-     return NULL;
-   }
- 
--  if (!(getenv("SYMINFO"))) free(symopfile);
--
-   parser = ccp4_parse_start(20);
-   if (parser == NULL) 
-     ccp4_signal(CSYM_ERRNO(CSYMERR_ParserFail),"ccp4spg_load_spacegroup",NULL);
diff --git a/pkgs/applications/science/physics/crystfel/link-to-argp-standalone-if-needed.patch b/pkgs/applications/science/physics/crystfel/link-to-argp-standalone-if-needed.patch
deleted file mode 100644
index 7c3b2b330dd9..000000000000
--- a/pkgs/applications/science/physics/crystfel/link-to-argp-standalone-if-needed.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/meson.build b/meson.build
-index e9bea380..53e4373e 100644
---- a/meson.build
-+++ b/meson.build
-@@ -206,10 +206,16 @@ if asapodep.found()
-   indexamajig_sources += ['src/im-asapo.c']
- endif
- 
-+if build_machine.system() == 'darwin' or build_machine.system() == 'freebsd' or not cc.links('#include <argp.h>\nstatic error_t parse_opt (int key, char *arg, struct argp_state *state) { argp_usage(state); return 0; }; void main() {}')
-+    argpdep = cc.find_library('argp')
-+else
-+    argpdep = dependency('', required : false)
-+endif
-+
- indexamajig = executable('indexamajig', indexamajig_sources,
-                          dependencies: [mdep, rtdep, libcrystfeldep, gsldep,
-                                         pthreaddep, zmqdep, asapodep, asapoproddep,
--                                        fftwdep, cjsondep],
-+                                        fftwdep, cjsondep, argpdep],
-                          install: true,
-                          install_rpath: crystfel_rpath)
- 
diff --git a/pkgs/applications/video/tartube/default.nix b/pkgs/applications/video/tartube/default.nix
deleted file mode 100644
index ef09ad9d26b3..000000000000
--- a/pkgs/applications/video/tartube/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gdk-pixbuf,
-  gobject-introspection,
-  gtk3,
-  libnotify,
-  pango,
-  python3Packages,
-  wrapGAppsHook3,
-  youtube-dl,
-  glib,
-  ffmpeg,
-  aria2,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "tartube";
-  version = "2.5.164";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "axcore";
-    repo = "tartube";
-    tag = "v${version}";
-    sha256 = "sha256-PPvbdxxGUYUKL+5exO5+iO5ObJgjzFejZIIDA17hvYo=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    wrapGAppsHook3
-  ];
-
-  strictDeps = false;
-
-  propagatedBuildInputs = with python3Packages; [
-    moviepy
-    pygobject3
-    pyxdg
-    requests
-    feedparser
-    playsound
-    ffmpeg
-    matplotlib
-    aria2
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    gtk3
-    glib
-    libnotify
-    pango
-  ];
-
-  postPatch = ''
-    sed -i "/^\s*'pgi',$/d" setup.py
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/{man/man1,applications,pixmaps}
-    cp pack/tartube.1 $out/share/man/man1
-    cp pack/tartube.desktop $out/share/applications
-    cp pack/tartube.{png,xpm} $out/share/pixmaps
-  '';
-
-  doCheck = false;
-
-  makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ youtube-dl ]}"
-  ];
-
-  meta = {
-    description = "GUI front-end for youtube-dl";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ mkg20001 ];
-    homepage = "https://tartube.sourceforge.io/";
-    mainProgram = "tartube";
-  };
-}
diff --git a/pkgs/by-name/ac/acl2/0001-path-changes-for-nix.patch b/pkgs/by-name/ac/acl2/0001-path-changes-for-nix.patch
new file mode 100644
index 000000000000..f87b389ff09b
--- /dev/null
+++ b/pkgs/by-name/ac/acl2/0001-path-changes-for-nix.patch
@@ -0,0 +1,56 @@
+From 2c7829aec41f6915bda2a23af57f0b39b075a70b Mon Sep 17 00:00:00 2001
+From: C4 Patino <c4patino@gmail.com>
+Date: Wed, 3 Sep 2025 22:43:05 -0500
+Subject: [PATCH] path changes for nix
+
+---
+ books/build/features.sh                                     | 1 +
+ books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp          | 6 +-----
+ .../bundle/software/cl+ssl-20231021-git/src/reload.lisp     | 2 ++
+ 3 files changed, 4 insertions(+), 5 deletions(-)
+
+diff --git a/books/build/features.sh b/books/build/features.sh
+index 20ef1f1cc7..e8a16396e3 100755
+--- a/books/build/features.sh
++++ b/books/build/features.sh
+@@ -125,6 +125,7 @@ EOF
+ fi
+ 
+ echo "Determining whether an ipasir shared library is installed" 1>&2
++IPASIR_SHARED_LIBRARY=${IPASIR_SHARED_LIBRARY:-@libipasir@}
+ if check_ipasir; then
+     cat >> Makefile-features <<EOF
+ export OS_HAS_IPASIR ?= 1
+diff --git a/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp b/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp
+index 762e4ad4c0..abc95d0ad8 100644
+--- a/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp
++++ b/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp
+@@ -30,11 +30,7 @@
+ 
+ (er-let* ((libname (acl2::getenv$ "IPASIR_SHARED_LIBRARY" acl2::*the-live-state*)))
+   (handler-case
+-      (cffi::load-foreign-library
+-       (or libname
+-           (cw "WARNING: $IPASIR_SHARED_LIBRARY not specified, ~
+-                defaulting to \"libipasirglucose4.so\"")
+-           "libipasirglucose4.so"))
++(cffi::load-foreign-library (or libname "@libipasir@"))
+     (error () (er hard? 'load-ipasir-shardlib-raw
+                   "Couldn't load ipasir shared library from ~s0."
+                   libname))))
+diff --git a/books/quicklisp/bundle/software/cl+ssl-20231021-git/src/reload.lisp b/books/quicklisp/bundle/software/cl+ssl-20231021-git/src/reload.lisp
+index 05ab8837d0..fb60937580 100644
+--- a/books/quicklisp/bundle/software/cl+ssl-20231021-git/src/reload.lisp
++++ b/books/quicklisp/bundle/software/cl+ssl-20231021-git/src/reload.lisp
+@@ -14,6 +14,8 @@
+ ;;;     put this directly into ffi.lisp
+ 
+ (in-package :cl+ssl)
++(cl+ssl/config:define-libssl-path "@libssl@")
++(cl+ssl/config:define-libcrypto-path "@libcrypto@")
+ 
+ ;; The default OS-X libssl seems have had insufficient crypto algos
+ ;; (missing TLSv1_[1,2]_XXX methods,
+-- 
+2.50.1
+
diff --git a/pkgs/by-name/ac/acl2/libipasirglucose4/0001-Support-shared-library-build.patch b/pkgs/by-name/ac/acl2/libipasirglucose4/0001-Support-shared-library-build.patch
new file mode 100644
index 000000000000..c78fa1ab925a
--- /dev/null
+++ b/pkgs/by-name/ac/acl2/libipasirglucose4/0001-Support-shared-library-build.patch
@@ -0,0 +1,46 @@
+From 0f48e046f44624f4d4d8255ac5bd26397a38f16c Mon Sep 17 00:00:00 2001
+From: Keshav Kini <keshav.kini@gmail.com>
+Date: Sun, 23 Feb 2020 14:09:30 -0800
+Subject: [PATCH] Support shared library build
+
+Patch taken from [the ACL2 Books documentation][1].
+
+- Add " -fPIC" to the CXXFLAGS to build position-independent code,
+  required for shared libraries.
+
+- Add the line "export CXXFLAGS" below the setting of CXXFLAGS, so that
+  those flags apply to the recursive make of the core solver library.
+
+- Fix a typo: replace the occurrence of "CXXLAGS" with "CXXFLAGS".
+
+[1]: http://www.cs.utexas.edu/users/moore/acl2/v8-2/combined-manual/index.html?topic=IPASIR____BUILDING-AN-IPASIR-SOLVER-LIBRARY
+---
+ makefile | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/makefile b/makefile
+index 07121de..4e85c4b 100755
+--- a/makefile
++++ b/makefile
+@@ -29,7 +29,8 @@ TARGET=libipasir$(SIG).a
+ 
+ CXX=g++  
+ 
+-CXXFLAGS= -g -std=c++11 -Wall -DNDEBUG -O3
++CXXFLAGS= -g -std=c++11 -Wall -DNDEBUG -O3 -fPIC
++export CXXFLAGS
+ 
+ #-----------------------------------------------------------------------#
+ #- REQUIRED TOP RULES --------------------------------------------------#
+@@ -67,7 +68,7 @@ libipasir$(SIG).a: .FORCE
+ #-----------------------------------------------------------------------#
+ 
+ ipasir$(NAME)glue.o: ipasir$(NAME)glue.cc ipasir.h makefile
+-	$(CXX) -g  -std=c++11 $(CXXLAGS) \
++	$(CXX) -g  -std=c++11 $(CXXFLAGS) \
+ 	  -DVERSION=\"$(VERSION)\" \
+ 	  -I$(DIR) -I$(DIR)/core -c ipasir$(NAME)glue.cc
+ 
+-- 
+2.23.1
+
diff --git a/pkgs/by-name/ac/acl2/libipasirglucose4/default.nix b/pkgs/by-name/ac/acl2/libipasirglucose4/default.nix
new file mode 100644
index 000000000000..e52e45ee1a03
--- /dev/null
+++ b/pkgs/by-name/ac/acl2/libipasirglucose4/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zlib,
+  unzip,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libipasirglucose4";
+  # This library has no version number AFAICT (beyond generally being based on
+  # Glucose 4.x), but it was submitted to the 2017 SAT competition so let's use
+  # that as the version number, I guess.
+  version = "2017";
+
+  libname = pname + stdenv.hostPlatform.extensions.sharedLibrary;
+
+  src = fetchurl {
+    url = "https://baldur.iti.kit.edu/sat-competition-2017/solvers/incremental/glucose-ipasir.zip";
+    sha256 = "0xchgady9vwdh8frmc8swz6va53igp2wj1y9sshd0g7549n87wdj";
+  };
+  nativeBuildInputs = [ unzip ];
+
+  buildInputs = [ zlib ];
+
+  sourceRoot = "sat/glucose4";
+  patches = [ ./0001-Support-shared-library-build.patch ];
+
+  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
+
+  postBuild = ''
+    $CXX -shared -o ${libname} \
+        ${lib.optionalString (!stdenv.cc.isClang) "-Wl,-soname,${libname}"} \
+        ipasirglucoseglue.o libipasirglucose4.a
+  '';
+
+  installPhase = ''
+    install -D ${libname} $out/lib/${libname}
+  '';
+
+  meta = {
+    description = "Shared library providing IPASIR interface to the Glucose SAT solver";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ kini ];
+  };
+}
diff --git a/pkgs/by-name/ac/acl2/package.nix b/pkgs/by-name/ac/acl2/package.nix
new file mode 100644
index 000000000000..78929aaf06ae
--- /dev/null
+++ b/pkgs/by-name/ac/acl2/package.nix
@@ -0,0 +1,208 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  runCommandLocal,
+  makeWrapper,
+  replaceVars,
+  sbcl,
+  which,
+  perl,
+  hostname,
+  openssl,
+  glucose,
+  minisat,
+  abc-verifier,
+  z3,
+  python3,
+  certifyBooks ? true,
+}@args:
+
+let
+  # Disable immobile space so we don't run out of memory on large books, and
+  # supply 2GB of dynamic space to avoid exhausting the heap while building the
+  # ACL2 system itself; see
+  # https://www.cs.utexas.edu/users/moore/acl2/current/HTML/installation/requirements.html#Obtaining-SBCL
+  sbcl' = args.sbcl.overrideAttrs { disableImmobileSpace = true; };
+  sbcl = runCommandLocal args.sbcl.name { nativeBuildInputs = [ makeWrapper ]; } ''
+    makeWrapper ${sbcl'}/bin/sbcl $out/bin/sbcl \
+      --add-flags "--dynamic-space-size 2000"
+  '';
+
+in
+stdenv.mkDerivation rec {
+  pname = "acl2";
+  version = "8.6";
+
+  src = fetchFromGitHub {
+    owner = "acl2-devel";
+    repo = "acl2-devel";
+    rev = version;
+    sha256 = "sha256-fF9bbEacwCHP1m/eVgFrTD4Ne7L2mzq0K9vJ1tiy9go=";
+  };
+
+  # You can swap this out with any other IPASIR implementation at
+  # build time by using overrideAttrs (make sure the derivation you
+  # use has a "libname" attribute so we can plug it into the patch
+  # below).  Or, you can override it at runtime by setting the
+  # $IPASIR_SHARED_LIBRARY environment variable.
+  libipasir = callPackage ./libipasirglucose4 { };
+
+  patches = [
+    # The upstream fix for the input-files macro regression
+    (fetchpatch {
+      url = "https://github.com/acl2/acl2/commit/be39e7835f1c68008c17188d2f65eeaef61632fa.patch";
+      hash = "sha256-pZ/r0vlyJz7ymYfrVtHDxsLdw0M/MJStBH42ZLO7Fs4=";
+    })
+
+    (replaceVars ./0001-path-changes-for-nix.patch {
+      libipasir = "${libipasir}/lib/${libipasir.libname}";
+      libssl = "${lib.getLib openssl}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}";
+      libcrypto = "${lib.getLib openssl}/lib/libcrypto${stdenv.hostPlatform.extensions.sharedLibrary}";
+    })
+  ];
+
+  # We need the timestamps on the source tree to be stable for certification to
+  # work properly, so reset them here as necessary after patching
+  postPatch = ''
+    find . -type f -newer "$src" -execdir touch -r "$src" {} +
+  '';
+
+  nativeBuildInputs = lib.optional certifyBooks makeWrapper;
+
+  buildInputs = [
+    # ACL2 itself only needs a Common Lisp compiler/interpreter:
+    sbcl
+  ]
+  ++ lib.optionals certifyBooks [
+    # To build community books, we need Perl and a couple of utilities:
+    which
+    perl
+    hostname
+    # Some of the books require one or more of these external tools:
+    glucose
+    minisat
+    abc-verifier
+    libipasir
+    z3
+    (python3.withPackages (ps: [ ps.z3-solver ]))
+  ];
+
+  # NOTE: Parallel building can be memory-intensive depending on the number of
+  # concurrent jobs.  For example, this build has been seen to use >120GB of
+  # RAM on an 85 core machine.
+  enableParallelBuilding = true;
+
+  preConfigure = ''
+    # When certifying books, ACL2 doesn't like $HOME not existing.
+    export HOME=$(pwd)/fake-home
+  ''
+  + lib.optionalString certifyBooks ''
+    # Some books also care about $USER being nonempty.
+    export USER=nobody
+  '';
+
+  postConfigure = ''
+    # ACL2 and its books need to be built in place in the out directory because
+    # the proof artifacts are not relocatable. Since ACL2 mostly expects
+    # everything to exist in the original source tree layout, we put it in
+    # $out/share/${pname} and create symlinks in $out/bin as necessary.
+    mkdir -p $out/share/${pname}
+    cp -pR . $out/share/${pname}
+    cd $out/share/${pname}
+  '';
+
+  preBuild = "mkdir -p $HOME";
+  makeFlags = [
+    "LISP=${sbcl}/bin/sbcl"
+    "ACL2_MAKE_LOG=NONE"
+  ];
+
+  doCheck = true;
+  checkTarget = "mini-proveall";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    ln -s $out/share/${pname}/saved_acl2           $out/bin/${pname}
+  ''
+  + lib.optionalString certifyBooks ''
+    ln -s $out/share/${pname}/books/build/cert.pl  $out/bin/${pname}-cert
+    ln -s $out/share/${pname}/books/build/clean.pl $out/bin/${pname}-clean
+  '';
+
+  preDistPhases = [ (if certifyBooks then "certifyBooksPhase" else "removeBooksPhase") ];
+
+  certifyBooksPhase = ''
+    # Certify the community books
+    pushd $out/share/${pname}/books
+    makeFlags="ACL2=$out/share/${pname}/saved_acl2"
+    buildFlags="all"
+    buildPhase
+
+    # Clean up some stuff to save space
+    find -name '*@useless-runes.lsp' -execdir rm {} +  # saves ~1GB of space
+    find -name '*.cert.out' -execdir gzip {} +         # saves ~400MB of space
+
+    popd
+  '';
+
+  removeBooksPhase = ''
+    # Delete the community books
+    rm -rf $out/share/${pname}/books
+  '';
+
+  meta = {
+    description = "Interpreter and prover for a Lisp dialect";
+    mainProgram = "acl2";
+    longDescription = ''
+      ACL2 is a logic and programming language in which you can model computer
+      systems, together with a tool to help you prove properties of those
+      models. "ACL2" denotes "A Computational Logic for Applicative Common
+      Lisp".
+
+      ACL2 is part of the Boyer-Moore family of provers, for which its authors
+      have received the 2005 ACM Software System Award.
+
+      This package installs the main ACL2 executable ${pname}, as well as the
+      build tools cert.pl and clean.pl, renamed to ${pname}-cert and
+      ${pname}-clean.
+
+    ''
+    + (
+      if certifyBooks then
+        ''
+          The community books are also included and certified with the `make
+          everything` target.
+        ''
+      else
+        ''
+          The community books are not included in this package.
+        ''
+    );
+    homepage = "https://www.cs.utexas.edu/users/moore/acl2/";
+    downloadPage = "https://github.com/acl2-devel/acl2-devel/releases";
+    license =
+      with lib.licenses;
+      [
+        # ACL2 itself is bsd3
+        bsd3
+      ]
+      ++ lib.optionals certifyBooks [
+        # The community books are mostly bsd3 or mit but with a few
+        # other things thrown in.
+        mit
+        gpl2
+        llgpl21
+        cc0
+        publicDomain
+        unfreeRedistributable
+      ];
+    maintainers = with lib.maintainers; [
+      kini
+      raskin
+    ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch b/pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch
new file mode 100644
index 000000000000..1806d9b2b9da
--- /dev/null
+++ b/pkgs/by-name/cr/crystfel/libccp4-use-hardcoded-syminfo-lib.patch
@@ -0,0 +1,40 @@
+diff --git a/ccp4/csymlib.c b/ccp4/csymlib.c
+index 76bc70b..3616121 100644
+--- a/ccp4/csymlib.c
++++ b/ccp4/csymlib.c
+@@ -136,25 +136,7 @@ CCP4SPG *ccp4spg_load_spacegroup(const int numspg, const int ccp4numspg,
+     }
+   }
+ 
+-  /* Open the symop file: */
+-  if (!(symopfile = getenv("SYMINFO"))) {
+-    if (debug)
+-      printf("Environment variable SYMINFO not set ... guessing location of symmetry file. \n");
+-    if (!(ccp4dir = getenv("CLIBD"))) {
+-      printf("Environment variable CLIBD not set ... big trouble! \n");
+-      return NULL;
+-    }
+-
+-    symopfile = ccp4_utils_malloc((strlen(ccp4dir)+22)*sizeof(char));
+-    strcpy(symopfile,ccp4_utils_joinfilenames(ccp4dir,"syminfo.lib"));
+-    symopfile[strlen(ccp4dir)+21] = '\0';
+-    ccp4printf(1," SYMINFO file set to %s \n",symopfile);
+-  } else {
+-    if (debug) {
+-      ccp4printf(1,"\n Spacegroup information obtained from library file: \n");
+-      ccp4printf(1," Logical Name: SYMINFO   Filename: %s\n\n",symopfile);
+-    }
+-  }
++  symopfile = NIX_PROVIDED_SYMOP_FILE;
+ 
+   filein = fopen(symopfile,"r");
+   if (!filein) {
+@@ -162,8 +144,6 @@ CCP4SPG *ccp4spg_load_spacegroup(const int numspg, const int ccp4numspg,
+     return NULL;
+   }
+ 
+-  if (!(getenv("SYMINFO"))) free(symopfile);
+-
+   parser = ccp4_parse_start(20);
+   if (parser == NULL) 
+     ccp4_signal(CSYM_ERRNO(CSYMERR_ParserFail),"ccp4spg_load_spacegroup",NULL);
diff --git a/pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch b/pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch
new file mode 100644
index 000000000000..7c3b2b330dd9
--- /dev/null
+++ b/pkgs/by-name/cr/crystfel/link-to-argp-standalone-if-needed.patch
@@ -0,0 +1,22 @@
+diff --git a/meson.build b/meson.build
+index e9bea380..53e4373e 100644
+--- a/meson.build
++++ b/meson.build
+@@ -206,10 +206,16 @@ if asapodep.found()
+   indexamajig_sources += ['src/im-asapo.c']
+ endif
+ 
++if build_machine.system() == 'darwin' or build_machine.system() == 'freebsd' or not cc.links('#include <argp.h>\nstatic error_t parse_opt (int key, char *arg, struct argp_state *state) { argp_usage(state); return 0; }; void main() {}')
++    argpdep = cc.find_library('argp')
++else
++    argpdep = dependency('', required : false)
++endif
++
+ indexamajig = executable('indexamajig', indexamajig_sources,
+                          dependencies: [mdep, rtdep, libcrystfeldep, gsldep,
+                                         pthreaddep, zmqdep, asapodep, asapoproddep,
+-                                        fftwdep, cjsondep],
++                                        fftwdep, cjsondep, argpdep],
+                          install: true,
+                          install_rpath: crystfel_rpath)
+ 
diff --git a/pkgs/by-name/cr/crystfel/package.nix b/pkgs/by-name/cr/crystfel/package.nix
new file mode 100644
index 000000000000..1b5fdbd9d8b6
--- /dev/null
+++ b/pkgs/by-name/cr/crystfel/package.nix
@@ -0,0 +1,302 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+  fetchpatch,
+  fetchzip,
+  cmake,
+  lz4,
+  gfortran,
+  bzip2,
+  hdf5,
+  gsl,
+  unzip,
+  makeWrapper,
+  zlib,
+  meson,
+  ninja,
+  pandoc,
+  eigen,
+  pkg-config,
+  wrapGAppsHook3,
+  flex,
+  bison,
+  doxygen,
+  opencl-headers,
+  ncurses,
+  msgpack-c,
+  fftw,
+  zeromq,
+  ocl-icd,
+  gtk3,
+  gdk-pixbuf,
+  argp-standalone,
+  withGui ? true,
+  withBitshuffle ? true,
+}:
+
+let
+  libccp4 = stdenv.mkDerivation rec {
+    pname = "libccp4";
+    version = "8.0.0";
+    src = fetchurl {
+      url = "https://ftp.ccp4.ac.uk/opensource/libccp4-${version}.tar.gz";
+      hash = "sha256-y4E66GYSoIZjKd6rfO6W6sVz2BvlskA0HUD5rVMi/y0=";
+    };
+    nativeBuildInputs = [
+      meson
+      ninja
+    ];
+    buildInputs = [
+      hdf5
+      gsl
+    ];
+
+    configureFlags = [ "FFLAGS=-fallow-argument-mismatch" ];
+
+    # libccp4 tries to read syminfo.lib by looking at an environment variable, which hinders reproducibility.
+    # We hard-code this by providing a little patch and then passing the absolute path to syminfo.lib as a
+    # preprocessor flag.
+    env.NIX_CFLAGS_COMPILE = "-DNIX_PROVIDED_SYMOP_FILE=\"${placeholder "out"}/share/ccp4/syminfo.lib\"";
+
+    patches = [
+      ./libccp4-use-hardcoded-syminfo-lib.patch
+    ];
+
+    postPatch =
+      let
+        mesonPatch = fetchzip {
+          url = "https://wrapdb.mesonbuild.com/v2/libccp4c_8.0.0-1/get_patch#somefile.zip";
+          hash = "sha256-ohskfKh+972Pl56KtwAeWwHtAaAFNpCzz5vZBAI/vdU=";
+        };
+      in
+      ''
+        cp ${mesonPatch}/meson.build .
+
+        substituteInPlace ccp4/library_utils.c \
+          --replace-fail "  int putenv ();" "  int putenv (char *);"
+      '';
+  };
+  # This is the statically-linked, pre-built binary of mosflm. Compiling it ourselves turns out to be very difficult
+  # since the build process is very hard-coded for a specific machine, architecture, and libraries.
+  mosflm =
+    let
+      version = "7.4.0";
+      src =
+        if stdenv.hostPlatform.isDarwin then
+          fetchurl {
+            url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
+              builtins.replaceStrings [ "." ] [ "" ] version
+            }/downloads/imosflm-${version}-osx-64.zip";
+            hash = "sha256-0sXgA3zSIjhy9+zTiv+K/51yZsIgGorMtKVjdRjW+AM=";
+          }
+        else
+          fetchurl {
+            url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
+              builtins.replaceStrings [ "." ] [ "" ] version
+            }/downloads/imosflm-${version}-linux-64.zip";
+            hash = "sha256-2we0K09W31LKgn9SHLGti50EA/zhbX+CWWuQGCSKW18=";
+          };
+    in
+    stdenv.mkDerivation {
+      pname = "mosflm";
+
+      inherit version src;
+
+      dontBuild = true;
+
+      nativeBuildInputs = [
+        unzip
+        makeWrapper
+      ];
+
+      # mosflm statically links against its own libccp4, which as the syminfo.lib environment variable problem.
+      # Here, we circumvent it by creating a little wrapper script that calls mosflm after setting the SYMINFO variable.
+      installPhase = ''
+        mkdir -p $out/bin
+        cp bin/mosflm $out/bin/mosflm-raw
+        makeWrapper $out/bin/mosflm-raw $out/bin/mosflm --set SYMINFO ${libccp4}/share/syminfo.lib --add-flags -n
+      '';
+    };
+
+  xgandalf = stdenv.mkDerivation rec {
+    pname = "xgandalf";
+    version = "c6c5003ff1086e8c0fb5313660b4f02f3a3aab7b";
+    src = fetchurl {
+      url = "https://gitlab.desy.de/thomas.white/xgandalf/-/archive/${version}/xgandalf-${version}.tar.gz";
+      hash = "sha256-/uZlBwAINSoYqgLQFTMz8rS1Rpadu79JkO6Bu/+Nx9E=";
+    };
+
+    nativeBuildInputs = [
+      meson
+      pkg-config
+      ninja
+    ];
+    buildInputs = [ eigen ];
+  };
+
+  pinkIndexer = stdenv.mkDerivation rec {
+    pname = "pinkindexer";
+    version = "15caa21191e27e989b750b29566e4379bc5cd21a";
+    src = fetchurl {
+      url = "https://gitlab.desy.de/thomas.white/pinkindexer/-/archive/${version}/pinkindexer-${version}.tar.gz";
+      hash = "sha256-v/SCJiHAV05Lc905y/dE8uBXlW+lLX9wau4XORYdbQg=";
+    };
+
+    nativeBuildInputs = [
+      meson
+      pkg-config
+      ninja
+    ];
+    buildInputs = [ eigen ];
+  };
+
+  fdip = stdenv.mkDerivation rec {
+    pname = "fdip";
+    version = "5628fedddd79323b4b26df9b85e9543d83286d4c";
+    src = fetchurl {
+      url = "https://gitlab.desy.de/thomas.white/fdip/-/archive/${version}/fdip-${version}.tar.gz";
+      hash = "sha256-EaihnW7p//ecgMn+KKlfmBeXrnAqs+HdhN+ovuSrtiQ=";
+    };
+
+    nativeBuildInputs = [
+      meson
+      ninja
+      pkg-config
+    ];
+    buildInputs = [ eigen ];
+  };
+
+  hdf5-external-filter-plugins = stdenv.mkDerivation {
+    pname = "HDF5-External-Filter-Plugins";
+    version = "0.1.0";
+    src = fetchFromGitHub {
+      owner = "nexusformat";
+      repo = "HDF5-External-Filter-Plugins";
+      rev = "49e3b65eca772bca77af13ba047d8b577673afba";
+      hash = "sha256-bEzfWdZuHmb0PDzCqy8Dey4tLtq+4coO0sT0GzqrTYI=";
+    };
+
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/spanezz/HDF5-External-Filter-Plugins/commit/6b337fe36da97a3ef72354393687ce3386c0709d.patch";
+        hash = "sha256-wnBEdL/MjEyRHPwaVtuhzY+DW1AFeaUQUmIXh+JaRHo=";
+      })
+    ];
+
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "cmake_minimum_required(VERSION 3.0.0)" \
+                       "cmake_minimum_required(VERSION 3.10)"
+    '';
+
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [
+      hdf5
+      lz4
+      bzip2
+    ];
+
+    cmakeFlags = [
+      "-DENABLE_BITSHUFFLE_PLUGIN=yes"
+      "-DENABLE_LZ4_PLUGIN=yes"
+      "-DENABLE_BZIP2_PLUGIN=yes"
+    ];
+  };
+
+  millepede-ii = stdenv.mkDerivation rec {
+    pname = "millepede-ii";
+    version = "04-13-06";
+    src = fetchurl {
+      url = "https://gitlab.desy.de/claus.kleinwort/millepede-ii/-/archive/V${version}/millepede-ii-V${version}.tar.gz";
+      hash = "sha256-aFoo8AGBsUEN2u3AmnSpTqJ6JeNV6j9vkAFTZ34I+sI=";
+    };
+
+    nativeBuildInputs = [ gfortran ];
+    buildInputs = [ zlib ];
+
+    makeFlags = [ "PREFIX=$(out)" ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "crystfel";
+  version = "0.12.0";
+  src = fetchurl {
+    url = "https://www.desy.de/~twhite/crystfel/crystfel-${version}.tar.gz";
+    sha256 = "sha256-H/caXhsIdgsiat3UTi1QMF9J22dtyEB6YEIn9f8wWB4=";
+  };
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    flex
+    bison
+    doxygen
+    opencl-headers
+    makeWrapper
+  ]
+  ++ lib.optionals withGui [ wrapGAppsHook3 ];
+  buildInputs = [
+    hdf5
+    gsl
+    ncurses
+    msgpack-c
+    fftw
+    fdip
+    zeromq
+    ocl-icd
+    libccp4
+    mosflm
+    pinkIndexer
+    xgandalf
+    pandoc
+  ]
+  ++ lib.optionals withGui [
+    gtk3
+    gdk-pixbuf
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    argp-standalone
+  ]
+  ++ lib.optionals withBitshuffle [ hdf5-external-filter-plugins ];
+
+  patches = [
+    # on darwin at least, we need to link to a separate argp library;
+    # this patch adds a test for this and the necessary linker options
+    ./link-to-argp-standalone-if-needed.patch
+  ];
+
+  # CrystFEL calls mosflm by searching PATH for it. We could've create a wrapper script that sets the PATH, but
+  # we'd have to do that for every CrystFEL executable (indexamajig, crystfel, partialator). Better to just
+  # hard-code mosflm's path once.
+  postPatch = ''
+    sed -i -e 's#execlp("mosflm"#execl("${mosflm}/bin/mosflm"#' libcrystfel/src/indexers/mosflm.c;
+  '';
+
+  postInstall = lib.optionalString withBitshuffle ''
+    for file in $out/bin/*; do
+      wrapProgram $file \
+        --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins \
+        --prefix PATH ":" ${lib.makeBinPath [ millepede-ii ]}
+    done
+  '';
+
+  meta = {
+    description = "Data processing for serial crystallography";
+    longDescription = ''
+      CrystFEL is a suite of programs for processing (and simulating) Bragg diffraction data from "serial crystallography" experiments, often (but not always) performed using an X-ray Free-Electron Laser. Compared to rotation data, some of the particular characteristics of such data which call for a specialised software suite are:
+
+      - The sliced, rather than integrated, measurement of intensity data. Many, if not all reflections are partially integrated.
+      - Many patterns (thousands) are required - high throughput is needed.
+      - The crystal orientations in each pattern are random and uncorrelated.
+      - Merging into lower symmetry point groups may require the resolution of indexing ambiguities.'';
+    homepage = "https://www.desy.de/~twhite/crystfel/";
+    changelog = "https://www.desy.de/~twhite/crystfel/changes.html";
+    downloadPage = "https://www.desy.de/~twhite/crystfel/download.html";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pmiddend ];
+    platforms = lib.platforms.unix;
+  };
+
+}
diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
new file mode 100644
index 000000000000..1172173dd326
--- /dev/null
+++ b/pkgs/by-name/gr/graphviz/package.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  pkg-config,
+  buildPackages,
+  cairo,
+  expat,
+  flex,
+  fontconfig,
+  gd,
+  gts,
+  libjpeg,
+  libpng,
+  libtool,
+  makeWrapper,
+  pango,
+  runCommand,
+  bash,
+  bison,
+  libxrender,
+  python3,
+  withXorg ? true,
+
+  # for passthru.tests
+  exiv2,
+  fltk,
+  graphicsmagick,
+}:
+
+let
+  inherit (lib)
+    optional
+    optionals
+    optionalString
+    optionalAttrs
+    ;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "graphviz";
+  version = "12.2.1";
+
+  src = fetchFromGitLab {
+    owner = "graphviz";
+    repo = "graphviz";
+    rev = finalAttrs.version;
+    hash = "sha256-Uxqg/7+LpSGX4lGH12uRBxukVw0IswFPfpb2EkLsaiI=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    makeWrapper
+    pkg-config
+    python3
+    bison
+    flex
+  ];
+
+  buildInputs = [
+    libpng
+    libjpeg
+    expat
+    fontconfig
+    gd
+    gts
+    pango
+    bash
+  ]
+  ++ optionals withXorg [ libxrender ];
+
+  hardeningDisable = [ "fortify" ];
+
+  configureFlags = [
+    "--with-ltdl-lib=${libtool.lib}/lib"
+    "--with-ltdl-include=${libtool}/include"
+    (lib.withFeature withXorg "x")
+  ];
+
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  env = optionalAttrs (withXorg && stdenv.hostPlatform.isDarwin) {
+    CPPFLAGS = "-I${cairo.dev}/include/cairo";
+  };
+
+  doCheck = false; # fails with "Graphviz test suite requires ksh93" which is not in nixpkgs
+
+  preAutoreconf = ''
+    ./autogen.sh
+  '';
+
+  # Invoke `dot -c` even while cross compiling else lib/graphviz/config6 will not load at runtime.
+  postPatch = ''
+    substituteInPlace cmd/dot/Makefile.am --replace-fail \
+      'if test "x$(DESTDIR)" = "x" -a "x$(build)" = "x$(host)"; then if test -x $(bindir)/dot$(EXEEXT); then if test -x /sbin/ldconfig; then /sbin/ldconfig 2>/dev/null; fi; cd $(bindir); ./dot$(EXEEXT) -c; else cd $(bindir); ./dot_static$(EXEEXT) -c; fi; fi' \
+      '${lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+        if test -x $(bindir)/dot$(EXEEXT); then \
+          cd $(bindir); ${stdenv.hostPlatform.emulator buildPackages} ./dot$(EXEEXT) -c; \
+        else \
+          cd $(bindir); ${stdenv.hostPlatform.emulator buildPackages} ./dot_static$(EXEEXT) -c; \
+        fi
+      ''}'
+  '';
+
+  postFixup = optionalString withXorg ''
+    substituteInPlace $out/bin/vimdot \
+      --replace-warn '"/usr/bin/vi"' '"$(command -v vi)"' \
+      --replace-warn '"/usr/bin/vim"' '"$(command -v vim)"' \
+      --replace-warn /usr/bin/vimdot $out/bin/vimdot
+
+    wrapProgram $out/bin/vimdot --prefix PATH : "$out/bin"
+  '';
+
+  passthru.tests = {
+    inherit (python3.pkgs)
+      graphviz
+      pydot
+      pygraphviz
+      xdot
+      ;
+    inherit
+      exiv2
+      fltk
+      graphicsmagick
+      ;
+    dot-can-load-plugins =
+      runCommand "dot-can-load-plugins"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          dot -P -o $out
+        '';
+  };
+
+  meta = {
+    homepage = "https://graphviz.org";
+    description = "Graph visualization tools";
+    license = lib.licenses.epl10;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      bjornfor
+      raskin
+    ];
+  };
+})
diff --git a/pkgs/by-name/ip/ipu6-camera-hal/package.nix b/pkgs/by-name/ip/ipu6-camera-hal/package.nix
new file mode 100644
index 000000000000..a3f379b092ea
--- /dev/null
+++ b/pkgs/by-name/ip/ipu6-camera-hal/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # build
+  cmake,
+  pkg-config,
+
+  # runtime
+  expat,
+  ipu6-camera-bins,
+  libtool,
+  gst_all_1,
+  libdrm,
+
+  # Pick one of
+  # - ipu6 (Tiger Lake)
+  # - ipu6ep (Alder Lake)
+  # - ipu6epmtl (Meteor Lake)
+  ipuVersion ? "ipu6",
+}:
+let
+  ipuTarget =
+    {
+      "ipu6" = "ipu_tgl";
+      "ipu6ep" = "ipu_adl";
+      "ipu6epmtl" = "ipu_mtl";
+    }
+    .${ipuVersion};
+in
+stdenv.mkDerivation {
+  pname = "${ipuVersion}-camera-hal";
+  version = "unstable-2025-06-27";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "ipu6-camera-hal";
+    tag = "20250923_ov02e"; # Released on 2025-06-27
+    hash = "sha256-ZWwszteRmUBn0wGgN5rmzw/onfzBoPGadcmpk+93kAM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "-DBUILD_CAMHAL_ADAPTOR=ON"
+    "-DBUILD_CAMHAL_PLUGIN=ON"
+    "-DIPU_VERSIONS=${ipuVersion}"
+    "-DUSE_PG_LITE_PIPE=ON"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error"
+  ];
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    expat
+    ipu6-camera-bins
+    libtool
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    libdrm
+  ];
+
+  postPatch = ''
+    substituteInPlace src/platformdata/PlatformData.h \
+      --replace '/usr/share/' "${placeholder "out"}/share/" \
+      --replace '#define CAMERA_DEFAULT_CFG_PATH "/etc/camera/"' '#define CAMERA_DEFAULT_CFG_PATH "${placeholder "out"}/etc/camera/"'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/include/${ipuTarget}/
+    cp -r $src/include $out/include/${ipuTarget}/libcamhal
+  '';
+
+  postFixup = ''
+    for lib in $out/lib/*.so; do
+      patchelf --add-rpath "${ipu6-camera-bins}/lib" $lib
+    done
+  '';
+
+  passthru = {
+    inherit ipuVersion ipuTarget;
+  };
+
+  meta = {
+    description = "HAL for processing of images in userspace";
+    homepage = "https://github.com/intel/ipu6-camera-hal";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/ja/jabcode/package.nix b/pkgs/by-name/ja/jabcode/package.nix
new file mode 100644
index 000000000000..5f5188982d76
--- /dev/null
+++ b/pkgs/by-name/ja/jabcode/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  subproject ? "library", # one of "library", "reader" or  "writer"
+  zlib,
+  libpng,
+  libtiff,
+  jabcode,
+}:
+let
+  subdir = lib.getAttr subproject {
+    "library" = "jabcode";
+    "reader" = "jabcodeReader";
+    "writer" = "jabcodeWriter";
+  };
+in
+stdenv.mkDerivation {
+  pname = "jabcode-${subproject}";
+  version = "unstable-2022-06-17";
+  src = fetchFromGitHub {
+    repo = "jabcode";
+    owner = "jabcode";
+    rev = "ee0e4c88b9f3c1da46d6f679ee8b69c547907c20";
+    hash = "sha256-GjRkDWefQFdT4i9hRcQhYsY4beMUIXxy38I5lsQytyA=";
+  };
+
+  nativeBuildInputs = [
+    zlib
+    libpng
+    libtiff
+  ]
+  ++ lib.optionals (subproject != "library") [ jabcode ];
+
+  postPatch = ''
+    substituteInPlace src/jabcode/Makefile src/jabcodeReader/Makefile src/jabcodeWriter/Makefile \
+      --replace-fail "CC 	= \$(PREFIX)gcc" ""
+    # remove bundled library binaries to force using system libraries
+    rm -rf src/jabcode/lib
+  '';
+
+  preConfigure = "cd src/${subdir}";
+
+  installPhase =
+    if subproject == "library" then
+      ''
+        mkdir -p $out/lib
+        cp build/* $out/lib
+      ''
+    else
+      ''
+        mkdir -p $out/bin
+        cp -RT bin $out/bin
+      '';
+
+  meta = {
+    description = "High-capacity 2D color bar code (${subproject})";
+    longDescription = "JAB Code (Just Another Bar Code) is a high-capacity 2D color bar code, which can encode more data than traditional black/white (QR) codes. This is the ${subproject} part.";
+    homepage = "https://jabcode.org/";
+    license = lib.licenses.lgpl21;
+    maintainers = [ lib.maintainers.xaverdh ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/li/libint/package.nix b/pkgs/by-name/li/libint/package.nix
new file mode 100644
index 000000000000..50140fcc6cb4
--- /dev/null
+++ b/pkgs/by-name/li/libint/package.nix
@@ -0,0 +1,261 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  libtool,
+  python3,
+  perl,
+  gmpxx,
+  mpfr,
+  boost,
+  eigen,
+  gfortran,
+  cmake,
+  enableFMA ? stdenv.hostPlatform.fmaSupport,
+  enableFortran ? true,
+  enableSSE ? (!enableFortran) && stdenv.hostPlatform.isx86_64,
+
+  # Maximum angular momentum of basis functions
+  # 7 is required for def2/J auxiliary basis on 3d metals upwards
+  maxAm ? 7,
+
+  # ERI derivative order for 4-, 3- and 2-centre ERIs.
+  # 2nd derivatives are defaults and allow gradients Hessians with density fitting
+  # Setting them to zero disables derivatives.
+  eriDeriv ? 2,
+  eri3Deriv ? 2,
+  eri2Deriv ? 2,
+
+  # Angular momentum for derivatives of ERIs. Takes a list of length $DERIV_ORD+1.
+  # Starting from index 0, each index i specifies the supported angular momentum
+  # for the derivative order i, e.g. [6,5,4] supports ERIs for l=6, their first
+  # derivatives for l=5 and their second derivatives for l=4.
+  eriAm ? (builtins.genList (i: maxAm - 1 - i) (eriDeriv + 1)),
+  eri3Am ? (builtins.genList (i: maxAm - i) (eri2Deriv + 1)),
+  eri2Am ? (builtins.genList (i: maxAm - i) (eri2Deriv + 1)),
+
+  # Same as above for optimised code. Higher optimisations take a long time.
+  eriOptAm ? (builtins.genList (i: maxAm - 3 - i) (eriDeriv + 1)),
+  eri3OptAm ? (builtins.genList (i: maxAm - 3 - i) (eri2Deriv + 1)),
+  eri2OptAm ? (builtins.genList (i: maxAm - 3 - i) (eri2Deriv + 1)),
+
+  # One-Electron integrals of all kinds including multipole integrals.
+  # Libint does not build them and their derivatives by default.
+  enableOneBody ? false,
+  oneBodyDerivOrd ? 2,
+  multipoleOrd ? 4, # Maximum order of multipole integrals, 4=octopoles
+
+  # Whether to enable generic code if angular momentum is unsupported
+  enableGeneric ? true,
+
+  # Support integrals over contracted Gaussian
+  enableContracted ? true,
+
+  # Spherical harmonics/Cartesian orbital conventions
+  cartGaussOrd ? "standard", # Ordering of Cartesian basis functions, "standard" is CCA
+  shGaussOrd ? "standard", # Ordering of spherical harmonic basis functions. "standard" is -l to +l, "guassian" is 0, 1, -1, 2, -2, ...
+  shellSet ? "standard",
+  eri3PureSh ? false, # Transformation of 3-centre ERIs into spherical harmonics
+  eri2PureSh ? false, # Transformation of 2-centre ERIs into spherical harmonics
+}:
+
+# Check that Fortran bindings are not used together with SIMD real type
+assert (if enableFortran then !enableSSE else true);
+
+# Check that a possible angular momentum for basis functions is used
+assert (maxAm >= 1 && maxAm <= 8);
+
+# Check for valid derivative order in ERIs
+assert (eriDeriv >= 0 && eriDeriv <= 4);
+assert (eri2Deriv >= 0 && eri2Deriv <= 4);
+assert (eri3Deriv >= 0 && eri3Deriv <= 4);
+
+# Ensure valid arguments for generated angular momenta in ERI derivatives are used.
+assert (
+  builtins.length eriAm == eriDeriv + 1
+  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eriAm)
+);
+assert (
+  builtins.length eri3Am == eriDeriv + 1
+  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri3Am)
+);
+assert (
+  builtins.length eri2Am == eriDeriv + 1
+  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri2Am)
+);
+
+# Ensure valid arguments for generated angular momenta in optimised ERI derivatives are used.
+assert (
+  builtins.length eriOptAm == eriDeriv + 1
+  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eriOptAm)
+);
+assert (
+  builtins.length eri3OptAm == eriDeriv + 1
+  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri3OptAm)
+);
+assert (
+  builtins.length eri2OptAm == eriDeriv + 1
+  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri2OptAm)
+);
+
+# Ensure a valid derivative order for one-electron integrals
+assert (oneBodyDerivOrd >= 0 && oneBodyDerivOrd <= 4);
+
+# Check that valid basis shell orders are used, see https://github.com/evaleev/libint/wiki
+assert (
+  builtins.elem cartGaussOrd [
+    "standard"
+    "intv3"
+    "gamess"
+    "orca"
+    "bagel"
+  ]
+);
+assert (
+  builtins.elem shGaussOrd [
+    "standard"
+    "gaussian"
+  ]
+);
+assert (
+  builtins.elem shellSet [
+    "standard"
+    "orca"
+  ]
+);
+
+let
+  pname = "libint";
+  version = "2.11.2";
+
+  meta = {
+    description = "Library for the evaluation of molecular integrals of many-body operators over Gaussian functions";
+    homepage = "https://github.com/evaleev/libint";
+    license = with lib.licenses; [
+      lgpl3Only
+      gpl3Only
+    ];
+    maintainers = with lib.maintainers; [
+      markuskowa
+      sheepforce
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+  codeGen = stdenv.mkDerivation {
+    inherit pname version;
+
+    src = fetchFromGitHub {
+      owner = "evaleev";
+      repo = "libint";
+      rev = "v${version}";
+      hash = "sha256-pqv3lpaLtbSNi1oC361YeCg57Bb8jQ8eNzU3q4US1vc=";
+    };
+
+    # Replace hardcoded "/bin/rm" with normal "rm"
+    postPatch = ''
+      for f in \
+        bin/ltmain.sh \
+        configure.ac \
+        src/bin/libint/Makefile \
+        src/lib/libint/Makefile.library \
+        tests/eri/Makefile \
+        tests/hartree-fock/Makefile \
+        tests/unit/Makefile; do
+          substituteInPlace $f --replace-warn "/bin/rm" "rm"
+      done
+    '';
+
+    nativeBuildInputs = [
+      autoconf
+      automake
+      libtool
+      mpfr
+      python3
+      perl
+      gmpxx
+    ]
+    ++ lib.optional enableFortran gfortran;
+
+    buildInputs = [
+      boost
+      eigen
+    ];
+
+    configureFlags = [
+      "--with-max-am=${toString maxAm}"
+      "--with-eri-max-am=${lib.concatStringsSep "," (map toString eriAm)}"
+      "--with-eri3-max-am=${lib.concatStringsSep "," (map toString eri3Am)}"
+      "--with-eri2-max-am=${lib.concatStringsSep "," (map toString eri2Am)}"
+      "--with-eri-opt-am=${lib.concatStringsSep "," (map toString eriOptAm)}"
+      "--with-eri3-opt-am=${lib.concatStringsSep "," (map toString eri3OptAm)}"
+      "--with-eri2-opt-am=${lib.concatStringsSep "," (map toString eri2OptAm)}"
+      "--with-cartgauss-ordering=${cartGaussOrd}"
+      "--with-shgauss-ordering=${shGaussOrd}"
+      "--with-shell-set=${shellSet}"
+    ]
+    ++ lib.optional enableFMA "--enable-fma"
+    ++ lib.optional (eriDeriv > 0) "--enable-eri=${toString eriDeriv}"
+    ++ lib.optional (eri2Deriv > 0) "--enable-eri2=${toString eri2Deriv}"
+    ++ lib.optional (eri3Deriv > 0) "--enable-eri3=${toString eri3Deriv}"
+    ++ lib.optionals enableOneBody [
+      "--enable-1body=${toString oneBodyDerivOrd}"
+      "--enable-1body-property-derivs"
+    ]
+    ++ lib.optional (multipoleOrd > 0) "--with-multipole-max-order=${toString multipoleOrd}"
+    ++ lib.optional enableGeneric "--enable-generic"
+    ++ lib.optional enableContracted "--enable-contracted-ints"
+    ++ lib.optional eri3PureSh "--enable-eri3-pure-sh"
+    ++ lib.optional eri2PureSh "--enable-eri2-pure-sh";
+
+    preConfigure = ''
+      ./autogen.sh
+    '';
+
+    makeFlags = [ "export" ];
+
+    installPhase = ''
+      mkdir -p $out
+      cp libint-${version}.tgz $out/.
+    '';
+
+    enableParallelBuilding = true;
+
+    inherit meta;
+  };
+
+  codeComp = stdenv.mkDerivation {
+    inherit pname version;
+
+    src = "${codeGen}/libint-${version}.tgz";
+
+    nativeBuildInputs = [
+      python3
+      cmake
+    ]
+    ++ lib.optional enableFortran gfortran;
+
+    buildInputs = [
+      boost
+      eigen
+    ];
+
+    # Default is just "double", but SSE2 is available on all x86_64 CPUs.
+    # AVX support is advertised, but does not work.
+    # Fortran interface is incompatible with changing the LIBINT2_REALTYPE.
+    cmakeFlags = [
+      "-DLIBINT2_SHGAUSS_ORDERING=${shGaussOrd}"
+    ]
+    ++ lib.optional enableFortran "-DENABLE_FORTRAN=ON"
+    ++ lib.optional enableSSE "-DLIBINT2_REALTYPE=libint2::simd::VectorSSEDouble";
+
+    # Can only build in the source-tree. A lot of preprocessing magic fails otherwise.
+    dontUseCmakeBuildDir = true;
+
+    inherit meta;
+  };
+
+in
+codeComp
diff --git a/pkgs/by-name/li/librealsense/0001-fix-pybind11.patch b/pkgs/by-name/li/librealsense/0001-fix-pybind11.patch
new file mode 100644
index 000000000000..1468eb5847d7
--- /dev/null
+++ b/pkgs/by-name/li/librealsense/0001-fix-pybind11.patch
@@ -0,0 +1,31 @@
+From 1d4f6917c1e71c6f4716be844bc4ef99e07a64f1 Mon Sep 17 00:00:00 2001
+From: Peder Bergebakken Sundt <pbsds@hotmail.com>
+Date: Tue, 5 May 2026 20:58:35 +0200
+Subject: [PATCH] Fix building with pybind11 v3.0.2
+
+pyrealsense2 fails to build with pybind11 v3.0.2
+
+Build error log: https://cache.nixos.org/log/kcry0khph8g0crka6zzkznn8izfvsrq1-librealsense-2.56.3.drv
+
+Cause: https://github.com/pybind/pybind11/pull/5533
+
+I based this fix on https://github.com/NGSolve/netgen/commit/ceacae3844ed2f0c48c8b6a3a82904b16c594f41
+
+I'm not very familiar with pybind11, please double check whether this fix is correct.
+---
+ wrappers/python/pyrs_frame.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/wrappers/python/pyrs_frame.cpp b/wrappers/python/pyrs_frame.cpp
+index c5e07bd17f..a2a974eb1b 100644
+--- a/wrappers/python/pyrs_frame.cpp
++++ b/wrappers/python/pyrs_frame.cpp
+@@ -144,7 +144,7 @@ void init_frame(py::module &m) {
+         .def_property_readonly("frame_number", &rs2::frame::get_frame_number, "The frame number. Identical to calling get_frame_number.")
+         .def("get_data_size", &rs2::frame::get_data_size, "Retrieve data size from frame handle.")
+         .def("get_data", get_frame_data, "Retrieve data from the frame handle.", py::keep_alive<0, 1>())
+-        .def_property_readonly("data", get_frame_data, "Data from the frame handle. Identical to calling get_data.", py::keep_alive<0, 1>())
++        .def_property_readonly("data", py::cpp_function(get_frame_data, "Data from the frame handle. Identical to calling get_data.", py::keep_alive<0, 1>()))
+         .def("get_profile", &rs2::frame::get_profile, "Retrieve stream profile from frame handle.")
+         .def_property_readonly("profile", &rs2::frame::get_profile, "Stream profile from frame handle. Identical to calling get_profile.")
+         .def("keep", &rs2::frame::keep, "Keep the frame, otherwise if no refernce to the frame, the frame will be released.")
diff --git a/pkgs/by-name/li/librealsense/install-presets.patch b/pkgs/by-name/li/librealsense/install-presets.patch
new file mode 100644
index 000000000000..347aa4345323
--- /dev/null
+++ b/pkgs/by-name/li/librealsense/install-presets.patch
@@ -0,0 +1,13 @@
+diff --git a/tools/realsense-viewer/CMakeLists.txt b/tools/realsense-viewer/CMakeLists.txt
+index 44be6278f..1a4531dff 100644
+--- a/tools/realsense-viewer/CMakeLists.txt
++++ b/tools/realsense-viewer/CMakeLists.txt
+@@ -253,7 +253,7 @@ install(
+ )
+ #https://cmake.org/cmake/help/latest/command/install.html
+ install(DIRECTORY presets/
+-    DESTINATION $ENV{HOME}/Documents/librealsense2/presets
++    DESTINATION $ENV{out}/share/librealsense2/presets
+     FILES_MATCHING PATTERN "*.preset"
+ )
+ endif()
diff --git a/pkgs/by-name/li/librealsense/package.nix b/pkgs/by-name/li/librealsense/package.nix
new file mode 100644
index 000000000000..abef5142282f
--- /dev/null
+++ b/pkgs/by-name/li/librealsense/package.nix
@@ -0,0 +1,196 @@
+{
+  stdenv,
+  config,
+  coreutils,
+  lib,
+  fetchFromGitHub,
+  runtimeShell,
+  cmake,
+  gnugrep,
+  gawk,
+  libusb1,
+  nlohmann_json,
+  ninja,
+  makeWrapper,
+  pkg-config,
+  gcc,
+  libgbm,
+  gtk3,
+  glfw,
+  libGLU,
+  curl,
+  v4l-utils,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages ? { },
+  enablePython ? false,
+  pythonPackages ? null,
+  enableExamples ? enableGUI, # currently broken without enableGUI
+  enableGUI ? false,
+}:
+
+assert cudaSupport -> (cudaPackages ? cudatoolkit && cudaPackages.cudatoolkit != null);
+assert enablePython -> pythonPackages != null;
+assert enableGUI -> enableExamples;
+
+let
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
+
+stdenv'.mkDerivation rec {
+  pname = "librealsense";
+  version = "2.57.7";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "IntelRealSense";
+    repo = "librealsense";
+    rev = "v${version}";
+    sha256 = "sha256-d/FkvnUa7CqW25ZG8PY9+cd7uRL4zC1Md/JT8B/qAKU=";
+  };
+
+  buildInputs = [
+    libusb1
+    gcc.cc.lib
+    nlohmann_json
+  ]
+  ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
+  ++ lib.optionals enablePython (
+    with pythonPackages;
+    [
+      python
+      pybind11
+    ]
+  )
+  ++ lib.optionals (enableExamples || enableGUI) [
+    glfw
+  ]
+  ++ lib.optionals enableGUI [
+    libgbm
+    gtk3
+    libGLU
+    curl
+  ];
+
+  patches = [
+    ./py_pybind11_no_external_download.patch
+    ./install-presets.patch
+    # upstream pr: https://github.com/realsenseai/librealsense/pull/15022
+    ./0001-fix-pybind11.patch
+  ];
+
+  postPatch = ''
+    # use nixpkgs nlohmann_json instead of fetching it
+    substituteInPlace third-party/CMakeLists.txt \
+      --replace-fail \
+        'include(CMake/external_json.cmake)' \
+        'find_package(nlohmann_json 3.11.3 REQUIRED)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    makeWrapper
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_EXAMPLES=${lib.boolToString enableExamples}"
+    "-DBUILD_GRAPHICAL_EXAMPLES=${lib.boolToString enableGUI}"
+    "-DBUILD_GLSL_EXTENSIONS=${lib.boolToString enableGUI}"
+    "-DCHECK_FOR_UPDATES=OFF" # activated by BUILD_GRAPHICAL_EXAMPLES, will make it download and compile libcurl
+  ]
+  ++ lib.optionals enablePython [
+    "-DBUILD_PYTHON_BINDINGS:bool=true"
+    "-DXXNIX_PYTHON_SITEPACKAGES=${placeholder "out"}/${pythonPackages.python.sitePackages}"
+  ]
+  ++ lib.optional cudaSupport "-DBUILD_WITH_CUDA:bool=true";
+
+  # ensure python package contains its __init__.py. for some reason the install
+  # script does not do this, and it's questionable if intel knows it should be
+  # done
+  # ( https://github.com/IntelRealSense/meta-intel-realsense/issues/20 )
+  postInstall = ''
+    libexec=$out/libexec
+
+    mkdir -p $out/lib/udev/rules.d
+    mkdir -p $libexec
+
+    # To be consumed via services.udev.packages.
+    install -m644 ../config/99-realsense-d4xx-mipi-dfu.rules $out/lib/udev/rules.d
+    install -m644 ../config/99-realsense-libusb.rules $out/lib/udev/rules.d
+
+    # Copy all binaries used by rules.
+    install -m755 ../config/usb-R200-in $libexec
+    install -m755 ../config/usb-R200-in_udev $libexec
+    install -m755 ../scripts/rs-enum.sh $libexec
+    install -m755 ../scripts/rs_ipu6_d457_bind.sh $libexec
+
+    # Patch all shebangs.
+    patchShebangs $libexec
+
+    substituteInPlace $libexec/usb-R200-in_udev \
+      --replace-fail '/usr/local/bin/usb-R200-in' $libexec/usb-R200-i
+
+    substituteInPlace $libexec/usb-R200-in \
+      --replace-fail 'lockdir="/dswork.lock"' 'lockdir="/run/lock/dswork.lock"'
+
+    wrapProgram $libexec/rs-enum.sh \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gawk
+          gnugrep
+          v4l-utils
+        ]
+      }
+
+    wrapProgram $libexec/rs_ipu6_d457_bind.sh \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          v4l-utils
+        ]
+      }
+
+    # Replace plugdev group with uaccess tag for modern systemd behavior
+    substituteInPlace $out/lib/udev/rules.d/99-realsense-libusb.rules \
+      --replace-fail "/bin/sh" "${runtimeShell}" \
+      --replace-fail "chmod" "${coreutils}/bin/chmod" \
+      --replace-fail "uname" "${coreutils}/bin/uname" \
+      --replace-fail "sleep" "${coreutils}/bin/sleep" \
+      --replace-fail "cut" "${coreutils}/bin/cut" \
+      --replace-fail 'GROUP:="plugdev"' 'TAG+="uaccess"' \
+      --replace-fail '/usr/local/bin/usb-R200-in_udev' $libexec/usb-R200-in_udev
+
+    substituteInPlace $out/lib/udev/rules.d/99-realsense-d4xx-mipi-dfu.rules \
+      --replace-fail '/bin/bash' '${runtimeShell}' \
+      --replace-fail 'rs_ipu6_d457_bind.sh' $libexec/rs_ipu6_d457_bind.sh \
+      --replace-fail 'rs-enum.sh' $libexec/rs-enum.sh
+
+    substituteInPlace $out/lib/cmake/realsense2/realsense2Targets.cmake \
+      --replace-fail "\''${_IMPORT_PREFIX}/include" "$dev/include"
+  ''
+  + lib.optionalString enablePython ''
+    cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
+  '';
+
+  meta = {
+    description = "Cross-platform library for Intel® RealSense™ depth cameras (D400 series and the SR300)";
+    homepage = "https://github.com/IntelRealSense/librealsense";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      brian-dawn
+      pbsds
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = if enableGUI then "realsense-viewer" else "rs-enumerate-devices";
+  };
+}
diff --git a/pkgs/by-name/li/librealsense/py_pybind11_no_external_download.patch b/pkgs/by-name/li/librealsense/py_pybind11_no_external_download.patch
new file mode 100644
index 000000000000..c91945fa1523
--- /dev/null
+++ b/pkgs/by-name/li/librealsense/py_pybind11_no_external_download.patch
@@ -0,0 +1,15 @@
+diff --git a/CMake/global_config.cmake b/CMake/global_config.cmake
+index 350f7a268..2cf125c67 100644
+--- a/CMake/global_config.cmake
++++ b/CMake/global_config.cmake
+@@ -69,7 +69,8 @@ macro(global_set_flags)
+ 
+     if(BUILD_PYTHON_BINDINGS)
+         include(libusb_config)
+-        include(CMake/external_pybind11.cmake)
++        find_package(pybind11 REQUIRED)
++        set(PYTHON_INSTALL_DIR "${XXNIX_PYTHON_SITEPACKAGES}/pyrealsense2" CACHE PATH "Installation directory for Python bindings")
+     endif()
+ 
+     if(CHECK_FOR_UPDATES)
+
diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
new file mode 100644
index 000000000000..6f9b25a62681
--- /dev/null
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -0,0 +1,128 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  iptables-legacy,
+  libuuid,
+  linuxHeaders,
+  openssl,
+  pkg-config,
+  which,
+  iproute2,
+  gnused,
+  coreutils,
+  gnugrep,
+  gawk,
+  makeWrapper,
+  nixosTests,
+  firewall ? "iptables",
+  nftables,
+  libmnl,
+  libnftnl,
+}:
+
+let
+  scriptBinEnv =
+    lib.makeBinPath
+      {
+        iptables = [
+          # needed for dirname in ip{,6}tables_*.sh
+          coreutils
+          # used in miniupnpd_functions.sh:
+          which
+          iproute2
+          iptables-legacy
+          gnused
+          gnugrep
+          gawk
+        ];
+        nftables = [
+          # needed for dirname in nft_*.sh & cat in nft_init.sh
+          coreutils
+          # used in miniupnpd_functions.sh:
+          which
+          nftables
+        ];
+      }
+      .${firewall};
+in
+stdenv.mkDerivation rec {
+  pname = "miniupnpd";
+  version = "2.3.9";
+
+  src = fetchurl {
+    url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${version}.tar.gz";
+    sha256 = "sha256-Zss8PWl6srs6YdPEhigWbWujKNfC2+uViY/fKjICr3s=";
+  };
+
+  buildInputs = [
+    iptables-legacy
+    libuuid
+    openssl
+  ]
+  ++ lib.optionals (firewall == "nftables") [
+    libmnl
+    libnftnl
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  # ./configure is not a standard configure file, errors with:
+  # Option not recognized : --prefix=
+  dontAddPrefix = true;
+  # Similar for cross flags --host/--build
+  configurePlatforms = [ ];
+  configureFlags = [
+    "--host-os=${stdenv.hostPlatform.uname.system}"
+    "--host-os-version=${linuxHeaders.version}"
+    "--host-machine=${stdenv.hostPlatform.uname.processor}"
+    "--firewall=${firewall}"
+    # allow using various config options
+    "--ipv6"
+    "--igd2"
+    "--leasefile"
+    "--regex"
+    "--vendorcfg"
+    # hardening
+    "--portinuse"
+  ];
+
+  installFlags = [
+    "PREFIX=$(out)"
+    "INSTALLPREFIX=$(out)"
+  ];
+
+  postFixup =
+    {
+      # Ideally we'd prefer using system's config.firewall.package here for iptables,
+      # however for some reason switching --prefix to --suffix breaks the script
+      iptables = ''
+        for script in $out/etc/miniupnpd/ip{,6}tables_{init,removeall}.sh
+        do
+          wrapProgram $script --prefix PATH : '${scriptBinEnv}:$PATH'
+        done
+      '';
+      nftables = ''
+        for script in $out/etc/miniupnpd/nft_{delete_chain,flush,init,removeall}.sh
+        do
+          wrapProgram $script --suffix PATH : '${scriptBinEnv}:$PATH'
+        done
+      '';
+    }
+    .${firewall};
+
+  passthru.tests = {
+    bittorrent-integration = nixosTests.bittorrent;
+    inherit (nixosTests) upnp;
+  };
+
+  meta = {
+    homepage = "https://miniupnp.tuxfamily.org/";
+    description = "Daemon that implements the UPnP Internet Gateway Device (IGD) specification";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+    mainProgram = "miniupnpd";
+  };
+}
diff --git a/pkgs/by-name/mt/mtr/package.nix b/pkgs/by-name/mt/mtr/package.nix
new file mode 100644
index 000000000000..da646238a720
--- /dev/null
+++ b/pkgs/by-name/mt/mtr/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libcap,
+  ncurses,
+  jansson,
+  withGtk ? false,
+  gtk3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mtr${lib.optionalString withGtk "-gui"}";
+  version = "0.96";
+
+  src = fetchFromGitHub {
+    owner = "traviscross";
+    repo = "mtr";
+    rev = "v${version}";
+    sha256 = "sha256-Oit0jEm1g+jYCIoTak/mcdlF14GDkDOAWKmX2mYw30M=";
+  };
+
+  # we need this before autoreconfHook does its thing
+  postPatch = ''
+    echo ${version} > .tarball-version
+  '';
+
+  # and this after autoreconfHook has generated Makefile.in
+  preConfigure = ''
+    substituteInPlace Makefile.in \
+      --replace ' install-exec-hook' ""
+  '';
+
+  configureFlags = lib.optional (!withGtk) "--without-gtk";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    ncurses
+    jansson
+  ]
+  ++ lib.optional withGtk gtk3
+  ++ lib.optional stdenv.hostPlatform.isLinux libcap;
+
+  enableParallelBuilding = true;
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta = {
+    description = "Network diagnostics tool";
+    homepage = "https://www.bitwizard.nl/mtr/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      koral
+      raskin
+      globin
+      ryan4yin
+    ];
+    mainProgram = "mtr";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/nu/nufraw/nufraw.thumbnailer b/pkgs/by-name/nu/nufraw/nufraw.thumbnailer
new file mode 100644
index 000000000000..34b2adc43aee
--- /dev/null
+++ b/pkgs/by-name/nu/nufraw/nufraw.thumbnailer
@@ -0,0 +1,4 @@
+[Thumbnailer Entry]
+TryExec=@out@/bin/nufraw-batch
+Exec=@out@/bin/nufraw-batch --silent --size %s --out-type=png --noexif --output=%o --embedded-image %i
+MimeType=image/x-canon-cr2;image/x-canon-crw;image/x-minolta-mrw;image/x-nikon-nef;image/x-pentax-pef;image/x-panasonic-rw2;image/x-panasonic-raw2;image/x-samsung-srw;image/x-olympus-orf;image/x-sony-arw
diff --git a/pkgs/by-name/nu/nufraw/package.nix b/pkgs/by-name/nu/nufraw/package.nix
new file mode 100644
index 000000000000..7d13351ba0ee
--- /dev/null
+++ b/pkgs/by-name/nu/nufraw/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+
+  autoreconfHook,
+  bzip2,
+  cfitsio,
+  exiv2,
+  gettext,
+  gtk2,
+  gtkimageview,
+  lcms2,
+  lensfun,
+  libjpeg,
+  libtiff,
+  perl,
+  pkg-config,
+  zlib,
+
+  addThumbnailer ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nufraw";
+  version = "0.43-3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/nufraw/nufraw-${finalAttrs.version}.tar.gz";
+    sha256 = "0b63qvw9r8kaqw36bk3a9zwxc41h8fr6498indkw4glrj0awqz9c";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gettext
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    bzip2
+    cfitsio
+    exiv2
+    gtk2
+    gtkimageview
+    lcms2
+    lensfun
+    libjpeg
+    libtiff
+    zlib
+  ];
+
+  configureFlags = [
+    "--enable-contrast"
+    "--enable-dst-correction"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing -Wno-error=incompatible-pointer-types -std=gnu17";
+
+  postInstall = lib.optionalString addThumbnailer ''
+    mkdir -p $out/share/thumbnailers
+    substituteAll ${./nufraw.thumbnailer} $out/share/thumbnailers/nufraw.thumbnailer
+  '';
+
+  patches = [
+    # Fixes an upstream issue where headers with templates were included in an extern-C scope
+    # which caused the build to fail
+    (fetchpatch {
+      name = "0001-nufraw-glib-2.70.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/gimp-nufraw/-/raw/3405bc864752dbd04f2d182a21b4108d6cc3aa95/0001-nufraw-glib-2.70.patch";
+      hash = "sha256-XgzgjikWTcqymHa7bKmruNZaeb2/lpN19HXoRUt5rTk=";
+    })
+  ]
+  ++ lib.optionals (lib.versionAtLeast exiv2.version "0.28") [
+    (fetchpatch {
+      name = "0002-exiv2-error.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/gimp-nufraw/-/raw/3405bc864752dbd04f2d182a21b4108d6cc3aa95/0002-exiv2-error.patch";
+      hash = "sha256-40/Wwk1sWiaIWp077EYgP8jFO4k1cvf30heRDMYJw3M=";
+    })
+  ];
+
+  meta = {
+    homepage = "https://nufraw.sourceforge.io/";
+    description = "Utility to read and manipulate raw images from digital cameras";
+    longDescription = ''
+      A new version of the popular raw digital images manipulator ufraw.
+      Forks from the version 0.23 of ufraw (that's why the first nufraw version is the 0.24).
+      Nufraw offers the same features (gimp plugin, batch, ecc) and the same quality of
+      ufraw in a brand new improved user interface.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ asbachb ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
new file mode 100644
index 000000000000..838488ee21c7
--- /dev/null
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -0,0 +1,179 @@
+{
+  alsa-lib,
+  at-spi2-core,
+  atk,
+  autoPatchelfHook,
+  buildEnv,
+  buildPackages,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  fetchurl,
+  ffmpeg,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  lib,
+  libcap,
+  libdrm,
+  libGL,
+  libnotify,
+  libuuid,
+  libxcb,
+  libxkbcommon,
+  makeWrapper,
+  libgbm,
+  nspr,
+  nss,
+  pango,
+  sdk ? false,
+  sqlite,
+  stdenv,
+  systemd,
+  udev,
+  libxtst,
+  libxscrnsaver,
+  libxrender,
+  libxrandr,
+  libxi,
+  libxfixes,
+  libxext,
+  libxdamage,
+  libxcursor,
+  libxcomposite,
+  libx11,
+  libxshmfence,
+}:
+
+let
+  bits = if stdenv.hostPlatform.is64bit then "x64" else "ia32";
+
+  nwEnv = buildEnv {
+    name = "nwjs-env";
+    paths = [
+      alsa-lib
+      at-spi2-core
+      atk
+      cairo
+      cups
+      dbus
+      expat
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      gtk3
+      libcap
+      libdrm
+      libGL
+      libnotify
+      libxkbcommon
+      libgbm
+      nspr
+      nss
+      pango
+      libx11
+      libxscrnsaver
+      libxcomposite
+      libxcursor
+      libxdamage
+      libxext
+      libxfixes
+      libxi
+      libxrandr
+      libxrender
+      libxtst
+      libxshmfence
+      # libnw-specific (not chromium dependencies)
+      ffmpeg
+      libxcb
+      # chromium runtime deps (dlopen’d)
+      libuuid
+      sqlite
+      udev
+    ];
+
+    extraOutputsToInstall = [
+      "lib"
+      "out"
+    ];
+  };
+
+  version = "0.102.1";
+in
+stdenv.mkDerivation {
+  pname = "nwjs";
+  inherit version;
+
+  src =
+    let
+      flavor = if sdk then "sdk-" else "";
+    in
+    fetchurl {
+      url = "https://dl.nwjs.io/v${version}/nwjs-${flavor}v${version}-linux-${bits}.tar.gz";
+      # TODO: Write an update script to update all 4 hashes.
+      # nixpkgs-update: no auto update
+      hash =
+        {
+          "sdk-ia32" = "sha256-uzDbEq2vNC+fm95Co3lnQX7mrUXsIDWFoa0osWCn3EM=";
+          "sdk-x64" = "sha256-jWw5kXYGxu7oen8fK2Q58QPhiBRC6H2ibGXkeUFW2pI=";
+          "ia32" = "sha256-oODdSKNlOPSLD9vAqRwYcAgH6mumyOB5Fp6G9ifSgok=";
+          "x64" = "sha256-WhHV+xj2ngEz+i1ipBhwZD9b0EF/hdi8gMBZw5qYRGA=";
+        }
+        ."${flavor + bits}";
+    };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
+    # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
+    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
+  ];
+
+  buildInputs = [ nwEnv ];
+  appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [
+    nwEnv
+    stdenv.cc.libc
+    stdenv.cc.cc
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    )
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/nwjs
+    cp -R * $out/share/nwjs
+    find $out/share/nwjs
+
+    ln -s ${lib.getLib systemd}/lib/libudev.so $out/share/nwjs/libudev.so.0
+
+    mkdir -p $out/bin
+    ln -s $out/share/nwjs/nw $out/bin
+
+    mkdir $out/lib
+    ln -s $out/share/nwjs/lib/libnw.so $out/lib/libnw.so
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "App runtime based on Chromium and node.js";
+    homepage = "https://nwjs.io/";
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.mikaelfangel ];
+    mainProgram = "nw";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/pa/pantalaimon/package.nix b/pkgs/by-name/pa/pantalaimon/package.nix
new file mode 100644
index 000000000000..d4dccd139d94
--- /dev/null
+++ b/pkgs/by-name/pa/pantalaimon/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+  nixosTests,
+  enableDbusUi ? true,
+  wrapGAppsHook3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pantalaimon";
+  version = "0.10.6";
+  pyproject = true;
+
+  # pypi tarball miss tests
+  src = fetchFromGitHub {
+    owner = "matrix-org";
+    repo = "pantalaimon";
+    rev = version;
+    hash = "sha256-g+ZWarZnjlSOpD75yf53Upqj1qDlil7pdbfEsMAsjh0=";
+  };
+
+  build-system = [
+    installShellFiles
+  ]
+  ++ (with python3Packages; [
+    setuptools
+  ]);
+
+  pythonRelaxDeps = [
+    "matrix-nio"
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      aiohttp
+      attrs
+      cachetools
+      click
+      janus
+      keyring
+      logbook
+      (matrix-nio.override { withOlm = true; })
+      peewee
+      platformdirs
+      prompt-toolkit
+    ]
+    ++ lib.optionals enableDbusUi optional-dependencies.ui;
+
+  optional-dependencies.ui = with python3Packages; [
+    dbus-python
+    notify2
+    pygobject3
+    pydbus
+  ];
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      aioresponses
+      faker
+      pytest-aiohttp
+      pytestCheckHook
+    ]
+    ++ lib.concatAttrValues optional-dependencies;
+
+  nativeBuildInputs = lib.optionals enableDbusUi [
+    wrapGAppsHook3
+  ];
+
+  dontWrapGApps = enableDbusUi;
+  makeWrapperArgs = lib.optionals enableDbusUi [
+    "\${gappsWrapperArgs[@]}"
+  ];
+
+  # darwin has difficulty communicating with server, fails some integration tests
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  postInstall = ''
+    installManPage docs/man/*.[1-9]
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) pantalaimon;
+  };
+
+  meta = {
+    description = "End-to-end encryption aware Matrix reverse proxy daemon";
+    homepage = "https://github.com/matrix-org/pantalaimon";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ valodim ];
+  };
+}
diff --git a/pkgs/by-name/pi/pinegrow/package.nix b/pkgs/by-name/pi/pinegrow/package.nix
new file mode 100644
index 000000000000..fdcb41335c28
--- /dev/null
+++ b/pkgs/by-name/pi/pinegrow/package.nix
@@ -0,0 +1,111 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  unzip,
+  udev,
+  nwjs,
+  gcc-unwrapped,
+  autoPatchelfHook,
+  gsettings-desktop-schemas,
+  gtk3,
+  wrapGAppsHook3,
+  makeWrapper,
+  pinegrowVersion ? "7",
+}:
+
+let
+  # major version upgrade requires a new license. So keep version 6 around.
+  versions = {
+    "6" = {
+      version = "6.8";
+      src = fetchurl {
+        url = "https://download.pinegrow.com/PinegrowLinux64.${versions."6".version}.zip";
+        hash = "sha256-gqRmu0VR8Aj57UwYYLKICd4FnYZMhM6pTTSGIY5MLMk=";
+      };
+    };
+    "7" = {
+      version = "7.8";
+      src = fetchurl {
+        url = "https://github.com/Pinegrow/PinegrowReleases/releases/download/pg${
+          builtins.substring 0 4 (versions."7".version)
+        }/PinegrowLinux64.${versions."7".version}.zip";
+        hash = "sha256-tYQfPfzKRwClNwgSoJfMwG3LHhi3O/iFuuwIVHS8OXk=";
+      };
+    };
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "pinegrow";
+  # deactivate auto update, because an old 6.21 version is getting mixed up
+  # see e.g. https://github.com/NixOS/nixpkgs/pull/184460
+  version = versions.${pinegrowVersion}.version; # nixpkgs-update: no auto update
+
+  src = versions.${pinegrowVersion}.src;
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    udev
+    nwjs
+    gcc-unwrapped
+    gsettings-desktop-schemas
+    gtk3
+  ];
+
+  dontWrapGApps = true;
+  makeWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        gcc-unwrapped.lib
+        gtk3
+        udev
+      ]
+    }"
+    "--prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}"
+  ];
+
+  sourceRoot = ".";
+
+  dontUnpack = true;
+
+  # Extract and copy executable in $out/bin
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/applications $out/bin $out/opt/bin
+    # we can't unzip it in $out/lib, because nw.js will start with
+    # an empty screen. Therefore it will be unzipped in a non-typical
+    # folder and symlinked.
+    unzip -q $src -d $out/opt/pinegrow
+    substituteInPlace $out/opt/pinegrow/Pinegrow.desktop \
+      --replace 'Exec=sh -c "$(dirname %k)/PinegrowLibrary"' 'Exec=sh -c "$out/bin/pinegrow"'
+    mv $out/opt/pinegrow/Pinegrow.desktop $out/share/applications/pinegrow.desktop
+    ln -s $out/opt/pinegrow/PinegrowLibrary $out/bin/pinegrow
+
+    runHook postInstall
+  '';
+
+  # GSETTINGS_SCHEMAS_PATH is not set in installPhase
+  preFixup = ''
+    wrapProgram $out/bin/pinegrow \
+      ''${makeWrapperArgs[@]} \
+      ''${gappsWrapperArgs[@]}
+  '';
+
+  meta = {
+    homepage = "https://pinegrow.com";
+    description = "UI Web Editor";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = with lib.licenses; [ unfreeRedistributable ];
+    maintainers = with lib.maintainers; [ gador ];
+    mainProgram = "pinegrow";
+  };
+}
diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
new file mode 100644
index 000000000000..f7d808b2cd30
--- /dev/null
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -0,0 +1,118 @@
+{
+  stdenv,
+  lib,
+  pandoc,
+  typst,
+  esbuild,
+  deno,
+  fetchurl,
+  dart-sass,
+  rWrapper,
+  rPackages,
+  extraRPackages ? [ ],
+  makeWrapper,
+  runCommand,
+  python3,
+  quarto,
+  extraPythonPackages ? ps: [ ],
+  sysctl,
+  which,
+}:
+
+let
+  rWithPackages = rWrapper.override {
+    packages = [
+      rPackages.rmarkdown
+    ]
+    ++ extraRPackages;
+  };
+
+  pythonWithPackages = python3.withPackages (
+    ps:
+    with ps;
+    [
+      jupyter
+      ipython
+    ]
+    ++ (extraPythonPackages ps)
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "quarto";
+  version = "1.9.37";
+
+  src = fetchurl {
+    url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";
+    hash = "sha256-ePzZDpg+Pn2+Pw0ZIcwQJTweynuSwg3UvCo8G8oKmvU=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    which
+  ];
+
+  dontStrip = true;
+
+  preFixup = ''
+    wrapProgram $out/bin/quarto \
+      --set-default QUARTO_DENO ${lib.getExe deno} \
+      --set-default QUARTO_PANDOC ${lib.getExe pandoc} \
+      --set-default QUARTO_ESBUILD ${lib.getExe esbuild} \
+      --set-default QUARTO_DART_SASS ${lib.getExe dart-sass} \
+      --set-default QUARTO_TYPST ${lib.getExe typst} \
+      ${lib.optionalString (rWrapper != null) "--set-default QUARTO_R ${rWithPackages}/bin/R"} \
+      ${
+        lib.optionalString (python3 != null) "--set-default QUARTO_PYTHON ${pythonWithPackages}/bin/python3"
+      } \
+      ${lib.optionalString (
+        rWrapper != null
+      ) "--set-default RETICULATE_PYTHON ${pythonWithPackages.interpreter}"}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share
+
+    rm -r bin/tools
+
+    mv bin/* $out/bin
+    mv share/* $out/share
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    quarto-check =
+      runCommand "quarto-check"
+        {
+          nativeBuildInputs = [ which ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ sysctl ];
+        }
+        ''
+          export HOME="$(mktemp -d)"
+          ${quarto}/bin/quarto check
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Open-source scientific and technical publishing system built on Pandoc";
+    mainProgram = "quarto";
+    longDescription = ''
+      Quarto is an open-source scientific and technical publishing system built on Pandoc.
+      Quarto documents are authored using markdown, an easy to write plain text format.
+    '';
+    homepage = "https://quarto.org/";
+    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      minijackson
+      mrtarantoga
+    ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+      binaryBytecode
+    ];
+  };
+})
diff --git a/pkgs/by-name/ta/tartube/package.nix b/pkgs/by-name/ta/tartube/package.nix
new file mode 100644
index 000000000000..ef09ad9d26b3
--- /dev/null
+++ b/pkgs/by-name/ta/tartube/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  gobject-introspection,
+  gtk3,
+  libnotify,
+  pango,
+  python3Packages,
+  wrapGAppsHook3,
+  youtube-dl,
+  glib,
+  ffmpeg,
+  aria2,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "tartube";
+  version = "2.5.164";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "axcore";
+    repo = "tartube";
+    tag = "v${version}";
+    sha256 = "sha256-PPvbdxxGUYUKL+5exO5+iO5ObJgjzFejZIIDA17hvYo=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  strictDeps = false;
+
+  propagatedBuildInputs = with python3Packages; [
+    moviepy
+    pygobject3
+    pyxdg
+    requests
+    feedparser
+    playsound
+    ffmpeg
+    matplotlib
+    aria2
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    gtk3
+    glib
+    libnotify
+    pango
+  ];
+
+  postPatch = ''
+    sed -i "/^\s*'pgi',$/d" setup.py
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/{man/man1,applications,pixmaps}
+    cp pack/tartube.1 $out/share/man/man1
+    cp pack/tartube.desktop $out/share/applications
+    cp pack/tartube.{png,xpm} $out/share/pixmaps
+  '';
+
+  doCheck = false;
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ youtube-dl ]}"
+  ];
+
+  meta = {
+    description = "GUI front-end for youtube-dl";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mkg20001 ];
+    homepage = "https://tartube.sourceforge.io/";
+    mainProgram = "tartube";
+  };
+}
diff --git a/pkgs/development/interpreters/acl2/0001-path-changes-for-nix.patch b/pkgs/development/interpreters/acl2/0001-path-changes-for-nix.patch
deleted file mode 100644
index f87b389ff09b..000000000000
--- a/pkgs/development/interpreters/acl2/0001-path-changes-for-nix.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 2c7829aec41f6915bda2a23af57f0b39b075a70b Mon Sep 17 00:00:00 2001
-From: C4 Patino <c4patino@gmail.com>
-Date: Wed, 3 Sep 2025 22:43:05 -0500
-Subject: [PATCH] path changes for nix
-
----
- books/build/features.sh                                     | 1 +
- books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp          | 6 +-----
- .../bundle/software/cl+ssl-20231021-git/src/reload.lisp     | 2 ++
- 3 files changed, 4 insertions(+), 5 deletions(-)
-
-diff --git a/books/build/features.sh b/books/build/features.sh
-index 20ef1f1cc7..e8a16396e3 100755
---- a/books/build/features.sh
-+++ b/books/build/features.sh
-@@ -125,6 +125,7 @@ EOF
- fi
- 
- echo "Determining whether an ipasir shared library is installed" 1>&2
-+IPASIR_SHARED_LIBRARY=${IPASIR_SHARED_LIBRARY:-@libipasir@}
- if check_ipasir; then
-     cat >> Makefile-features <<EOF
- export OS_HAS_IPASIR ?= 1
-diff --git a/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp b/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp
-index 762e4ad4c0..abc95d0ad8 100644
---- a/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp
-+++ b/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp
-@@ -30,11 +30,7 @@
- 
- (er-let* ((libname (acl2::getenv$ "IPASIR_SHARED_LIBRARY" acl2::*the-live-state*)))
-   (handler-case
--      (cffi::load-foreign-library
--       (or libname
--           (cw "WARNING: $IPASIR_SHARED_LIBRARY not specified, ~
--                defaulting to \"libipasirglucose4.so\"")
--           "libipasirglucose4.so"))
-+(cffi::load-foreign-library (or libname "@libipasir@"))
-     (error () (er hard? 'load-ipasir-shardlib-raw
-                   "Couldn't load ipasir shared library from ~s0."
-                   libname))))
-diff --git a/books/quicklisp/bundle/software/cl+ssl-20231021-git/src/reload.lisp b/books/quicklisp/bundle/software/cl+ssl-20231021-git/src/reload.lisp
-index 05ab8837d0..fb60937580 100644
---- a/books/quicklisp/bundle/software/cl+ssl-20231021-git/src/reload.lisp
-+++ b/books/quicklisp/bundle/software/cl+ssl-20231021-git/src/reload.lisp
-@@ -14,6 +14,8 @@
- ;;;     put this directly into ffi.lisp
- 
- (in-package :cl+ssl)
-+(cl+ssl/config:define-libssl-path "@libssl@")
-+(cl+ssl/config:define-libcrypto-path "@libcrypto@")
- 
- ;; The default OS-X libssl seems have had insufficient crypto algos
- ;; (missing TLSv1_[1,2]_XXX methods,
--- 
-2.50.1
-
diff --git a/pkgs/development/interpreters/acl2/default.nix b/pkgs/development/interpreters/acl2/default.nix
deleted file mode 100644
index 78929aaf06ae..000000000000
--- a/pkgs/development/interpreters/acl2/default.nix
+++ /dev/null
@@ -1,208 +0,0 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  runCommandLocal,
-  makeWrapper,
-  replaceVars,
-  sbcl,
-  which,
-  perl,
-  hostname,
-  openssl,
-  glucose,
-  minisat,
-  abc-verifier,
-  z3,
-  python3,
-  certifyBooks ? true,
-}@args:
-
-let
-  # Disable immobile space so we don't run out of memory on large books, and
-  # supply 2GB of dynamic space to avoid exhausting the heap while building the
-  # ACL2 system itself; see
-  # https://www.cs.utexas.edu/users/moore/acl2/current/HTML/installation/requirements.html#Obtaining-SBCL
-  sbcl' = args.sbcl.overrideAttrs { disableImmobileSpace = true; };
-  sbcl = runCommandLocal args.sbcl.name { nativeBuildInputs = [ makeWrapper ]; } ''
-    makeWrapper ${sbcl'}/bin/sbcl $out/bin/sbcl \
-      --add-flags "--dynamic-space-size 2000"
-  '';
-
-in
-stdenv.mkDerivation rec {
-  pname = "acl2";
-  version = "8.6";
-
-  src = fetchFromGitHub {
-    owner = "acl2-devel";
-    repo = "acl2-devel";
-    rev = version;
-    sha256 = "sha256-fF9bbEacwCHP1m/eVgFrTD4Ne7L2mzq0K9vJ1tiy9go=";
-  };
-
-  # You can swap this out with any other IPASIR implementation at
-  # build time by using overrideAttrs (make sure the derivation you
-  # use has a "libname" attribute so we can plug it into the patch
-  # below).  Or, you can override it at runtime by setting the
-  # $IPASIR_SHARED_LIBRARY environment variable.
-  libipasir = callPackage ./libipasirglucose4 { };
-
-  patches = [
-    # The upstream fix for the input-files macro regression
-    (fetchpatch {
-      url = "https://github.com/acl2/acl2/commit/be39e7835f1c68008c17188d2f65eeaef61632fa.patch";
-      hash = "sha256-pZ/r0vlyJz7ymYfrVtHDxsLdw0M/MJStBH42ZLO7Fs4=";
-    })
-
-    (replaceVars ./0001-path-changes-for-nix.patch {
-      libipasir = "${libipasir}/lib/${libipasir.libname}";
-      libssl = "${lib.getLib openssl}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}";
-      libcrypto = "${lib.getLib openssl}/lib/libcrypto${stdenv.hostPlatform.extensions.sharedLibrary}";
-    })
-  ];
-
-  # We need the timestamps on the source tree to be stable for certification to
-  # work properly, so reset them here as necessary after patching
-  postPatch = ''
-    find . -type f -newer "$src" -execdir touch -r "$src" {} +
-  '';
-
-  nativeBuildInputs = lib.optional certifyBooks makeWrapper;
-
-  buildInputs = [
-    # ACL2 itself only needs a Common Lisp compiler/interpreter:
-    sbcl
-  ]
-  ++ lib.optionals certifyBooks [
-    # To build community books, we need Perl and a couple of utilities:
-    which
-    perl
-    hostname
-    # Some of the books require one or more of these external tools:
-    glucose
-    minisat
-    abc-verifier
-    libipasir
-    z3
-    (python3.withPackages (ps: [ ps.z3-solver ]))
-  ];
-
-  # NOTE: Parallel building can be memory-intensive depending on the number of
-  # concurrent jobs.  For example, this build has been seen to use >120GB of
-  # RAM on an 85 core machine.
-  enableParallelBuilding = true;
-
-  preConfigure = ''
-    # When certifying books, ACL2 doesn't like $HOME not existing.
-    export HOME=$(pwd)/fake-home
-  ''
-  + lib.optionalString certifyBooks ''
-    # Some books also care about $USER being nonempty.
-    export USER=nobody
-  '';
-
-  postConfigure = ''
-    # ACL2 and its books need to be built in place in the out directory because
-    # the proof artifacts are not relocatable. Since ACL2 mostly expects
-    # everything to exist in the original source tree layout, we put it in
-    # $out/share/${pname} and create symlinks in $out/bin as necessary.
-    mkdir -p $out/share/${pname}
-    cp -pR . $out/share/${pname}
-    cd $out/share/${pname}
-  '';
-
-  preBuild = "mkdir -p $HOME";
-  makeFlags = [
-    "LISP=${sbcl}/bin/sbcl"
-    "ACL2_MAKE_LOG=NONE"
-  ];
-
-  doCheck = true;
-  checkTarget = "mini-proveall";
-
-  installPhase = ''
-    mkdir -p $out/bin
-    ln -s $out/share/${pname}/saved_acl2           $out/bin/${pname}
-  ''
-  + lib.optionalString certifyBooks ''
-    ln -s $out/share/${pname}/books/build/cert.pl  $out/bin/${pname}-cert
-    ln -s $out/share/${pname}/books/build/clean.pl $out/bin/${pname}-clean
-  '';
-
-  preDistPhases = [ (if certifyBooks then "certifyBooksPhase" else "removeBooksPhase") ];
-
-  certifyBooksPhase = ''
-    # Certify the community books
-    pushd $out/share/${pname}/books
-    makeFlags="ACL2=$out/share/${pname}/saved_acl2"
-    buildFlags="all"
-    buildPhase
-
-    # Clean up some stuff to save space
-    find -name '*@useless-runes.lsp' -execdir rm {} +  # saves ~1GB of space
-    find -name '*.cert.out' -execdir gzip {} +         # saves ~400MB of space
-
-    popd
-  '';
-
-  removeBooksPhase = ''
-    # Delete the community books
-    rm -rf $out/share/${pname}/books
-  '';
-
-  meta = {
-    description = "Interpreter and prover for a Lisp dialect";
-    mainProgram = "acl2";
-    longDescription = ''
-      ACL2 is a logic and programming language in which you can model computer
-      systems, together with a tool to help you prove properties of those
-      models. "ACL2" denotes "A Computational Logic for Applicative Common
-      Lisp".
-
-      ACL2 is part of the Boyer-Moore family of provers, for which its authors
-      have received the 2005 ACM Software System Award.
-
-      This package installs the main ACL2 executable ${pname}, as well as the
-      build tools cert.pl and clean.pl, renamed to ${pname}-cert and
-      ${pname}-clean.
-
-    ''
-    + (
-      if certifyBooks then
-        ''
-          The community books are also included and certified with the `make
-          everything` target.
-        ''
-      else
-        ''
-          The community books are not included in this package.
-        ''
-    );
-    homepage = "https://www.cs.utexas.edu/users/moore/acl2/";
-    downloadPage = "https://github.com/acl2-devel/acl2-devel/releases";
-    license =
-      with lib.licenses;
-      [
-        # ACL2 itself is bsd3
-        bsd3
-      ]
-      ++ lib.optionals certifyBooks [
-        # The community books are mostly bsd3 or mit but with a few
-        # other things thrown in.
-        mit
-        gpl2
-        llgpl21
-        cc0
-        publicDomain
-        unfreeRedistributable
-      ];
-    maintainers = with lib.maintainers; [
-      kini
-      raskin
-    ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/interpreters/acl2/libipasirglucose4/0001-Support-shared-library-build.patch b/pkgs/development/interpreters/acl2/libipasirglucose4/0001-Support-shared-library-build.patch
deleted file mode 100644
index c78fa1ab925a..000000000000
--- a/pkgs/development/interpreters/acl2/libipasirglucose4/0001-Support-shared-library-build.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-From 0f48e046f44624f4d4d8255ac5bd26397a38f16c Mon Sep 17 00:00:00 2001
-From: Keshav Kini <keshav.kini@gmail.com>
-Date: Sun, 23 Feb 2020 14:09:30 -0800
-Subject: [PATCH] Support shared library build
-
-Patch taken from [the ACL2 Books documentation][1].
-
-- Add " -fPIC" to the CXXFLAGS to build position-independent code,
-  required for shared libraries.
-
-- Add the line "export CXXFLAGS" below the setting of CXXFLAGS, so that
-  those flags apply to the recursive make of the core solver library.
-
-- Fix a typo: replace the occurrence of "CXXLAGS" with "CXXFLAGS".
-
-[1]: http://www.cs.utexas.edu/users/moore/acl2/v8-2/combined-manual/index.html?topic=IPASIR____BUILDING-AN-IPASIR-SOLVER-LIBRARY
----
- makefile | 5 +++--
- 1 file changed, 3 insertions(+), 2 deletions(-)
-
-diff --git a/makefile b/makefile
-index 07121de..4e85c4b 100755
---- a/makefile
-+++ b/makefile
-@@ -29,7 +29,8 @@ TARGET=libipasir$(SIG).a
- 
- CXX=g++  
- 
--CXXFLAGS= -g -std=c++11 -Wall -DNDEBUG -O3
-+CXXFLAGS= -g -std=c++11 -Wall -DNDEBUG -O3 -fPIC
-+export CXXFLAGS
- 
- #-----------------------------------------------------------------------#
- #- REQUIRED TOP RULES --------------------------------------------------#
-@@ -67,7 +68,7 @@ libipasir$(SIG).a: .FORCE
- #-----------------------------------------------------------------------#
- 
- ipasir$(NAME)glue.o: ipasir$(NAME)glue.cc ipasir.h makefile
--	$(CXX) -g  -std=c++11 $(CXXLAGS) \
-+	$(CXX) -g  -std=c++11 $(CXXFLAGS) \
- 	  -DVERSION=\"$(VERSION)\" \
- 	  -I$(DIR) -I$(DIR)/core -c ipasir$(NAME)glue.cc
- 
--- 
-2.23.1
-
diff --git a/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix b/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix
deleted file mode 100644
index e52e45ee1a03..000000000000
--- a/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zlib,
-  unzip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libipasirglucose4";
-  # This library has no version number AFAICT (beyond generally being based on
-  # Glucose 4.x), but it was submitted to the 2017 SAT competition so let's use
-  # that as the version number, I guess.
-  version = "2017";
-
-  libname = pname + stdenv.hostPlatform.extensions.sharedLibrary;
-
-  src = fetchurl {
-    url = "https://baldur.iti.kit.edu/sat-competition-2017/solvers/incremental/glucose-ipasir.zip";
-    sha256 = "0xchgady9vwdh8frmc8swz6va53igp2wj1y9sshd0g7549n87wdj";
-  };
-  nativeBuildInputs = [ unzip ];
-
-  buildInputs = [ zlib ];
-
-  sourceRoot = "sat/glucose4";
-  patches = [ ./0001-Support-shared-library-build.patch ];
-
-  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
-
-  postBuild = ''
-    $CXX -shared -o ${libname} \
-        ${lib.optionalString (!stdenv.cc.isClang) "-Wl,-soname,${libname}"} \
-        ipasirglucoseglue.o libipasirglucose4.a
-  '';
-
-  installPhase = ''
-    install -D ${libname} $out/lib/${libname}
-  '';
-
-  meta = {
-    description = "Shared library providing IPASIR interface to the Glucose SAT solver";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ kini ];
-  };
-}
diff --git a/pkgs/development/libraries/ipu6-camera-hal/default.nix b/pkgs/development/libraries/ipu6-camera-hal/default.nix
deleted file mode 100644
index a3f379b092ea..000000000000
--- a/pkgs/development/libraries/ipu6-camera-hal/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  # build
-  cmake,
-  pkg-config,
-
-  # runtime
-  expat,
-  ipu6-camera-bins,
-  libtool,
-  gst_all_1,
-  libdrm,
-
-  # Pick one of
-  # - ipu6 (Tiger Lake)
-  # - ipu6ep (Alder Lake)
-  # - ipu6epmtl (Meteor Lake)
-  ipuVersion ? "ipu6",
-}:
-let
-  ipuTarget =
-    {
-      "ipu6" = "ipu_tgl";
-      "ipu6ep" = "ipu_adl";
-      "ipu6epmtl" = "ipu_mtl";
-    }
-    .${ipuVersion};
-in
-stdenv.mkDerivation {
-  pname = "${ipuVersion}-camera-hal";
-  version = "unstable-2025-06-27";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "ipu6-camera-hal";
-    tag = "20250923_ov02e"; # Released on 2025-06-27
-    hash = "sha256-ZWwszteRmUBn0wGgN5rmzw/onfzBoPGadcmpk+93kAM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
-    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-    "-DBUILD_CAMHAL_ADAPTOR=ON"
-    "-DBUILD_CAMHAL_PLUGIN=ON"
-    "-DIPU_VERSIONS=${ipuVersion}"
-    "-DUSE_PG_LITE_PIPE=ON"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error"
-  ];
-
-  enableParallelBuilding = true;
-
-  buildInputs = [
-    expat
-    ipu6-camera-bins
-    libtool
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    libdrm
-  ];
-
-  postPatch = ''
-    substituteInPlace src/platformdata/PlatformData.h \
-      --replace '/usr/share/' "${placeholder "out"}/share/" \
-      --replace '#define CAMERA_DEFAULT_CFG_PATH "/etc/camera/"' '#define CAMERA_DEFAULT_CFG_PATH "${placeholder "out"}/etc/camera/"'
-  '';
-
-  postInstall = ''
-    mkdir -p $out/include/${ipuTarget}/
-    cp -r $src/include $out/include/${ipuTarget}/libcamhal
-  '';
-
-  postFixup = ''
-    for lib in $out/lib/*.so; do
-      patchelf --add-rpath "${ipu6-camera-bins}/lib" $lib
-    done
-  '';
-
-  passthru = {
-    inherit ipuVersion ipuTarget;
-  };
-
-  meta = {
-    description = "HAL for processing of images in userspace";
-    homepage = "https://github.com/intel/ipu6-camera-hal";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/development/libraries/jabcode/default.nix b/pkgs/development/libraries/jabcode/default.nix
deleted file mode 100644
index 5f5188982d76..000000000000
--- a/pkgs/development/libraries/jabcode/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  subproject ? "library", # one of "library", "reader" or  "writer"
-  zlib,
-  libpng,
-  libtiff,
-  jabcode,
-}:
-let
-  subdir = lib.getAttr subproject {
-    "library" = "jabcode";
-    "reader" = "jabcodeReader";
-    "writer" = "jabcodeWriter";
-  };
-in
-stdenv.mkDerivation {
-  pname = "jabcode-${subproject}";
-  version = "unstable-2022-06-17";
-  src = fetchFromGitHub {
-    repo = "jabcode";
-    owner = "jabcode";
-    rev = "ee0e4c88b9f3c1da46d6f679ee8b69c547907c20";
-    hash = "sha256-GjRkDWefQFdT4i9hRcQhYsY4beMUIXxy38I5lsQytyA=";
-  };
-
-  nativeBuildInputs = [
-    zlib
-    libpng
-    libtiff
-  ]
-  ++ lib.optionals (subproject != "library") [ jabcode ];
-
-  postPatch = ''
-    substituteInPlace src/jabcode/Makefile src/jabcodeReader/Makefile src/jabcodeWriter/Makefile \
-      --replace-fail "CC 	= \$(PREFIX)gcc" ""
-    # remove bundled library binaries to force using system libraries
-    rm -rf src/jabcode/lib
-  '';
-
-  preConfigure = "cd src/${subdir}";
-
-  installPhase =
-    if subproject == "library" then
-      ''
-        mkdir -p $out/lib
-        cp build/* $out/lib
-      ''
-    else
-      ''
-        mkdir -p $out/bin
-        cp -RT bin $out/bin
-      '';
-
-  meta = {
-    description = "High-capacity 2D color bar code (${subproject})";
-    longDescription = "JAB Code (Just Another Bar Code) is a high-capacity 2D color bar code, which can encode more data than traditional black/white (QR) codes. This is the ${subproject} part.";
-    homepage = "https://jabcode.org/";
-    license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.xaverdh ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
deleted file mode 100644
index 50140fcc6cb4..000000000000
--- a/pkgs/development/libraries/libint/default.nix
+++ /dev/null
@@ -1,261 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  libtool,
-  python3,
-  perl,
-  gmpxx,
-  mpfr,
-  boost,
-  eigen,
-  gfortran,
-  cmake,
-  enableFMA ? stdenv.hostPlatform.fmaSupport,
-  enableFortran ? true,
-  enableSSE ? (!enableFortran) && stdenv.hostPlatform.isx86_64,
-
-  # Maximum angular momentum of basis functions
-  # 7 is required for def2/J auxiliary basis on 3d metals upwards
-  maxAm ? 7,
-
-  # ERI derivative order for 4-, 3- and 2-centre ERIs.
-  # 2nd derivatives are defaults and allow gradients Hessians with density fitting
-  # Setting them to zero disables derivatives.
-  eriDeriv ? 2,
-  eri3Deriv ? 2,
-  eri2Deriv ? 2,
-
-  # Angular momentum for derivatives of ERIs. Takes a list of length $DERIV_ORD+1.
-  # Starting from index 0, each index i specifies the supported angular momentum
-  # for the derivative order i, e.g. [6,5,4] supports ERIs for l=6, their first
-  # derivatives for l=5 and their second derivatives for l=4.
-  eriAm ? (builtins.genList (i: maxAm - 1 - i) (eriDeriv + 1)),
-  eri3Am ? (builtins.genList (i: maxAm - i) (eri2Deriv + 1)),
-  eri2Am ? (builtins.genList (i: maxAm - i) (eri2Deriv + 1)),
-
-  # Same as above for optimised code. Higher optimisations take a long time.
-  eriOptAm ? (builtins.genList (i: maxAm - 3 - i) (eriDeriv + 1)),
-  eri3OptAm ? (builtins.genList (i: maxAm - 3 - i) (eri2Deriv + 1)),
-  eri2OptAm ? (builtins.genList (i: maxAm - 3 - i) (eri2Deriv + 1)),
-
-  # One-Electron integrals of all kinds including multipole integrals.
-  # Libint does not build them and their derivatives by default.
-  enableOneBody ? false,
-  oneBodyDerivOrd ? 2,
-  multipoleOrd ? 4, # Maximum order of multipole integrals, 4=octopoles
-
-  # Whether to enable generic code if angular momentum is unsupported
-  enableGeneric ? true,
-
-  # Support integrals over contracted Gaussian
-  enableContracted ? true,
-
-  # Spherical harmonics/Cartesian orbital conventions
-  cartGaussOrd ? "standard", # Ordering of Cartesian basis functions, "standard" is CCA
-  shGaussOrd ? "standard", # Ordering of spherical harmonic basis functions. "standard" is -l to +l, "guassian" is 0, 1, -1, 2, -2, ...
-  shellSet ? "standard",
-  eri3PureSh ? false, # Transformation of 3-centre ERIs into spherical harmonics
-  eri2PureSh ? false, # Transformation of 2-centre ERIs into spherical harmonics
-}:
-
-# Check that Fortran bindings are not used together with SIMD real type
-assert (if enableFortran then !enableSSE else true);
-
-# Check that a possible angular momentum for basis functions is used
-assert (maxAm >= 1 && maxAm <= 8);
-
-# Check for valid derivative order in ERIs
-assert (eriDeriv >= 0 && eriDeriv <= 4);
-assert (eri2Deriv >= 0 && eri2Deriv <= 4);
-assert (eri3Deriv >= 0 && eri3Deriv <= 4);
-
-# Ensure valid arguments for generated angular momenta in ERI derivatives are used.
-assert (
-  builtins.length eriAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eriAm)
-);
-assert (
-  builtins.length eri3Am == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri3Am)
-);
-assert (
-  builtins.length eri2Am == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri2Am)
-);
-
-# Ensure valid arguments for generated angular momenta in optimised ERI derivatives are used.
-assert (
-  builtins.length eriOptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eriOptAm)
-);
-assert (
-  builtins.length eri3OptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri3OptAm)
-);
-assert (
-  builtins.length eri2OptAm == eriDeriv + 1
-  && builtins.foldl' (a: b: a && b) true (map (a: a <= maxAm && a >= 0) eri2OptAm)
-);
-
-# Ensure a valid derivative order for one-electron integrals
-assert (oneBodyDerivOrd >= 0 && oneBodyDerivOrd <= 4);
-
-# Check that valid basis shell orders are used, see https://github.com/evaleev/libint/wiki
-assert (
-  builtins.elem cartGaussOrd [
-    "standard"
-    "intv3"
-    "gamess"
-    "orca"
-    "bagel"
-  ]
-);
-assert (
-  builtins.elem shGaussOrd [
-    "standard"
-    "gaussian"
-  ]
-);
-assert (
-  builtins.elem shellSet [
-    "standard"
-    "orca"
-  ]
-);
-
-let
-  pname = "libint";
-  version = "2.11.2";
-
-  meta = {
-    description = "Library for the evaluation of molecular integrals of many-body operators over Gaussian functions";
-    homepage = "https://github.com/evaleev/libint";
-    license = with lib.licenses; [
-      lgpl3Only
-      gpl3Only
-    ];
-    maintainers = with lib.maintainers; [
-      markuskowa
-      sheepforce
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-
-  codeGen = stdenv.mkDerivation {
-    inherit pname version;
-
-    src = fetchFromGitHub {
-      owner = "evaleev";
-      repo = "libint";
-      rev = "v${version}";
-      hash = "sha256-pqv3lpaLtbSNi1oC361YeCg57Bb8jQ8eNzU3q4US1vc=";
-    };
-
-    # Replace hardcoded "/bin/rm" with normal "rm"
-    postPatch = ''
-      for f in \
-        bin/ltmain.sh \
-        configure.ac \
-        src/bin/libint/Makefile \
-        src/lib/libint/Makefile.library \
-        tests/eri/Makefile \
-        tests/hartree-fock/Makefile \
-        tests/unit/Makefile; do
-          substituteInPlace $f --replace-warn "/bin/rm" "rm"
-      done
-    '';
-
-    nativeBuildInputs = [
-      autoconf
-      automake
-      libtool
-      mpfr
-      python3
-      perl
-      gmpxx
-    ]
-    ++ lib.optional enableFortran gfortran;
-
-    buildInputs = [
-      boost
-      eigen
-    ];
-
-    configureFlags = [
-      "--with-max-am=${toString maxAm}"
-      "--with-eri-max-am=${lib.concatStringsSep "," (map toString eriAm)}"
-      "--with-eri3-max-am=${lib.concatStringsSep "," (map toString eri3Am)}"
-      "--with-eri2-max-am=${lib.concatStringsSep "," (map toString eri2Am)}"
-      "--with-eri-opt-am=${lib.concatStringsSep "," (map toString eriOptAm)}"
-      "--with-eri3-opt-am=${lib.concatStringsSep "," (map toString eri3OptAm)}"
-      "--with-eri2-opt-am=${lib.concatStringsSep "," (map toString eri2OptAm)}"
-      "--with-cartgauss-ordering=${cartGaussOrd}"
-      "--with-shgauss-ordering=${shGaussOrd}"
-      "--with-shell-set=${shellSet}"
-    ]
-    ++ lib.optional enableFMA "--enable-fma"
-    ++ lib.optional (eriDeriv > 0) "--enable-eri=${toString eriDeriv}"
-    ++ lib.optional (eri2Deriv > 0) "--enable-eri2=${toString eri2Deriv}"
-    ++ lib.optional (eri3Deriv > 0) "--enable-eri3=${toString eri3Deriv}"
-    ++ lib.optionals enableOneBody [
-      "--enable-1body=${toString oneBodyDerivOrd}"
-      "--enable-1body-property-derivs"
-    ]
-    ++ lib.optional (multipoleOrd > 0) "--with-multipole-max-order=${toString multipoleOrd}"
-    ++ lib.optional enableGeneric "--enable-generic"
-    ++ lib.optional enableContracted "--enable-contracted-ints"
-    ++ lib.optional eri3PureSh "--enable-eri3-pure-sh"
-    ++ lib.optional eri2PureSh "--enable-eri2-pure-sh";
-
-    preConfigure = ''
-      ./autogen.sh
-    '';
-
-    makeFlags = [ "export" ];
-
-    installPhase = ''
-      mkdir -p $out
-      cp libint-${version}.tgz $out/.
-    '';
-
-    enableParallelBuilding = true;
-
-    inherit meta;
-  };
-
-  codeComp = stdenv.mkDerivation {
-    inherit pname version;
-
-    src = "${codeGen}/libint-${version}.tgz";
-
-    nativeBuildInputs = [
-      python3
-      cmake
-    ]
-    ++ lib.optional enableFortran gfortran;
-
-    buildInputs = [
-      boost
-      eigen
-    ];
-
-    # Default is just "double", but SSE2 is available on all x86_64 CPUs.
-    # AVX support is advertised, but does not work.
-    # Fortran interface is incompatible with changing the LIBINT2_REALTYPE.
-    cmakeFlags = [
-      "-DLIBINT2_SHGAUSS_ORDERING=${shGaussOrd}"
-    ]
-    ++ lib.optional enableFortran "-DENABLE_FORTRAN=ON"
-    ++ lib.optional enableSSE "-DLIBINT2_REALTYPE=libint2::simd::VectorSSEDouble";
-
-    # Can only build in the source-tree. A lot of preprocessing magic fails otherwise.
-    dontUseCmakeBuildDir = true;
-
-    inherit meta;
-  };
-
-in
-codeComp
diff --git a/pkgs/development/libraries/librealsense/0001-fix-pybind11.patch b/pkgs/development/libraries/librealsense/0001-fix-pybind11.patch
deleted file mode 100644
index 1468eb5847d7..000000000000
--- a/pkgs/development/libraries/librealsense/0001-fix-pybind11.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 1d4f6917c1e71c6f4716be844bc4ef99e07a64f1 Mon Sep 17 00:00:00 2001
-From: Peder Bergebakken Sundt <pbsds@hotmail.com>
-Date: Tue, 5 May 2026 20:58:35 +0200
-Subject: [PATCH] Fix building with pybind11 v3.0.2
-
-pyrealsense2 fails to build with pybind11 v3.0.2
-
-Build error log: https://cache.nixos.org/log/kcry0khph8g0crka6zzkznn8izfvsrq1-librealsense-2.56.3.drv
-
-Cause: https://github.com/pybind/pybind11/pull/5533
-
-I based this fix on https://github.com/NGSolve/netgen/commit/ceacae3844ed2f0c48c8b6a3a82904b16c594f41
-
-I'm not very familiar with pybind11, please double check whether this fix is correct.
----
- wrappers/python/pyrs_frame.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/wrappers/python/pyrs_frame.cpp b/wrappers/python/pyrs_frame.cpp
-index c5e07bd17f..a2a974eb1b 100644
---- a/wrappers/python/pyrs_frame.cpp
-+++ b/wrappers/python/pyrs_frame.cpp
-@@ -144,7 +144,7 @@ void init_frame(py::module &m) {
-         .def_property_readonly("frame_number", &rs2::frame::get_frame_number, "The frame number. Identical to calling get_frame_number.")
-         .def("get_data_size", &rs2::frame::get_data_size, "Retrieve data size from frame handle.")
-         .def("get_data", get_frame_data, "Retrieve data from the frame handle.", py::keep_alive<0, 1>())
--        .def_property_readonly("data", get_frame_data, "Data from the frame handle. Identical to calling get_data.", py::keep_alive<0, 1>())
-+        .def_property_readonly("data", py::cpp_function(get_frame_data, "Data from the frame handle. Identical to calling get_data.", py::keep_alive<0, 1>()))
-         .def("get_profile", &rs2::frame::get_profile, "Retrieve stream profile from frame handle.")
-         .def_property_readonly("profile", &rs2::frame::get_profile, "Stream profile from frame handle. Identical to calling get_profile.")
-         .def("keep", &rs2::frame::keep, "Keep the frame, otherwise if no refernce to the frame, the frame will be released.")
diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
deleted file mode 100644
index abef5142282f..000000000000
--- a/pkgs/development/libraries/librealsense/default.nix
+++ /dev/null
@@ -1,196 +0,0 @@
-{
-  stdenv,
-  config,
-  coreutils,
-  lib,
-  fetchFromGitHub,
-  runtimeShell,
-  cmake,
-  gnugrep,
-  gawk,
-  libusb1,
-  nlohmann_json,
-  ninja,
-  makeWrapper,
-  pkg-config,
-  gcc,
-  libgbm,
-  gtk3,
-  glfw,
-  libGLU,
-  curl,
-  v4l-utils,
-  cudaSupport ? config.cudaSupport,
-  cudaPackages ? { },
-  enablePython ? false,
-  pythonPackages ? null,
-  enableExamples ? enableGUI, # currently broken without enableGUI
-  enableGUI ? false,
-}:
-
-assert cudaSupport -> (cudaPackages ? cudatoolkit && cudaPackages.cudatoolkit != null);
-assert enablePython -> pythonPackages != null;
-assert enableGUI -> enableExamples;
-
-let
-  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
-in
-
-stdenv'.mkDerivation rec {
-  pname = "librealsense";
-  version = "2.57.7";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "IntelRealSense";
-    repo = "librealsense";
-    rev = "v${version}";
-    sha256 = "sha256-d/FkvnUa7CqW25ZG8PY9+cd7uRL4zC1Md/JT8B/qAKU=";
-  };
-
-  buildInputs = [
-    libusb1
-    gcc.cc.lib
-    nlohmann_json
-  ]
-  ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
-  ++ lib.optionals enablePython (
-    with pythonPackages;
-    [
-      python
-      pybind11
-    ]
-  )
-  ++ lib.optionals (enableExamples || enableGUI) [
-    glfw
-  ]
-  ++ lib.optionals enableGUI [
-    libgbm
-    gtk3
-    libGLU
-    curl
-  ];
-
-  patches = [
-    ./py_pybind11_no_external_download.patch
-    ./install-presets.patch
-    # upstream pr: https://github.com/realsenseai/librealsense/pull/15022
-    ./0001-fix-pybind11.patch
-  ];
-
-  postPatch = ''
-    # use nixpkgs nlohmann_json instead of fetching it
-    substituteInPlace third-party/CMakeLists.txt \
-      --replace-fail \
-        'include(CMake/external_json.cmake)' \
-        'find_package(nlohmann_json 3.11.3 REQUIRED)'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    makeWrapper
-  ]
-  ++ lib.optionals cudaSupport [
-    cudaPackages.cuda_nvcc
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_EXAMPLES=${lib.boolToString enableExamples}"
-    "-DBUILD_GRAPHICAL_EXAMPLES=${lib.boolToString enableGUI}"
-    "-DBUILD_GLSL_EXTENSIONS=${lib.boolToString enableGUI}"
-    "-DCHECK_FOR_UPDATES=OFF" # activated by BUILD_GRAPHICAL_EXAMPLES, will make it download and compile libcurl
-  ]
-  ++ lib.optionals enablePython [
-    "-DBUILD_PYTHON_BINDINGS:bool=true"
-    "-DXXNIX_PYTHON_SITEPACKAGES=${placeholder "out"}/${pythonPackages.python.sitePackages}"
-  ]
-  ++ lib.optional cudaSupport "-DBUILD_WITH_CUDA:bool=true";
-
-  # ensure python package contains its __init__.py. for some reason the install
-  # script does not do this, and it's questionable if intel knows it should be
-  # done
-  # ( https://github.com/IntelRealSense/meta-intel-realsense/issues/20 )
-  postInstall = ''
-    libexec=$out/libexec
-
-    mkdir -p $out/lib/udev/rules.d
-    mkdir -p $libexec
-
-    # To be consumed via services.udev.packages.
-    install -m644 ../config/99-realsense-d4xx-mipi-dfu.rules $out/lib/udev/rules.d
-    install -m644 ../config/99-realsense-libusb.rules $out/lib/udev/rules.d
-
-    # Copy all binaries used by rules.
-    install -m755 ../config/usb-R200-in $libexec
-    install -m755 ../config/usb-R200-in_udev $libexec
-    install -m755 ../scripts/rs-enum.sh $libexec
-    install -m755 ../scripts/rs_ipu6_d457_bind.sh $libexec
-
-    # Patch all shebangs.
-    patchShebangs $libexec
-
-    substituteInPlace $libexec/usb-R200-in_udev \
-      --replace-fail '/usr/local/bin/usb-R200-in' $libexec/usb-R200-i
-
-    substituteInPlace $libexec/usb-R200-in \
-      --replace-fail 'lockdir="/dswork.lock"' 'lockdir="/run/lock/dswork.lock"'
-
-    wrapProgram $libexec/rs-enum.sh \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          gawk
-          gnugrep
-          v4l-utils
-        ]
-      }
-
-    wrapProgram $libexec/rs_ipu6_d457_bind.sh \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          gnugrep
-          v4l-utils
-        ]
-      }
-
-    # Replace plugdev group with uaccess tag for modern systemd behavior
-    substituteInPlace $out/lib/udev/rules.d/99-realsense-libusb.rules \
-      --replace-fail "/bin/sh" "${runtimeShell}" \
-      --replace-fail "chmod" "${coreutils}/bin/chmod" \
-      --replace-fail "uname" "${coreutils}/bin/uname" \
-      --replace-fail "sleep" "${coreutils}/bin/sleep" \
-      --replace-fail "cut" "${coreutils}/bin/cut" \
-      --replace-fail 'GROUP:="plugdev"' 'TAG+="uaccess"' \
-      --replace-fail '/usr/local/bin/usb-R200-in_udev' $libexec/usb-R200-in_udev
-
-    substituteInPlace $out/lib/udev/rules.d/99-realsense-d4xx-mipi-dfu.rules \
-      --replace-fail '/bin/bash' '${runtimeShell}' \
-      --replace-fail 'rs_ipu6_d457_bind.sh' $libexec/rs_ipu6_d457_bind.sh \
-      --replace-fail 'rs-enum.sh' $libexec/rs-enum.sh
-
-    substituteInPlace $out/lib/cmake/realsense2/realsense2Targets.cmake \
-      --replace-fail "\''${_IMPORT_PREFIX}/include" "$dev/include"
-  ''
-  + lib.optionalString enablePython ''
-    cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
-  '';
-
-  meta = {
-    description = "Cross-platform library for Intel® RealSense™ depth cameras (D400 series and the SR300)";
-    homepage = "https://github.com/IntelRealSense/librealsense";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      brian-dawn
-      pbsds
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = if enableGUI then "realsense-viewer" else "rs-enumerate-devices";
-  };
-}
diff --git a/pkgs/development/libraries/librealsense/install-presets.patch b/pkgs/development/libraries/librealsense/install-presets.patch
deleted file mode 100644
index 347aa4345323..000000000000
--- a/pkgs/development/libraries/librealsense/install-presets.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/tools/realsense-viewer/CMakeLists.txt b/tools/realsense-viewer/CMakeLists.txt
-index 44be6278f..1a4531dff 100644
---- a/tools/realsense-viewer/CMakeLists.txt
-+++ b/tools/realsense-viewer/CMakeLists.txt
-@@ -253,7 +253,7 @@ install(
- )
- #https://cmake.org/cmake/help/latest/command/install.html
- install(DIRECTORY presets/
--    DESTINATION $ENV{HOME}/Documents/librealsense2/presets
-+    DESTINATION $ENV{out}/share/librealsense2/presets
-     FILES_MATCHING PATTERN "*.preset"
- )
- endif()
diff --git a/pkgs/development/libraries/librealsense/py_pybind11_no_external_download.patch b/pkgs/development/libraries/librealsense/py_pybind11_no_external_download.patch
deleted file mode 100644
index c91945fa1523..000000000000
--- a/pkgs/development/libraries/librealsense/py_pybind11_no_external_download.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/CMake/global_config.cmake b/CMake/global_config.cmake
-index 350f7a268..2cf125c67 100644
---- a/CMake/global_config.cmake
-+++ b/CMake/global_config.cmake
-@@ -69,7 +69,8 @@ macro(global_set_flags)
- 
-     if(BUILD_PYTHON_BINDINGS)
-         include(libusb_config)
--        include(CMake/external_pybind11.cmake)
-+        find_package(pybind11 REQUIRED)
-+        set(PYTHON_INSTALL_DIR "${XXNIX_PYTHON_SITEPACKAGES}/pyrealsense2" CACHE PATH "Installation directory for Python bindings")
-     endif()
- 
-     if(CHECK_FOR_UPDATES)
-
diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
deleted file mode 100644
index f7d808b2cd30..000000000000
--- a/pkgs/development/libraries/quarto/default.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  stdenv,
-  lib,
-  pandoc,
-  typst,
-  esbuild,
-  deno,
-  fetchurl,
-  dart-sass,
-  rWrapper,
-  rPackages,
-  extraRPackages ? [ ],
-  makeWrapper,
-  runCommand,
-  python3,
-  quarto,
-  extraPythonPackages ? ps: [ ],
-  sysctl,
-  which,
-}:
-
-let
-  rWithPackages = rWrapper.override {
-    packages = [
-      rPackages.rmarkdown
-    ]
-    ++ extraRPackages;
-  };
-
-  pythonWithPackages = python3.withPackages (
-    ps:
-    with ps;
-    [
-      jupyter
-      ipython
-    ]
-    ++ (extraPythonPackages ps)
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "quarto";
-  version = "1.9.37";
-
-  src = fetchurl {
-    url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";
-    hash = "sha256-ePzZDpg+Pn2+Pw0ZIcwQJTweynuSwg3UvCo8G8oKmvU=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    which
-  ];
-
-  dontStrip = true;
-
-  preFixup = ''
-    wrapProgram $out/bin/quarto \
-      --set-default QUARTO_DENO ${lib.getExe deno} \
-      --set-default QUARTO_PANDOC ${lib.getExe pandoc} \
-      --set-default QUARTO_ESBUILD ${lib.getExe esbuild} \
-      --set-default QUARTO_DART_SASS ${lib.getExe dart-sass} \
-      --set-default QUARTO_TYPST ${lib.getExe typst} \
-      ${lib.optionalString (rWrapper != null) "--set-default QUARTO_R ${rWithPackages}/bin/R"} \
-      ${
-        lib.optionalString (python3 != null) "--set-default QUARTO_PYTHON ${pythonWithPackages}/bin/python3"
-      } \
-      ${lib.optionalString (
-        rWrapper != null
-      ) "--set-default RETICULATE_PYTHON ${pythonWithPackages.interpreter}"}
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share
-
-    rm -r bin/tools
-
-    mv bin/* $out/bin
-    mv share/* $out/share
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    quarto-check =
-      runCommand "quarto-check"
-        {
-          nativeBuildInputs = [ which ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ sysctl ];
-        }
-        ''
-          export HOME="$(mktemp -d)"
-          ${quarto}/bin/quarto check
-          touch $out
-        '';
-  };
-
-  meta = {
-    description = "Open-source scientific and technical publishing system built on Pandoc";
-    mainProgram = "quarto";
-    longDescription = ''
-      Quarto is an open-source scientific and technical publishing system built on Pandoc.
-      Quarto documents are authored using markdown, an easy to write plain text format.
-    '';
-    homepage = "https://quarto.org/";
-    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      minijackson
-      mrtarantoga
-    ];
-    platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [
-      binaryNativeCode
-      binaryBytecode
-    ];
-  };
-})
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
deleted file mode 100644
index 838488ee21c7..000000000000
--- a/pkgs/development/tools/nwjs/default.nix
+++ /dev/null
@@ -1,179 +0,0 @@
-{
-  alsa-lib,
-  at-spi2-core,
-  atk,
-  autoPatchelfHook,
-  buildEnv,
-  buildPackages,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  fetchurl,
-  ffmpeg,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  lib,
-  libcap,
-  libdrm,
-  libGL,
-  libnotify,
-  libuuid,
-  libxcb,
-  libxkbcommon,
-  makeWrapper,
-  libgbm,
-  nspr,
-  nss,
-  pango,
-  sdk ? false,
-  sqlite,
-  stdenv,
-  systemd,
-  udev,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
-  libx11,
-  libxshmfence,
-}:
-
-let
-  bits = if stdenv.hostPlatform.is64bit then "x64" else "ia32";
-
-  nwEnv = buildEnv {
-    name = "nwjs-env";
-    paths = [
-      alsa-lib
-      at-spi2-core
-      atk
-      cairo
-      cups
-      dbus
-      expat
-      fontconfig
-      freetype
-      gdk-pixbuf
-      glib
-      gtk3
-      libcap
-      libdrm
-      libGL
-      libnotify
-      libxkbcommon
-      libgbm
-      nspr
-      nss
-      pango
-      libx11
-      libxscrnsaver
-      libxcomposite
-      libxcursor
-      libxdamage
-      libxext
-      libxfixes
-      libxi
-      libxrandr
-      libxrender
-      libxtst
-      libxshmfence
-      # libnw-specific (not chromium dependencies)
-      ffmpeg
-      libxcb
-      # chromium runtime deps (dlopen’d)
-      libuuid
-      sqlite
-      udev
-    ];
-
-    extraOutputsToInstall = [
-      "lib"
-      "out"
-    ];
-  };
-
-  version = "0.102.1";
-in
-stdenv.mkDerivation {
-  pname = "nwjs";
-  inherit version;
-
-  src =
-    let
-      flavor = if sdk then "sdk-" else "";
-    in
-    fetchurl {
-      url = "https://dl.nwjs.io/v${version}/nwjs-${flavor}v${version}-linux-${bits}.tar.gz";
-      # TODO: Write an update script to update all 4 hashes.
-      # nixpkgs-update: no auto update
-      hash =
-        {
-          "sdk-ia32" = "sha256-uzDbEq2vNC+fm95Co3lnQX7mrUXsIDWFoa0osWCn3EM=";
-          "sdk-x64" = "sha256-jWw5kXYGxu7oen8fK2Q58QPhiBRC6H2ibGXkeUFW2pI=";
-          "ia32" = "sha256-oODdSKNlOPSLD9vAqRwYcAgH6mumyOB5Fp6G9ifSgok=";
-          "x64" = "sha256-WhHV+xj2ngEz+i1ipBhwZD9b0EF/hdi8gMBZw5qYRGA=";
-        }
-        ."${flavor + bits}";
-    };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
-    # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
-    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
-  ];
-
-  buildInputs = [ nwEnv ];
-  appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [
-    nwEnv
-    stdenv.cc.libc
-    stdenv.cc.cc
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-    )
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/nwjs
-    cp -R * $out/share/nwjs
-    find $out/share/nwjs
-
-    ln -s ${lib.getLib systemd}/lib/libudev.so $out/share/nwjs/libudev.so.0
-
-    mkdir -p $out/bin
-    ln -s $out/share/nwjs/nw $out/bin
-
-    mkdir $out/lib
-    ln -s $out/share/nwjs/lib/libnw.so $out/lib/libnw.so
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "App runtime based on Chromium and node.js";
-    homepage = "https://nwjs.io/";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = [ lib.maintainers.mikaelfangel ];
-    mainProgram = "nw";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
deleted file mode 100644
index 1172173dd326..000000000000
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  autoreconfHook,
-  pkg-config,
-  buildPackages,
-  cairo,
-  expat,
-  flex,
-  fontconfig,
-  gd,
-  gts,
-  libjpeg,
-  libpng,
-  libtool,
-  makeWrapper,
-  pango,
-  runCommand,
-  bash,
-  bison,
-  libxrender,
-  python3,
-  withXorg ? true,
-
-  # for passthru.tests
-  exiv2,
-  fltk,
-  graphicsmagick,
-}:
-
-let
-  inherit (lib)
-    optional
-    optionals
-    optionalString
-    optionalAttrs
-    ;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "graphviz";
-  version = "12.2.1";
-
-  src = fetchFromGitLab {
-    owner = "graphviz";
-    repo = "graphviz";
-    rev = finalAttrs.version;
-    hash = "sha256-Uxqg/7+LpSGX4lGH12uRBxukVw0IswFPfpb2EkLsaiI=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    makeWrapper
-    pkg-config
-    python3
-    bison
-    flex
-  ];
-
-  buildInputs = [
-    libpng
-    libjpeg
-    expat
-    fontconfig
-    gd
-    gts
-    pango
-    bash
-  ]
-  ++ optionals withXorg [ libxrender ];
-
-  hardeningDisable = [ "fortify" ];
-
-  configureFlags = [
-    "--with-ltdl-lib=${libtool.lib}/lib"
-    "--with-ltdl-include=${libtool}/include"
-    (lib.withFeature withXorg "x")
-  ];
-
-  enableParallelBuilding = true;
-  strictDeps = true;
-
-  env = optionalAttrs (withXorg && stdenv.hostPlatform.isDarwin) {
-    CPPFLAGS = "-I${cairo.dev}/include/cairo";
-  };
-
-  doCheck = false; # fails with "Graphviz test suite requires ksh93" which is not in nixpkgs
-
-  preAutoreconf = ''
-    ./autogen.sh
-  '';
-
-  # Invoke `dot -c` even while cross compiling else lib/graphviz/config6 will not load at runtime.
-  postPatch = ''
-    substituteInPlace cmd/dot/Makefile.am --replace-fail \
-      'if test "x$(DESTDIR)" = "x" -a "x$(build)" = "x$(host)"; then if test -x $(bindir)/dot$(EXEEXT); then if test -x /sbin/ldconfig; then /sbin/ldconfig 2>/dev/null; fi; cd $(bindir); ./dot$(EXEEXT) -c; else cd $(bindir); ./dot_static$(EXEEXT) -c; fi; fi' \
-      '${lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
-        if test -x $(bindir)/dot$(EXEEXT); then \
-          cd $(bindir); ${stdenv.hostPlatform.emulator buildPackages} ./dot$(EXEEXT) -c; \
-        else \
-          cd $(bindir); ${stdenv.hostPlatform.emulator buildPackages} ./dot_static$(EXEEXT) -c; \
-        fi
-      ''}'
-  '';
-
-  postFixup = optionalString withXorg ''
-    substituteInPlace $out/bin/vimdot \
-      --replace-warn '"/usr/bin/vi"' '"$(command -v vi)"' \
-      --replace-warn '"/usr/bin/vim"' '"$(command -v vim)"' \
-      --replace-warn /usr/bin/vimdot $out/bin/vimdot
-
-    wrapProgram $out/bin/vimdot --prefix PATH : "$out/bin"
-  '';
-
-  passthru.tests = {
-    inherit (python3.pkgs)
-      graphviz
-      pydot
-      pygraphviz
-      xdot
-      ;
-    inherit
-      exiv2
-      fltk
-      graphicsmagick
-      ;
-    dot-can-load-plugins =
-      runCommand "dot-can-load-plugins"
-        {
-          nativeBuildInputs = [ finalAttrs.finalPackage ];
-        }
-        ''
-          dot -P -o $out
-        '';
-  };
-
-  meta = {
-    homepage = "https://graphviz.org";
-    description = "Graph visualization tools";
-    license = lib.licenses.epl10;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      bjornfor
-      raskin
-    ];
-  };
-})
diff --git a/pkgs/tools/networking/miniupnpd/default.nix b/pkgs/tools/networking/miniupnpd/default.nix
deleted file mode 100644
index 6f9b25a62681..000000000000
--- a/pkgs/tools/networking/miniupnpd/default.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  iptables-legacy,
-  libuuid,
-  linuxHeaders,
-  openssl,
-  pkg-config,
-  which,
-  iproute2,
-  gnused,
-  coreutils,
-  gnugrep,
-  gawk,
-  makeWrapper,
-  nixosTests,
-  firewall ? "iptables",
-  nftables,
-  libmnl,
-  libnftnl,
-}:
-
-let
-  scriptBinEnv =
-    lib.makeBinPath
-      {
-        iptables = [
-          # needed for dirname in ip{,6}tables_*.sh
-          coreutils
-          # used in miniupnpd_functions.sh:
-          which
-          iproute2
-          iptables-legacy
-          gnused
-          gnugrep
-          gawk
-        ];
-        nftables = [
-          # needed for dirname in nft_*.sh & cat in nft_init.sh
-          coreutils
-          # used in miniupnpd_functions.sh:
-          which
-          nftables
-        ];
-      }
-      .${firewall};
-in
-stdenv.mkDerivation rec {
-  pname = "miniupnpd";
-  version = "2.3.9";
-
-  src = fetchurl {
-    url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${version}.tar.gz";
-    sha256 = "sha256-Zss8PWl6srs6YdPEhigWbWujKNfC2+uViY/fKjICr3s=";
-  };
-
-  buildInputs = [
-    iptables-legacy
-    libuuid
-    openssl
-  ]
-  ++ lib.optionals (firewall == "nftables") [
-    libmnl
-    libnftnl
-  ];
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-
-  # ./configure is not a standard configure file, errors with:
-  # Option not recognized : --prefix=
-  dontAddPrefix = true;
-  # Similar for cross flags --host/--build
-  configurePlatforms = [ ];
-  configureFlags = [
-    "--host-os=${stdenv.hostPlatform.uname.system}"
-    "--host-os-version=${linuxHeaders.version}"
-    "--host-machine=${stdenv.hostPlatform.uname.processor}"
-    "--firewall=${firewall}"
-    # allow using various config options
-    "--ipv6"
-    "--igd2"
-    "--leasefile"
-    "--regex"
-    "--vendorcfg"
-    # hardening
-    "--portinuse"
-  ];
-
-  installFlags = [
-    "PREFIX=$(out)"
-    "INSTALLPREFIX=$(out)"
-  ];
-
-  postFixup =
-    {
-      # Ideally we'd prefer using system's config.firewall.package here for iptables,
-      # however for some reason switching --prefix to --suffix breaks the script
-      iptables = ''
-        for script in $out/etc/miniupnpd/ip{,6}tables_{init,removeall}.sh
-        do
-          wrapProgram $script --prefix PATH : '${scriptBinEnv}:$PATH'
-        done
-      '';
-      nftables = ''
-        for script in $out/etc/miniupnpd/nft_{delete_chain,flush,init,removeall}.sh
-        do
-          wrapProgram $script --suffix PATH : '${scriptBinEnv}:$PATH'
-        done
-      '';
-    }
-    .${firewall};
-
-  passthru.tests = {
-    bittorrent-integration = nixosTests.bittorrent;
-    inherit (nixosTests) upnp;
-  };
-
-  meta = {
-    homepage = "https://miniupnp.tuxfamily.org/";
-    description = "Daemon that implements the UPnP Internet Gateway Device (IGD) specification";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.bsd3;
-    mainProgram = "miniupnpd";
-  };
-}
diff --git a/pkgs/tools/networking/mtr/default.nix b/pkgs/tools/networking/mtr/default.nix
deleted file mode 100644
index da646238a720..000000000000
--- a/pkgs/tools/networking/mtr/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  libcap,
-  ncurses,
-  jansson,
-  withGtk ? false,
-  gtk3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mtr${lib.optionalString withGtk "-gui"}";
-  version = "0.96";
-
-  src = fetchFromGitHub {
-    owner = "traviscross";
-    repo = "mtr";
-    rev = "v${version}";
-    sha256 = "sha256-Oit0jEm1g+jYCIoTak/mcdlF14GDkDOAWKmX2mYw30M=";
-  };
-
-  # we need this before autoreconfHook does its thing
-  postPatch = ''
-    echo ${version} > .tarball-version
-  '';
-
-  # and this after autoreconfHook has generated Makefile.in
-  preConfigure = ''
-    substituteInPlace Makefile.in \
-      --replace ' install-exec-hook' ""
-  '';
-
-  configureFlags = lib.optional (!withGtk) "--without-gtk";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    ncurses
-    jansson
-  ]
-  ++ lib.optional withGtk gtk3
-  ++ lib.optional stdenv.hostPlatform.isLinux libcap;
-
-  enableParallelBuilding = true;
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  meta = {
-    description = "Network diagnostics tool";
-    homepage = "https://www.bitwizard.nl/mtr/";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      koral
-      raskin
-      globin
-      ryan4yin
-    ];
-    mainProgram = "mtr";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8951a440a691..151683a8a620 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1426,8 +1426,6 @@ with pkgs;
     else
       throw "freshBootstrapTools: unknown hostPlatform ${stdenv.hostPlatform.config}";
 
-  crystfel = callPackage ../applications/science/physics/crystfel { };
-
   crystfel-headless = crystfel.override { withGui = false; };
 
   amule-daemon = amule.override {
@@ -2438,8 +2436,6 @@ with pkgs;
     callPackage ../tools/misc/graylog/plugins.nix { graylogPackage = graylog-6_0; }
   );
 
-  graphviz = callPackage ../tools/graphics/graphviz { };
-
   graphviz-nox = graphviz.override {
     withXorg = false;
   };
@@ -2744,7 +2740,6 @@ with pkgs;
     ;
   lerna = lerna_8;
 
-  libint = callPackage ../development/libraries/libint { };
   libintPsi4 = libint.override {
     enableFortran = false;
     enableSSE = false;
@@ -2817,8 +2812,6 @@ with pkgs;
 
   mcstatus = with python3Packages; toPythonApplication mcstatus;
 
-  miniupnpd = callPackage ../tools/networking/miniupnpd { };
-
   miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
 
   mir-qualia = callPackage ../tools/text/mir-qualia {
@@ -2841,8 +2834,6 @@ with pkgs;
 
   metasploit = callPackage ../tools/security/metasploit { };
 
-  mtr = callPackage ../tools/networking/mtr { };
-
   mtr-gui = mtr.override { withGtk = true; };
 
   multitran = recurseIntoAttrs (
@@ -3330,8 +3321,6 @@ with pkgs;
     w3m = w3m-batch;
   };
 
-  tartube = callPackage ../applications/video/tartube { };
-
   tartube-yt-dlp = tartube.override {
     youtube-dl = yt-dlp;
   };
@@ -4702,7 +4691,6 @@ with pkgs;
 
   ### DEVELOPMENT / INTERPRETERS
 
-  acl2 = callPackage ../development/interpreters/acl2 { };
   acl2-minimal = acl2.override { certifyBooks = false; };
 
   uiua-unstable = callPackage ../by-name/ui/uiua/package.nix { uiua_versionType = "unstable"; };
@@ -5715,8 +5703,6 @@ with pkgs;
     _7zz = _7zz-rar;
   };
 
-  nwjs = callPackage ../development/tools/nwjs { };
-
   nwjs-sdk = nwjs.override {
     sdk = true;
   };
@@ -7087,8 +7073,6 @@ with pkgs;
 
   qdjango = libsForQt5.callPackage ../development/libraries/qdjango { };
 
-  quarto = callPackage ../development/libraries/quarto { };
-
   quartoMinimal = quarto.override {
     rWrapper = null;
     python3 = null;
@@ -8356,8 +8340,6 @@ with pkgs;
 
   i7z = qt5.callPackage ../os-specific/linux/i7z { };
 
-  ipu6-camera-hal = callPackage ../development/libraries/ipu6-camera-hal { };
-
   ipu6ep-camera-hal = ipu6-camera-hal.override {
     ipuVersion = "ipu6ep";
   };
@@ -8443,8 +8425,6 @@ with pkgs;
 
   cryptodev = linuxPackages.cryptodev;
 
-  librealsense = callPackage ../development/libraries/librealsense { };
-
   librealsenseWithCuda = librealsense.override {
     cudaSupport = true;
   };
@@ -9550,8 +9530,6 @@ with pkgs;
     callPackages ../applications/graphics/inkscape/extensions.nix { }
   );
 
-  jabcode = callPackage ../development/libraries/jabcode { };
-
   jabcode-writer = jabcode.override {
     subproject = "writer";
   };
@@ -9819,8 +9797,6 @@ with pkgs;
 
   pinegrow6 = pinegrow.override { pinegrowVersion = "6"; };
 
-  pinegrow = callPackage ../applications/editors/pinegrow { };
-
   pipe-viewer = perlPackages.callPackage ../applications/video/pipe-viewer { };
 
   pleroma-bot = python3Packages.callPackage ../development/python-modules/pleroma-bot { };
@@ -9877,8 +9853,6 @@ with pkgs;
 
   muchsync = callPackage ../applications/networking/mailreaders/notmuch/muchsync.nix { };
 
-  nufraw = callPackage ../applications/graphics/nufraw { };
-
   nufraw-thumbnailer = nufraw.override {
     addThumbnailer = true;
   };
@@ -9925,8 +9899,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  pantalaimon = callPackage ../applications/networking/instant-messengers/pantalaimon { };
-
   pantalaimon-headless = pantalaimon.override {
     enableDbusUi = false;
   };
