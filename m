From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: move to by-name part 5
Date: Sun, 31 May 2026 05:01:36 +0000
Message-ID: <526217.patch.bcb6a9d3320a@nixpkgs.nixlore.dev>
In-Reply-To: <526217@nixpkgs.nixlore.dev>
References: <526217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526217/commits/bcb6a9d3320a67b75a68fa4c468016b85f5c6c32
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b25ea88e6ae1cfdf3c322672f1d8a9901d66faee)
---
 .../editors/manuskript/default.nix            |  69 -------
 .../editors/molsketch/default.nix             |  65 ------
 .../editors/molsketch/openbabel.patch         |  12 --
 pkgs/applications/editors/tiled/default.nix   |  98 ---------
 .../misc/masterpdfeditor4/default.nix         |  61 ------
 pkgs/applications/misc/moolticute/default.nix |  67 ------
 .../misc/qelectrotech/default.nix             |  94 ---------
 .../misc/qelectrotech/system-pugixml.patch    |  57 -----
 pkgs/applications/misc/qlcplus/default.nix    |  82 --------
 pkgs/applications/misc/subsurface/default.nix | 194 ------------------
 .../networking/mkchromecast/default.nix       |  99 ---------
 pkgs/applications/office/mytetra/default.nix  |  62 ------
 .../electronics/openhantek6022/default.nix    |  56 -----
 .../science/math/wolfram-engine/default.nix   | 168 ---------------
 .../science/math/wolfram-engine/l10ns.nix     |  88 --------
 .../science/misc/vite/default.nix             |  66 ------
 .../video/qmediathekview/default.nix          |  52 -----
 pkgs/by-name/li/libosmscout/package.nix       |  53 +++++
 pkgs/by-name/ma/manuskript/package.nix        |  69 +++++++
 pkgs/by-name/ma/masterpdfeditor4/package.nix  |  59 ++++++
 pkgs/by-name/mk/mkchromecast/package.nix      |  98 +++++++++
 pkgs/by-name/mo/molsketch/openbabel.patch     |  12 ++
 pkgs/by-name/mo/molsketch/package.nix         |  64 ++++++
 pkgs/by-name/mo/moolticute/package.nix        |  63 ++++++
 pkgs/by-name/my/mytetra/package.nix           |  60 ++++++
 pkgs/by-name/of/ofono-phonesim/package.nix    |  42 ++++
 pkgs/by-name/op/openhantek6022/package.nix    |  54 +++++
 pkgs/by-name/pd/pdfhummus/package.nix         |  56 +++++
 pkgs/by-name/pr/proxmark3/package.nix         | 101 +++++++++
 pkgs/by-name/qd/qdjango/package.nix           |  82 ++++++++
 pkgs/by-name/qe/qelectrotech/package.nix      |  91 ++++++++
 .../qe/qelectrotech/system-pugixml.patch      |  57 +++++
 pkgs/by-name/ql/qlcplus/package.nix           |  77 +++++++
 pkgs/by-name/qm/qmarkdowntextedit/package.nix |  36 ++++
 pkgs/by-name/qm/qmediathekview/package.nix    |  50 +++++
 pkgs/by-name/ra/radeon-profile/package.nix    |  48 +++++
 pkgs/by-name/st/structuresynth/package.nix    |  60 ++++++
 pkgs/by-name/su/subsurface/package.nix        | 187 +++++++++++++++++
 pkgs/by-name/ti/tiled/package.nix             |  92 +++++++++
 pkgs/by-name/vi/vite/package.nix              |  63 ++++++
 pkgs/by-name/wo/wolfram-engine/l10ns.nix      |  88 ++++++++
 pkgs/by-name/wo/wolfram-engine/package.nix    | 168 +++++++++++++++
 .../libraries/libosmscout/default.nix         |  55 -----
 .../libraries/pdfhummus/default.nix           |  56 -----
 .../development/libraries/qdjango/default.nix |  83 --------
 .../libraries/qmarkdowntextedit/default.nix   |  36 ----
 .../libraries/structuresynth/default.nix      |  61 ------
 .../tools/ofono-phonesim/default.nix          |  43 ----
 pkgs/tools/misc/radeon-profile/default.nix    |  51 -----
 pkgs/tools/security/proxmark3/default.nix     | 102 ---------
 pkgs/top-level/all-packages.nix               |  44 ----
 51 files changed, 1830 insertions(+), 1921 deletions(-)
 delete mode 100644 pkgs/applications/editors/manuskript/default.nix
 delete mode 100644 pkgs/applications/editors/molsketch/default.nix
 delete mode 100644 pkgs/applications/editors/molsketch/openbabel.patch
 delete mode 100644 pkgs/applications/editors/tiled/default.nix
 delete mode 100644 pkgs/applications/misc/masterpdfeditor4/default.nix
 delete mode 100644 pkgs/applications/misc/moolticute/default.nix
 delete mode 100644 pkgs/applications/misc/qelectrotech/default.nix
 delete mode 100644 pkgs/applications/misc/qelectrotech/system-pugixml.patch
 delete mode 100644 pkgs/applications/misc/qlcplus/default.nix
 delete mode 100644 pkgs/applications/misc/subsurface/default.nix
 delete mode 100644 pkgs/applications/networking/mkchromecast/default.nix
 delete mode 100644 pkgs/applications/office/mytetra/default.nix
 delete mode 100644 pkgs/applications/science/electronics/openhantek6022/default.nix
 delete mode 100644 pkgs/applications/science/math/wolfram-engine/default.nix
 delete mode 100644 pkgs/applications/science/math/wolfram-engine/l10ns.nix
 delete mode 100644 pkgs/applications/science/misc/vite/default.nix
 delete mode 100644 pkgs/applications/video/qmediathekview/default.nix
 create mode 100644 pkgs/by-name/li/libosmscout/package.nix
 create mode 100644 pkgs/by-name/ma/manuskript/package.nix
 create mode 100644 pkgs/by-name/ma/masterpdfeditor4/package.nix
 create mode 100644 pkgs/by-name/mk/mkchromecast/package.nix
 create mode 100644 pkgs/by-name/mo/molsketch/openbabel.patch
 create mode 100644 pkgs/by-name/mo/molsketch/package.nix
 create mode 100644 pkgs/by-name/mo/moolticute/package.nix
 create mode 100644 pkgs/by-name/my/mytetra/package.nix
 create mode 100644 pkgs/by-name/of/ofono-phonesim/package.nix
 create mode 100644 pkgs/by-name/op/openhantek6022/package.nix
 create mode 100644 pkgs/by-name/pd/pdfhummus/package.nix
 create mode 100644 pkgs/by-name/pr/proxmark3/package.nix
 create mode 100644 pkgs/by-name/qd/qdjango/package.nix
 create mode 100644 pkgs/by-name/qe/qelectrotech/package.nix
 create mode 100644 pkgs/by-name/qe/qelectrotech/system-pugixml.patch
 create mode 100644 pkgs/by-name/ql/qlcplus/package.nix
 create mode 100644 pkgs/by-name/qm/qmarkdowntextedit/package.nix
 create mode 100644 pkgs/by-name/qm/qmediathekview/package.nix
 create mode 100644 pkgs/by-name/ra/radeon-profile/package.nix
 create mode 100644 pkgs/by-name/st/structuresynth/package.nix
 create mode 100644 pkgs/by-name/su/subsurface/package.nix
 create mode 100644 pkgs/by-name/ti/tiled/package.nix
 create mode 100644 pkgs/by-name/vi/vite/package.nix
 create mode 100644 pkgs/by-name/wo/wolfram-engine/l10ns.nix
 create mode 100644 pkgs/by-name/wo/wolfram-engine/package.nix
 delete mode 100644 pkgs/development/libraries/libosmscout/default.nix
 delete mode 100644 pkgs/development/libraries/pdfhummus/default.nix
 delete mode 100644 pkgs/development/libraries/qdjango/default.nix
 delete mode 100644 pkgs/development/libraries/qmarkdowntextedit/default.nix
 delete mode 100644 pkgs/development/libraries/structuresynth/default.nix
 delete mode 100644 pkgs/development/tools/ofono-phonesim/default.nix
 delete mode 100644 pkgs/tools/misc/radeon-profile/default.nix
 delete mode 100644 pkgs/tools/security/proxmark3/default.nix

diff --git a/pkgs/applications/editors/manuskript/default.nix b/pkgs/applications/editors/manuskript/default.nix
deleted file mode 100644
index 400b73ee5062..000000000000
--- a/pkgs/applications/editors/manuskript/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  zlib,
-  fetchFromGitHub,
-  python3Packages,
-  wrapQtAppsHook,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "manuskript";
-  version = "0.17.0";
-
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    repo = "manuskript";
-    owner = "olivierkes";
-    tag = finalAttrs.version;
-    hash = "sha256-jOhbN6lMx04q60S0VOABmSNE/x9Er9exFYvWJe2INlE=";
-  };
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  propagatedBuildInputs = [
-    python3Packages.pyqt5
-    python3Packages.lxml
-    zlib
-  ];
-
-  patchPhase = ''
-    substituteInPlace manuskript/ui/welcome.py \
-      --replace sample-projects $out/share/manuskript/sample-projects
-  '';
-
-  buildPhase = "";
-
-  installPhase = ''
-    mkdir -p $out/share/manuskript
-    cp -av  bin/ i18n/ libs/ manuskript/ resources/ icons/ $out
-    cp -r sample-projects/ $out/share/manuskript
-  '';
-
-  postFixup = ''
-    wrapQtApp $out/bin/manuskript
-  '';
-
-  doCheck = false;
-
-  meta = {
-    description = "Open-source tool for writers";
-    homepage = "https://www.theologeek.ch/manuskript";
-    longDescription = ''
-      Manuskript is a tool for those writer who like to organize and
-      plan everything before writing.  The snowflake method can help you
-      grow your idea into a book, by leading you step by step and asking
-      you questions to go deeper. While writing, keep track of notes
-      about every characters, plot, event, place in your story.
-
-      Develop complex characters and keep track of all useful infos.
-      Create intricate plots, linked to your characters, and use them to
-      outline your story. Organize your ideas about the world your
-      characters live in.
-    '';
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ strawbee ];
-    platforms = lib.platforms.unix;
-    mainProgram = "manuskript";
-  };
-})
diff --git a/pkgs/applications/editors/molsketch/default.nix b/pkgs/applications/editors/molsketch/default.nix
deleted file mode 100644
index f042627055e7..000000000000
--- a/pkgs/applications/editors/molsketch/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  pkg-config,
-  qttools,
-  wrapQtAppsHook,
-  hicolor-icon-theme,
-  openbabel,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "molsketch";
-  version = "0.8.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/molsketch/Molsketch-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-6wFvl3Aktv8RgEdI2ENsKallKlYy/f8Tsm5C0FB/igI=";
-  };
-
-  patches = [
-    ./openbabel.patch
-  ];
-
-  # uses C++17 APIs like std::transform_reduce
-  postPatch = ''
-    substituteInPlace molsketch/CMakeLists.txt \
-      --replace "CXX_STANDARD 14" "CXX_STANDARD 17"
-    substituteInPlace libmolsketch/CMakeLists.txt \
-      --replace "CXX_STANDARD 14" "CXX_STANDARD 17"
-    substituteInPlace obabeliface/CMakeLists.txt \
-      --replace "CXX_STANDARD 14" "CXX_STANDARD 17"
-  '';
-
-  cmakeFlags = [
-    "-DMSK_PREFIX=${placeholder "out"}"
-  ];
-
-  postFixup = ''
-    ln -s $out/lib/molsketch/* $out/lib/.
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    hicolor-icon-theme
-    openbabel
-    desktop-file-utils
-  ];
-
-  meta = {
-    description = "2D molecule editor";
-    homepage = "https://sourceforge.net/projects/molsketch/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.moni ];
-    mainProgram = "molsketch";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/applications/editors/molsketch/openbabel.patch b/pkgs/applications/editors/molsketch/openbabel.patch
deleted file mode 100644
index 80786bbab4dd..000000000000
--- a/pkgs/applications/editors/molsketch/openbabel.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/obabeliface/obabeliface.cpp b/obabeliface/obabeliface.cpp
-index 98a9020..a168803 100644
---- a/obabeliface/obabeliface.cpp
-+++ b/obabeliface/obabeliface.cpp
-@@ -196,6 +196,7 @@ namespace Molsketch
- 
-   // TODO should be const, but OpenBabel iterator methods do not support const
-   bool hasCoordinates(OpenBabel::OBMol &molecule) {
-+    using namespace OpenBabel;
-     FOR_ATOMS_OF_MOL(obatom, molecule) {
-       if (obatom->GetVector() != OpenBabel::VZero)
-         return true;
diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
deleted file mode 100644
index 2e87b827843d..000000000000
--- a/pkgs/applications/editors/tiled/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  env,
-  fetchFromGitHub,
-  pkg-config,
-  qbs,
-  wrapQtAppsHook,
-  qtbase,
-  qtdeclarative,
-  qttools,
-  qtwayland,
-  qtsvg,
-  zlib,
-  zstd,
-  libGL,
-}:
-
-let
-  qtEnv = env "tiled-qt-env" [
-    qtbase
-    qtdeclarative
-    qtsvg
-    qttools
-    qtwayland
-  ];
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tiled";
-  version = "1.12.1";
-
-  src = fetchFromGitHub {
-    owner = "mapeditor";
-    repo = "tiled";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-7Z6ibZyfFWdsxvz6rlGOqB9toULr4h2qa2uX9QXh1uU=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qbs
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtEnv
-    zlib
-    zstd
-    libGL
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  strictDeps = true;
-
-  configurePhase = ''
-    runHook preConfigure
-
-    qbs setup-qt --settings-dir . ${qtEnv}/bin/qmake qtenv
-    qbs config --settings-dir . defaultProfile qtenv
-    qbs resolve --settings-dir . config:release qbs.installPrefix:/ projects.Tiled.installHeaders:true
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    qbs build --settings-dir . config:release
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    qbs install --settings-dir . --install-root $out config:release
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Free, easy to use and flexible tile map editor";
-    homepage = "https://www.mapeditor.org/";
-    license = with lib.licenses; [
-      bsd2 # libtiled and tmxviewer
-      gpl2Plus # all the rest
-    ];
-    maintainers = with lib.maintainers; [
-      dywedir
-      ryan4yin
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/misc/masterpdfeditor4/default.nix b/pkgs/applications/misc/masterpdfeditor4/default.nix
deleted file mode 100644
index ea54e30ebecd..000000000000
--- a/pkgs/applications/misc/masterpdfeditor4/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  sane-backends,
-  qtbase,
-  qtsvg,
-  autoPatchelfHook,
-  lib,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "masterpdfeditor4";
-  version = "4.3.89";
-
-  src = fetchurl {
-    url = "https://code-industry.net/public/master-pdf-editor-${version}_qt5.amd64.tar.gz";
-    sha256 = "0k5bzlhqglskiiq86nmy18mnh5bf2w3mr9cq3pibrwn5pisxnxxc";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    sane-backends
-    stdenv.cc.cc
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    app_dir=$out/opt/masterpdfeditor4
-    mkdir -p $out/bin
-
-    substituteInPlace masterpdfeditor4.desktop \
-      --replace 'Exec=/opt/master-pdf-editor-4' "Exec=$out/bin" \
-      --replace 'Path=/opt/master-pdf-editor-4' "Path=$out/bin" \
-      --replace 'Icon=/opt/master-pdf-editor-4' "Icon=masterpdfeditor4"
-
-    install -Dm644 -t $out/share/icons/hicolor/128x128/apps masterpdfeditor4.png
-    install -Dm644 -t $out/share/applications masterpdfeditor4.desktop
-    install -Dm755 -t $app_dir                masterpdfeditor4
-    install -Dm644 license.txt $out/share/$name/LICENSE
-    ln -s $app_dir/masterpdfeditor4 $out/bin/masterpdfeditor4
-    cp -v -r stamps templates lang fonts $app_dir
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Master PDF Editor - version 4, without watermark";
-    homepage = "https://code-industry.net/free-pdf-editor/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfreeRedistributable;
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/misc/moolticute/default.nix b/pkgs/applications/misc/moolticute/default.nix
deleted file mode 100644
index fe87ff3a1429..000000000000
--- a/pkgs/applications/misc/moolticute/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libusb1,
-  pkg-config,
-  qmake,
-  qttools,
-  wrapQtAppsHook,
-  qtbase,
-  qtwebsockets,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "moolticute";
-  version = "1.03.0";
-
-  src = fetchFromGitHub {
-    owner = "mooltipass";
-    repo = "moolticute";
-    rev = "v${version}";
-    sha256 = "sha256-S2Pnueo3opP1k6XBBHGAyRJpkNuI1Hotz7ypXa/96eQ=";
-  };
-
-  outputs = [
-    "out"
-    "udev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    libusb1
-    qtbase
-    qtwebsockets
-  ];
-
-  doInstallCheck = true;
-
-  preConfigure = "mkdir -p build && cd build";
-  qmakeFlags = [ "../Moolticute.pro" ];
-
-  preInstall = ''
-    mkdir -p $udev/lib/udev/rules.d
-    sed -n '/^UDEV_RULE=="\$(cat <<-EOF$/,/^EOF$/p' ../data/moolticute.sh |
-        sed '1d;$d' > $udev/lib/udev/rules.d/50-mooltipass.rules
-  '';
-
-  meta = {
-    description = "GUI app and daemon to work with Mooltipass device via USB";
-    longDescription = ''
-      To install udev rules, add `services.udev.packages = [ pkgs.moolticute.udev ]`
-      into `nixos/configuration.nix`.
-    '';
-    homepage = "https://github.com/mooltipass/moolticute";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      kirikaza
-      hughobrien
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/qelectrotech/default.nix b/pkgs/applications/misc/qelectrotech/default.nix
deleted file mode 100644
index 7ce61dcf307f..000000000000
--- a/pkgs/applications/misc/qelectrotech/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  installShellFiles,
-  pkg-config,
-  cmake,
-  qtbase,
-  qtsvg,
-  wrapQtAppsHook,
-  qttools,
-  pugixml,
-}:
-let
-  singleApplication = fetchFromGitHub {
-    owner = "itay-grudev";
-    repo = "SingleApplication";
-    tag = "v3.2.0";
-    hash = "sha256-qjpPYPe1Oism6TetD/dMvTo1qyZKOsOPW+MzzNpJf3A=";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "qelectrotech";
-  version = "0.100";
-
-  src = fetchFromGitHub {
-    owner = "qelectrotech";
-    repo = "qelectrotech-source-mirror";
-    tag = version;
-    hash = "sha256-ElkqRiIHSXavXEw1ioFKL1cGnaBb2GXZuxgl98O4WuI=";
-  };
-
-  patches = [
-    # stripped down version of https://codeberg.org/gentoo/gentoo/src/branch/master/sci-electronics/qelectrotech/files/qelectrotech-0.90_pre20250820-cmake.patch
-    ./system-pugixml.patch
-  ];
-
-  # fix wrong cmake conditional
-  postPatch = ''
-    substituteInPlace cmake/fetch_kdeaddons.cmake \
-      --replace-fail "DEFINED BUILD_WITH_KF5" "BUILD_WITH_KF5"
-  '';
-
-  cmakeFlags = [
-    "-DBUILD_WITH_KF5=OFF"
-    # relies on vendored catch2
-    "-DPACKAGE_TESTS=OFF"
-    "-DFETCHCONTENT_SOURCE_DIR_SINGLEAPPLICATION=${singleApplication}"
-    "-DBUILD_PUGIXML=OFF"
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-    cmake
-    wrapQtAppsHook
-    qttools
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    pugixml
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 qelectrotech $out/bin/qelectrotech
-
-    install -Dm444 -t $out/share/applications misc/qelectrotech.desktop
-
-    mkdir -p $out/share/qelectrotech
-    cp -r elements $out/share/qelectrotech
-    cp -r titleblocks $out/share/qelectrotech
-    cp -r lang $out/share/qelectrotech
-    cp -r examples $out/share/qelectrotech
-
-    mkdir -p $out/share/icons/hicolor
-    cp -r ico $out/share/icons/hicolor
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Free software to create electric diagrams";
-    mainProgram = "qelectrotech";
-    homepage = "https://qelectrotech.org/";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ yvesf ];
-    platforms = qtbase.meta.platforms;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/applications/misc/qelectrotech/system-pugixml.patch b/pkgs/applications/misc/qelectrotech/system-pugixml.patch
deleted file mode 100644
index 4b3295abc448..000000000000
--- a/pkgs/applications/misc/qelectrotech/system-pugixml.patch
+++ /dev/null
@@ -1,57 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -121,7 +121,6 @@
-   ${QET_DIR}/sources/NameList
-   ${QET_DIR}/sources/NameList/ui
-   ${QET_DIR}/sources/utils
--  ${QET_DIR}/pugixml/src
-   ${QET_DIR}/sources/dataBase
-   ${QET_DIR}/sources/dataBase/ui
-   ${QET_DIR}/sources/factory/ui
---- a/cmake/qet_compilation_vars.cmake
-+++ b/cmake/qet_compilation_vars.cmake
-@@ -421,10 +421,6 @@
-   ${QET_DIR}/sources/PropertiesEditor/propertieseditorwidget.cpp
-   ${QET_DIR}/sources/PropertiesEditor/propertieseditorwidget.h
- 
--  ${QET_DIR}/pugixml/src/pugiconfig.hpp
--  ${QET_DIR}/pugixml/src/pugixml.cpp
--  ${QET_DIR}/pugixml/src/pugixml.hpp
--
-   ${QET_DIR}/sources/qetgraphicsitem/conductor.cpp
-   ${QET_DIR}/sources/qetgraphicsitem/conductor.h
-   ${QET_DIR}/sources/qetgraphicsitem/conductortextitem.cpp
---- a/sources/diagramcontext.h
-+++ b/sources/diagramcontext.h
-@@ -17,7 +17,7 @@
- */
- #ifndef DIAGRAM_CONTEXT_H
- #define DIAGRAM_CONTEXT_H
--#include "pugixml/src/pugixml.hpp"
-+#include <pugixml.hpp>
- 
- #include <QDomElement>
- #include <QHash>
---- a/sources/ElementsCollection/elementslocation.h
-+++ b/sources/ElementsCollection/elementslocation.h
-@@ -20,7 +20,7 @@
- 
- #include "../NameList/nameslist.h"
- #include "../diagramcontext.h"
--#include "pugixml/src/pugixml.hpp"
-+#include <pugixml.hpp>
- 
- #include <QIcon>
- #include <QString>
---- a/sources/NameList/nameslist.h
-+++ b/sources/NameList/nameslist.h
-@@ -17,7 +17,7 @@
- */
- #ifndef NAMES_LIST_H
- #define NAMES_LIST_H
--#include "pugixml/src/pugixml.hpp"
-+#include <pugixml.hpp>
- 
- #include <QtXml>
- /**
-
diff --git a/pkgs/applications/misc/qlcplus/default.nix b/pkgs/applications/misc/qlcplus/default.nix
deleted file mode 100644
index 6bb2506b6ea4..000000000000
--- a/pkgs/applications/misc/qlcplus/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  pkg-config,
-  udevCheckHook,
-  wrapQtAppsHook,
-  udev,
-  qtmultimedia,
-  qtscript,
-  qtserialport,
-  qtwebsockets,
-  alsa-lib,
-  ola,
-  libftdi1,
-  libusb-compat-0_1,
-  libsndfile,
-  libmad,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qlcplus";
-  version = "5.0.0";
-
-  src = fetchFromGitHub {
-    owner = "mcallegari";
-    repo = "qlcplus";
-    rev = "QLC+_${version}";
-    hash = "sha256-gEwcTIJhY78Ts0lUn4MVciV7sPIBkqlxPMa9I1nTHO0=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    udevCheckHook
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    udev
-    qtmultimedia
-    qtscript
-    qtserialport
-    qtwebsockets
-    alsa-lib
-    ola
-    libftdi1
-    libusb-compat-0_1
-    libsndfile
-    libmad
-  ];
-
-  qmakeFlags = [ "INSTALLROOT=$(out)" ];
-
-  postPatch = ''
-    patchShebangs .
-    sed -i -e '/unix:!macx:INSTALLROOT += \/usr/d' \
-            -e "s@\$\$LIBSDIR/qt4/plugins@''${qtPluginPrefix}@" \
-            -e "s@/etc/udev/rules.d@''${out}/lib/udev/rules.d@" \
-      variables.pri
-
-    # Fix gcc-13 build failure by removing blanket -Werror.
-    fgrep Werror variables.pri
-    substituteInPlace variables.pri --replace-fail "QMAKE_CXXFLAGS += -Werror" ""
-  '';
-
-  enableParallelBuilding = true;
-
-  doInstallCheck = true;
-
-  postInstall = ''
-    ln -sf $out/lib/*/libqlcplus* $out/lib
-  '';
-
-  meta = {
-    description = "Free and cross-platform software to control DMX or analog lighting systems like moving heads, dimmers, scanners etc";
-    maintainers = [ ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.all;
-    homepage = "https://www.qlcplus.org/";
-  };
-}
diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
deleted file mode 100644
index 7922e5fd0eb6..000000000000
--- a/pkgs/applications/misc/subsurface/default.nix
+++ /dev/null
@@ -1,194 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  writeShellScriptBin,
-  cmake,
-  wrapQtAppsHook,
-  pkg-config,
-  qmake,
-  curl,
-  grantlee,
-  hidapi,
-  libgit2,
-  libssh2,
-  libusb1,
-  libxml2,
-  libxslt,
-  libzip,
-  zlib,
-  qtbase,
-  qtconnectivity,
-  qtlocation,
-  qtsvg,
-  qttools,
-  qtpositioning,
-  libxcomposite,
-  bluez,
-  writeScript,
-}:
-
-let
-  version = "6.0.5504";
-
-  subsurfaceSrc = (
-    fetchFromGitHub {
-      owner = "Subsurface";
-      repo = "subsurface";
-      rev = "28ad7132d2283a3fc06872de6526bc19c077d203";
-      hash = "sha256-PQwBfm4oPGLU1HRFIcbgTYOYLeVhmEBgN5U8fnUMMlQ=";
-      fetchSubmodules = true;
-    }
-  );
-
-  libdc = stdenv.mkDerivation {
-    pname = "libdivecomputer-ssrf";
-    inherit version;
-
-    src = subsurfaceSrc;
-
-    sourceRoot = "${subsurfaceSrc.name}/libdivecomputer";
-
-    nativeBuildInputs = [
-      autoreconfHook
-      pkg-config
-    ];
-
-    buildInputs = [
-      zlib
-      libusb1
-      bluez
-      hidapi
-    ];
-
-    enableParallelBuilding = true;
-
-    meta = {
-      homepage = "https://www.libdivecomputer.org";
-      description = "Cross-platform and open source library for communication with dive computers from various manufacturers";
-      maintainers = with lib.maintainers; [ mguentner ];
-      license = lib.licenses.lgpl21;
-      platforms = lib.platforms.all;
-    };
-  };
-
-  googlemaps = stdenv.mkDerivation rec {
-    pname = "googlemaps";
-    version = "0.0.0.2";
-
-    src = fetchFromGitHub {
-      owner = "vladest";
-      repo = "googlemaps";
-      rev = "v.${version}";
-      hash = "sha256-PfSLFQeCeVNcCVDCZehxyNLQGT6gff5jNxMW8lAaP8c=";
-    };
-
-    nativeBuildInputs = [ qmake ];
-
-    buildInputs = [
-      qtbase
-      qtlocation
-      libxcomposite
-    ];
-
-    dontWrapQtApps = true;
-
-    pluginsSubdir = "lib/qt-${qtbase.qtCompatVersion}/plugins";
-
-    installPhase = ''
-      mkdir -p $out $(dirname ${pluginsSubdir}/geoservices)
-      mkdir -p ${pluginsSubdir}/geoservices
-      mv *.so ${pluginsSubdir}/geoservices
-      mv lib $out/
-    '';
-
-    meta = {
-      inherit (src.meta) homepage;
-      description = "QtLocation plugin for Google maps tile API";
-      maintainers = [ ];
-      license = lib.licenses.mit;
-      platforms = lib.platforms.all;
-    };
-  };
-
-  get-version = writeShellScriptBin "get-version" ''
-    echo -n ${version}
-  '';
-
-in
-stdenv.mkDerivation {
-  pname = "subsurface";
-  inherit version;
-
-  src = subsurfaceSrc;
-
-  postPatch = ''
-    install -m555 -t scripts ${lib.getExe get-version}
-  '';
-
-  buildInputs = [
-    bluez
-    curl
-    googlemaps
-    grantlee
-    libdc
-    libgit2
-    libssh2
-    libxml2
-    libxslt
-    libzip
-    qtbase
-    qtconnectivity
-    qtsvg
-    qttools
-    qtpositioning
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-    pkg-config
-  ];
-
-  cmakeFlags = [
-    "-DLIBDC_FROM_PKGCONFIG=ON"
-    "-DNO_PRINTING=OFF"
-  ];
-
-  passthru = {
-    inherit version libdc googlemaps;
-    updateScript = writeScript "update-subsurface" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p git common-updater-scripts
-
-      set -eu -o pipefail
-      tmpdir=$(mktemp -d)
-      pushd $tmpdir
-      git clone -b current https://github.com/subsurface/subsurface.git
-      cd subsurface
-      sed -i '1s/#!\/bin\/bash/#!\/usr\/bin\/env bash/' ./scripts/get-version.sh
-      # this returns 6.0.????-local
-      new_version=$(./scripts/get-version.sh | cut -d '-' -f 1)
-      new_rev=$(git rev-list -1 HEAD)
-      popd
-      update-source-version subsurface "$new_version" --rev="$new_rev"
-      rm -rf $tmpdir
-    '';
-  };
-
-  meta = {
-    description = "Divelog program";
-    mainProgram = "subsurface";
-    longDescription = ''
-      Subsurface can track single- and multi-tank dives using air, Nitrox or TriMix.
-      It allows tracking of dive locations including GPS coordinates (which can also
-      conveniently be entered using a map interface), logging of equipment used and
-      names of other divers, and lets users rate dives and provide additional notes.
-    '';
-    homepage = "https://subsurface-divelog.org";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ mguentner ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
deleted file mode 100644
index f0db4eec7065..000000000000
--- a/pkgs/applications/networking/mkchromecast/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  sox,
-  flac,
-  lame,
-  wrapQtAppsHook,
-  ffmpeg,
-  vorbis-tools,
-  pulseaudio,
-  nodejs,
-  yt-dlp,
-  opus-tools,
-  gst_all_1,
-  enableSonos ? true,
-  qtwayland,
-}:
-let
-  packages = [
-    vorbis-tools
-    sox
-    flac
-    lame
-    opus-tools
-    gst_all_1.gstreamer
-    nodejs
-    ffmpeg
-    yt-dlp
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pulseaudio ];
-
-in
-python3Packages.buildPythonApplication {
-  pname = "mkchromecast-unstable";
-  version = "2025-12-21";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "muammar";
-    repo = "mkchromecast";
-    rev = "9cdc5f3f9060ef4078522366ce896356515d8e52";
-    hash = "sha256-UMzOIxgeTpAFQZtYirOYPoVcKgiKdGx2zwVyWmo32w4=";
-  };
-
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux qtwayland;
-  propagatedBuildInputs =
-    with python3Packages;
-    (
-      [
-        pychromecast
-        psutil
-        mutagen
-        flask
-        netifaces
-        requests
-        pyqt5
-      ]
-      ++ lib.optionals enableSonos [ soco ]
-    );
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace 'platform.system() == "Darwin"' 'False' \
-      --replace 'platform.system() == "Linux"' 'True'
-  '';
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  # Relies on an old version (0.7.7) of PyChromecast unavailable in Nixpkgs.
-  # Is also I/O bound and impure, testing an actual device, so we disable.
-  doCheck = false;
-
-  dontWrapQtApps = true;
-
-  makeWrapperArgs = [
-    "\${qtWrapperArgs[@]}"
-    "--prefix PATH : ${lib.makeBinPath packages}"
-  ];
-
-  postInstall = ''
-    substituteInPlace $out/${python3Packages.python.sitePackages}/mkchromecast/video.py \
-      --replace '/usr/share/mkchromecast/nodejs/' '${placeholder "out"}/share/mkchromecast/nodejs/'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install -Dm 755 -t $out/bin bin/audiodevice
-    substituteInPlace $out/${python3Packages.python.sitePackages}/mkchromecast/audio_devices.py \
-      --replace './bin/audiodevice' '${placeholder "out"}/bin/audiodevice'
-  '';
-
-  meta = {
-    homepage = "https://mkchromecast.com/";
-    description = "Cast macOS and Linux Audio/Video to your Google Cast and Sonos Devices";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ shou ];
-    mainProgram = "mkchromecast";
-  };
-}
diff --git a/pkgs/applications/office/mytetra/default.nix b/pkgs/applications/office/mytetra/default.nix
deleted file mode 100644
index 0fae90828e9f..000000000000
--- a/pkgs/applications/office/mytetra/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  qtsvg,
-  makeWrapper,
-  wrapQtAppsHook,
-  xdg-utils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mytetra";
-  version = "1.44.183";
-
-  src = fetchFromGitHub {
-    owner = "xintrea";
-    repo = "mytetra_dev";
-    rev = "v.${version}";
-    sha256 = "sha256-9fPioIws+9rzczCsbtOS/ra4eW5FZZeiKmDpqJqx3MQ=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    makeWrapper
-    wrapQtAppsHook
-  ];
-  buildInputs = [ qtsvg ];
-
-  hardeningDisable = [ "format" ];
-
-  # K&R-style declarations in vendored mimetex break under gcc 15's C23 default.
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
-
-  preBuild = ''
-    substituteInPlace app/app.pro \
-      --replace /usr/local/bin $out/bin \
-      --replace /usr/share $out/share
-
-    substituteInPlace app/src/views/mainWindow/MainWindow.cpp \
-      --replace ":/resource/pic/logo.svg" "$out/share/icons/hicolor/48x48/apps/mytetra.png"
-
-    # https://github.com/xintrea/mytetra_dev/issues/164
-    substituteInPlace thirdParty/mimetex/mimetex.c \
-      --replace "const char *strcasestr" "char *strcasestr"
-  '';
-
-  postFixup = ''
-    # make xdg-open overrideable at runtime
-    wrapProgram $out/bin/mytetra \
-      --suffix PATH : ${xdg-utils}/bin
-  '';
-
-  meta = {
-    description = "Smart manager for information collecting";
-    mainProgram = "mytetra";
-    homepage = "https://webhamster.ru/site/page/index/articles/projectcode/138";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/science/electronics/openhantek6022/default.nix b/pkgs/applications/science/electronics/openhantek6022/default.nix
deleted file mode 100644
index e92a92890c6c..000000000000
--- a/pkgs/applications/science/electronics/openhantek6022/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  cmake,
-  wrapQtAppsHook,
-  qtbase,
-  qttools,
-  fftw,
-  libusb1,
-  libglvnd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openhantek6022";
-  version = "3.4.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenHantek";
-    repo = "OpenHantek6022";
-    rev = version;
-    sha256 = "sha256-FT+DyfD5WHBblRXWXFnyB2xwoIgoh84oB+QN32wx78c=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    fftw
-    libusb1
-    libglvnd
-    qtbase
-    qttools
-  ];
-
-  postPatch = ''
-    # Fix up install paths & checks
-    sed -i 's#if(EXISTS ".*")#if(1)#g' CMakeLists.txt
-    sed -i 's#/lib/udev#lib/udev#g' CMakeLists.txt
-    sed -i 's#/usr/share#share#g' CMakeLists.txt
-  '';
-
-  doInstallCheck = true;
-
-  meta = {
-    description = "Free software for Hantek and compatible (Voltcraft/Darkwire/Protek/Acetech) USB digital signal oscilloscopes";
-    mainProgram = "OpenHantek";
-    homepage = "https://github.com/OpenHantek/OpenHantek6022";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ baracoder ];
-    platforms = qtbase.meta.platforms;
-  };
-}
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
deleted file mode 100644
index e8a83f45b3d7..000000000000
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ /dev/null
@@ -1,168 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoPatchelfHook,
-  requireFile,
-  alsa-lib,
-  dbus,
-  fontconfig,
-  freetype,
-  gcc,
-  glib,
-  installShellFiles,
-  libssh2,
-  ncurses,
-  opencv4,
-  openssl,
-  unixodbc,
-  xkeyboard_config,
-  libxtst,
-  libxrender,
-  libxrandr,
-  libxmu,
-  libxi,
-  libxfixes,
-  libxext,
-  libxcursor,
-  libx11,
-  libsm,
-  libice,
-  libxcb,
-  zlib,
-  libxml2,
-  libuuid,
-  lang ? "en",
-  libGL,
-  libGLU,
-  wrapQtAppsHook,
-}:
-
-let
-  l10n = import ./l10ns.nix {
-    lib = lib;
-    inherit requireFile lang;
-  };
-  dirName = "WolframEngine";
-in
-stdenv.mkDerivation rec {
-  pname = "wolfram-engine";
-
-  inherit (l10n) version src;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    installShellFiles
-    wrapQtAppsHook
-  ];
-  dontWrapQtApps = true;
-
-  buildInputs = [
-    alsa-lib
-    dbus
-    fontconfig
-    freetype
-    gcc.cc
-    gcc.libc
-    glib
-    libssh2
-    ncurses
-    opencv4
-    openssl
-    (lib.getLib stdenv.cc.cc)
-    unixodbc
-    xkeyboard_config
-    libxml2
-    libuuid
-    zlib
-    libGL
-    libGLU
-    libx11
-    libxext
-    libxtst
-    libxi
-    libxmu
-    libxrender
-    libxcb
-    libxcursor
-    libxfixes
-    libxrandr
-    libice
-    libsm
-  ];
-
-  # some bundled libs are found through LD_LIBRARY_PATH
-  autoPatchelfIgnoreMissingDeps = true;
-
-  ldpath =
-    lib.makeLibraryPath buildInputs
-    + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") (
-      ":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs
-    );
-
-  unpackPhase = ''
-    # find offset from file
-    offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
-    dd if="$src" ibs=$offset skip=1 | tar -xf -
-    cd Unix
-  '';
-
-  installPhase = ''
-    cd Installer
-    sed -i -e 's/^PATH=/# PATH=/' -e 's/=`id -[ug]`/=0/' MathInstaller
-
-    # Installer wants to write default config in HOME
-    export HOME=$(mktemp -d)
-
-    # Fix the installation script
-    patchShebangs MathInstaller
-    substituteInPlace MathInstaller \
-      --replace-fail '`hostname`' "" \
-      --replace-fail "chgrp" "# chgrp" \
-      --replace-fail "chown" ": # chown"
-
-    # Install the desktop items
-    export XDG_DATA_HOME="$out/share"
-
-    ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/${dirName} -silent
-
-    # Fix library paths
-    cd $out/libexec/${dirName}/Executables
-    for path in MathKernel math mcc wolfram; do
-      makeWrapper $out/libexec/${dirName}/Executables/$path $out/bin/$path --set LD_LIBRARY_PATH "${zlib}/lib:${lib.getLib stdenv.cc.cc}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}"
-    done
-
-    for path in WolframKernel wolframscript; do
-      makeWrapper $out/libexec/${dirName}/SystemFiles/Kernel/Binaries/Linux-x86-64/$path $out/bin/$path --set LD_LIBRARY_PATH "${zlib}/lib:${lib.getLib stdenv.cc.cc}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}"
-    done
-
-    wrapQtApp "$out/libexec/${dirName}/SystemFiles/FrontEnd/Binaries/Linux-x86-64/WolframPlayer" \
-      --set LD_LIBRARY_PATH "${zlib}/lib:${lib.getLib stdenv.cc.cc}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}" \
-      --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb"
-    if ! isELF "$out/libexec/${dirName}/SystemFiles/FrontEnd/Binaries/Linux-x86-64/WolframPlayer"; then
-      substituteInPlace $out/libexec/${dirName}/SystemFiles/FrontEnd/Binaries/Linux-x86-64/WolframPlayer \
-        --replace-fail "TopDirectory=" "TopDirectory=$out/libexec/${dirName} #";
-    fi
-
-    for path in WolframPlayer wolframplayer; do
-      makeWrapper $out/libexec/${dirName}/Executables/$path $out/bin/$path
-    done
-
-    # Install man pages
-    installManPage $out/libexec/${dirName}/SystemFiles/SystemDocumentation/Unix/*
-  '';
-
-  # This is primarily an IO bound build; there's little benefit to building remotely.
-  preferLocalBuild = true;
-
-  # Stripping causes the program to core dump.
-  dontStrip = true;
-
-  meta = {
-    description = "Wolfram Engine computational software system";
-    homepage = "https://www.wolfram.com/engine/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ fbeffa ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/science/math/wolfram-engine/l10ns.nix b/pkgs/applications/science/math/wolfram-engine/l10ns.nix
deleted file mode 100644
index b362e6de0594..000000000000
--- a/pkgs/applications/science/math/wolfram-engine/l10ns.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  requireFile,
-  lang,
-  majorVersion ? null,
-}:
-
-let
-  allVersions =
-    lib.flip map
-      # N.B. Versions in this list should be ordered from newest to oldest.
-      [
-        {
-          version = "14.1.0";
-          lang = "en";
-          language = "English";
-          sha256 = "1kxdvm3i7nn3ws784y972h2br1n0y82kkkjvz7c5llssv6d3pgj8";
-          installer = "WolframEngine_14.1.0_LIN.sh";
-        }
-        {
-          version = "13.3.0";
-          lang = "en";
-          language = "English";
-          sha256 = "96106ac8ed6d0e221a68d846117615c14025320f927e5e0ed95b1965eda68e31";
-          installer = "WolframEngine_13.3.0_LINUX.sh";
-        }
-        {
-          version = "13.2.0";
-          lang = "en";
-          language = "English";
-          sha256 = "1xvg1n64iq52jxnk9y551m5iwkkz6cxzwyw28h8d0kq36aaiky24";
-          installer = "WolframEngine_13.2.0_LINUX.sh";
-        }
-        {
-          version = "13.1.0";
-          lang = "en";
-          language = "English";
-          sha256 = "1659kyp38a8xknic95pynx9fsgn96i8jn9lnk89pc8n6vydw1460";
-          installer = "WolframEngine_13.1.0_LINUX.sh";
-        }
-        {
-          version = "13.0.1";
-          lang = "en";
-          language = "English";
-          sha256 = "1rrxi7d51m02407k719fq829jzanh550wr810i22n3irhk8axqga";
-          installer = "WolframEngine_13.0.1_LINUX.sh";
-        }
-        {
-          version = "13.0.0";
-          lang = "en";
-          language = "English";
-          sha256 = "10cpwllz9plxz22iqdh6xgkxqphl9s9nq8ax16pafjll6j9kqy1q";
-          installer = "WolframEngine_13.0.0_LINUX.sh";
-        }
-      ]
-      (
-        {
-          version,
-          lang,
-          language,
-          sha256,
-          installer,
-        }:
-        {
-          inherit version lang;
-          name = "wolfram-engine-${version}" + lib.optionalString (lang != "en") "-${lang}";
-          src = requireFile {
-            name = installer;
-            message = ''
-              This nix expression requires that ${installer} is
-              already part of the store. Download the file from
-              https://www.wolfram.com/engine/ and add it to the nix store
-              with nix-store --add-fixed sha256 <FILE>.
-            '';
-            inherit sha256;
-          };
-        }
-      );
-  minVersion =
-    if majorVersion == null then
-      lib.elemAt (builtins.splitVersion (lib.elemAt allVersions 0).version) 0
-    else
-      majorVersion;
-  maxVersion = toString (1 + builtins.fromJSON minVersion);
-in
-lib.findFirst (
-  l: (l.lang == lang && l.version >= minVersion && l.version < maxVersion)
-) (throw "Version ${minVersion} in language ${lang} not supported") allVersions
diff --git a/pkgs/applications/science/misc/vite/default.nix b/pkgs/applications/science/misc/vite/default.nix
deleted file mode 100644
index 1bdabe3875d6..000000000000
--- a/pkgs/applications/science/misc/vite/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-  lib,
-  cmake,
-  qtbase,
-  qttools,
-  qtcharts,
-  libGLU,
-  libGL,
-  glm,
-  glew,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vite";
-  version = "1.4";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.inria.fr";
-    owner = "solverstack";
-    repo = "vite";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-z2M4BazLzO/NCcq/VKb+tgrZ6QUs+AX0BbzJW809Krg=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "cmake4-fix";
-      url = "https://gitlab.inria.fr/solverstack/vite/-/commit/0359f78c8b11ced3a79ac4d73f4ecb9087eba1e8.patch";
-      hash = "sha256-UMg21ZlwyRSVQ4CD1oKNUkT+RNxqOIQi2WNBLbYPkJg=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    qtcharts
-    libGLU
-    libGL
-    glm
-    glew
-  ];
-
-  meta = {
-    description = "Visual Trace Explorer (ViTE), a tool to visualize execution traces";
-    mainProgram = "vite";
-
-    longDescription = ''
-      ViTE is a trace explorer. It is a tool to visualize execution
-      traces in Pajé or OTF format for debugging and profiling
-      parallel or distributed applications.
-    '';
-
-    homepage = "http://vite.gforge.inria.fr/";
-    license = lib.licenses.cecill20;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/qmediathekview/default.nix b/pkgs/applications/video/qmediathekview/default.nix
deleted file mode 100644
index 0abe2d514ca7..000000000000
--- a/pkgs/applications/video/qmediathekview/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost,
-  qtbase,
-  xz,
-  qmake,
-  pkg-config,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "QMediathekView";
-  version = "0.2.1";
-
-  src = fetchFromGitHub {
-    owner = "adamreichold";
-    repo = "QMediathekView";
-    rev = "v${version}";
-    sha256 = "0i9hac9alaajbra3lx23m0iiq6ww4is00lpbzg5x70agjrwj0nd6";
-  };
-
-  postPatch = ''
-    substituteInPlace QMediathekView.pro \
-      --replace /usr ""
-  '';
-
-  buildInputs = [
-    qtbase
-    xz
-    boost
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  installFlags = [ "INSTALL_ROOT=$(out)" ];
-
-  meta = {
-    description = "Alternative Qt-based front-end for the database maintained by the MediathekView project";
-    inherit (src.meta) homepage;
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    broken = stdenv.hostPlatform.isAarch64;
-    mainProgram = "QMediathekView";
-  };
-}
diff --git a/pkgs/by-name/li/libosmscout/package.nix b/pkgs/by-name/li/libosmscout/package.nix
new file mode 100644
index 000000000000..8fe0cb9fc900
--- /dev/null
+++ b/pkgs/by-name/li/libosmscout/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  marisa,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "libosmscout";
+  version = "2022.04.25";
+
+  src = fetchFromGitHub {
+    owner = "Framstag";
+    repo = "libosmscout";
+    rev = "4c3b28472864b8e9cdda80a05ec73ef22cb39323";
+    sha256 = "sha256-Qe5TkF4BwlsEI7emC0gdc7SmS4QrSGLiO0QdjuJA09g=";
+  };
+
+  patches = [
+    # Fix build with libxml v2.12
+    # FIXME: Remove at next package update
+    (fetchpatch {
+      name = "libxml-2.12-fix.patch";
+      url = "https://github.com/Framstag/libosmscout/commit/db7b307de1a1146a6868015a0adfc2e21b7d5e39.patch";
+      hash = "sha256-5NDamzb2K18sMVfREnUNksgD2NL7ELzLl83SlGIveO0=";
+    })
+  ];
+
+  cmakeFlags = [ "-DOSMSCOUT_BUILD_TESTS=OFF" ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    marisa
+    libsForQt5.qttools
+    libsForQt5.qtlocation
+  ];
+
+  meta = {
+    description = "Simple, high-level interfaces for offline location and POI lokup, rendering and routing functionalities based on OpenStreetMap (OSM) data";
+    homepage = "https://libosmscout.sourceforge.net/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.Thra11 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ma/manuskript/package.nix b/pkgs/by-name/ma/manuskript/package.nix
new file mode 100644
index 000000000000..ecc140a74ba6
--- /dev/null
+++ b/pkgs/by-name/ma/manuskript/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  zlib,
+  fetchFromGitHub,
+  python3Packages,
+  libsForQt5,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "manuskript";
+  version = "0.17.0";
+
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    repo = "manuskript";
+    owner = "olivierkes";
+    tag = finalAttrs.version;
+    hash = "sha256-jOhbN6lMx04q60S0VOABmSNE/x9Er9exFYvWJe2INlE=";
+  };
+
+  nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
+
+  propagatedBuildInputs = [
+    python3Packages.pyqt5
+    python3Packages.lxml
+    zlib
+  ];
+
+  patchPhase = ''
+    substituteInPlace manuskript/ui/welcome.py \
+      --replace sample-projects $out/share/manuskript/sample-projects
+  '';
+
+  buildPhase = "";
+
+  installPhase = ''
+    mkdir -p $out/share/manuskript
+    cp -av  bin/ i18n/ libs/ manuskript/ resources/ icons/ $out
+    cp -r sample-projects/ $out/share/manuskript
+  '';
+
+  postFixup = ''
+    wrapQtApp $out/bin/manuskript
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Open-source tool for writers";
+    homepage = "https://www.theologeek.ch/manuskript";
+    longDescription = ''
+      Manuskript is a tool for those writer who like to organize and
+      plan everything before writing.  The snowflake method can help you
+      grow your idea into a book, by leading you step by step and asking
+      you questions to go deeper. While writing, keep track of notes
+      about every characters, plot, event, place in your story.
+
+      Develop complex characters and keep track of all useful infos.
+      Create intricate plots, linked to your characters, and use them to
+      outline your story. Organize your ideas about the world your
+      characters live in.
+    '';
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ strawbee ];
+    platforms = lib.platforms.unix;
+    mainProgram = "manuskript";
+  };
+})
diff --git a/pkgs/by-name/ma/masterpdfeditor4/package.nix b/pkgs/by-name/ma/masterpdfeditor4/package.nix
new file mode 100644
index 000000000000..84b70d3cad60
--- /dev/null
+++ b/pkgs/by-name/ma/masterpdfeditor4/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  fetchurl,
+  sane-backends,
+  autoPatchelfHook,
+  lib,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "masterpdfeditor4";
+  version = "4.3.89";
+
+  src = fetchurl {
+    url = "https://code-industry.net/public/master-pdf-editor-${version}_qt5.amd64.tar.gz";
+    sha256 = "0k5bzlhqglskiiq86nmy18mnh5bf2w3mr9cq3pibrwn5pisxnxxc";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    sane-backends
+    stdenv.cc.cc
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    app_dir=$out/opt/masterpdfeditor4
+    mkdir -p $out/bin
+
+    substituteInPlace masterpdfeditor4.desktop \
+      --replace 'Exec=/opt/master-pdf-editor-4' "Exec=$out/bin" \
+      --replace 'Path=/opt/master-pdf-editor-4' "Path=$out/bin" \
+      --replace 'Icon=/opt/master-pdf-editor-4' "Icon=masterpdfeditor4"
+
+    install -Dm644 -t $out/share/icons/hicolor/128x128/apps masterpdfeditor4.png
+    install -Dm644 -t $out/share/applications masterpdfeditor4.desktop
+    install -Dm755 -t $app_dir                masterpdfeditor4
+    install -Dm644 license.txt $out/share/$name/LICENSE
+    ln -s $app_dir/masterpdfeditor4 $out/bin/masterpdfeditor4
+    cp -v -r stamps templates lang fonts $app_dir
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Master PDF Editor - version 4, without watermark";
+    homepage = "https://code-industry.net/free-pdf-editor/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfreeRedistributable;
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/mk/mkchromecast/package.nix b/pkgs/by-name/mk/mkchromecast/package.nix
new file mode 100644
index 000000000000..5d95d8c485f1
--- /dev/null
+++ b/pkgs/by-name/mk/mkchromecast/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  sox,
+  flac,
+  lame,
+  ffmpeg,
+  vorbis-tools,
+  pulseaudio,
+  nodejs,
+  yt-dlp,
+  opus-tools,
+  gst_all_1,
+  enableSonos ? true,
+  libsForQt5,
+}:
+let
+  packages = [
+    vorbis-tools
+    sox
+    flac
+    lame
+    opus-tools
+    gst_all_1.gstreamer
+    nodejs
+    ffmpeg
+    yt-dlp
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ pulseaudio ];
+
+in
+python3Packages.buildPythonApplication {
+  pname = "mkchromecast-unstable";
+  version = "2025-12-21";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "muammar";
+    repo = "mkchromecast";
+    rev = "9cdc5f3f9060ef4078522366ce896356515d8e52";
+    hash = "sha256-UMzOIxgeTpAFQZtYirOYPoVcKgiKdGx2zwVyWmo32w4=";
+  };
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux libsForQt5.qtwayland;
+  propagatedBuildInputs =
+    with python3Packages;
+    (
+      [
+        pychromecast
+        psutil
+        mutagen
+        flask
+        netifaces
+        requests
+        pyqt5
+      ]
+      ++ lib.optionals enableSonos [ soco ]
+    );
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace 'platform.system() == "Darwin"' 'False' \
+      --replace 'platform.system() == "Linux"' 'True'
+  '';
+
+  nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
+
+  # Relies on an old version (0.7.7) of PyChromecast unavailable in Nixpkgs.
+  # Is also I/O bound and impure, testing an actual device, so we disable.
+  doCheck = false;
+
+  dontWrapQtApps = true;
+
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+    "--prefix PATH : ${lib.makeBinPath packages}"
+  ];
+
+  postInstall = ''
+    substituteInPlace $out/${python3Packages.python.sitePackages}/mkchromecast/video.py \
+      --replace '/usr/share/mkchromecast/nodejs/' '${placeholder "out"}/share/mkchromecast/nodejs/'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install -Dm 755 -t $out/bin bin/audiodevice
+    substituteInPlace $out/${python3Packages.python.sitePackages}/mkchromecast/audio_devices.py \
+      --replace './bin/audiodevice' '${placeholder "out"}/bin/audiodevice'
+  '';
+
+  meta = {
+    homepage = "https://mkchromecast.com/";
+    description = "Cast macOS and Linux Audio/Video to your Google Cast and Sonos Devices";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ shou ];
+    mainProgram = "mkchromecast";
+  };
+}
diff --git a/pkgs/by-name/mo/molsketch/openbabel.patch b/pkgs/by-name/mo/molsketch/openbabel.patch
new file mode 100644
index 000000000000..80786bbab4dd
--- /dev/null
+++ b/pkgs/by-name/mo/molsketch/openbabel.patch
@@ -0,0 +1,12 @@
+diff --git a/obabeliface/obabeliface.cpp b/obabeliface/obabeliface.cpp
+index 98a9020..a168803 100644
+--- a/obabeliface/obabeliface.cpp
++++ b/obabeliface/obabeliface.cpp
+@@ -196,6 +196,7 @@ namespace Molsketch
+ 
+   // TODO should be const, but OpenBabel iterator methods do not support const
+   bool hasCoordinates(OpenBabel::OBMol &molecule) {
++    using namespace OpenBabel;
+     FOR_ATOMS_OF_MOL(obatom, molecule) {
+       if (obatom->GetVector() != OpenBabel::VZero)
+         return true;
diff --git a/pkgs/by-name/mo/molsketch/package.nix b/pkgs/by-name/mo/molsketch/package.nix
new file mode 100644
index 000000000000..3aea780b0450
--- /dev/null
+++ b/pkgs/by-name/mo/molsketch/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  libsForQt5,
+  hicolor-icon-theme,
+  openbabel,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "molsketch";
+  version = "0.8.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/molsketch/Molsketch-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-6wFvl3Aktv8RgEdI2ENsKallKlYy/f8Tsm5C0FB/igI=";
+  };
+
+  patches = [
+    ./openbabel.patch
+  ];
+
+  # uses C++17 APIs like std::transform_reduce
+  postPatch = ''
+    substituteInPlace molsketch/CMakeLists.txt \
+      --replace "CXX_STANDARD 14" "CXX_STANDARD 17"
+    substituteInPlace libmolsketch/CMakeLists.txt \
+      --replace "CXX_STANDARD 14" "CXX_STANDARD 17"
+    substituteInPlace obabeliface/CMakeLists.txt \
+      --replace "CXX_STANDARD 14" "CXX_STANDARD 17"
+  '';
+
+  cmakeFlags = [
+    "-DMSK_PREFIX=${placeholder "out"}"
+  ];
+
+  postFixup = ''
+    ln -s $out/lib/molsketch/* $out/lib/.
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    hicolor-icon-theme
+    openbabel
+    desktop-file-utils
+  ];
+
+  meta = {
+    description = "2D molecule editor";
+    homepage = "https://sourceforge.net/projects/molsketch/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.moni ];
+    mainProgram = "molsketch";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/mo/moolticute/package.nix b/pkgs/by-name/mo/moolticute/package.nix
new file mode 100644
index 000000000000..dbcfa3829f0a
--- /dev/null
+++ b/pkgs/by-name/mo/moolticute/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libusb1,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "moolticute";
+  version = "1.03.0";
+
+  src = fetchFromGitHub {
+    owner = "mooltipass";
+    repo = "moolticute";
+    rev = "v${version}";
+    sha256 = "sha256-S2Pnueo3opP1k6XBBHGAyRJpkNuI1Hotz7ypXa/96eQ=";
+  };
+
+  outputs = [
+    "out"
+    "udev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.qmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libusb1
+    libsForQt5.qtbase
+    libsForQt5.qtwebsockets
+  ];
+
+  doInstallCheck = true;
+
+  preConfigure = "mkdir -p build && cd build";
+  qmakeFlags = [ "../Moolticute.pro" ];
+
+  preInstall = ''
+    mkdir -p $udev/lib/udev/rules.d
+    sed -n '/^UDEV_RULE=="\$(cat <<-EOF$/,/^EOF$/p' ../data/moolticute.sh |
+        sed '1d;$d' > $udev/lib/udev/rules.d/50-mooltipass.rules
+  '';
+
+  meta = {
+    description = "GUI app and daemon to work with Mooltipass device via USB";
+    longDescription = ''
+      To install udev rules, add `services.udev.packages = [ pkgs.moolticute.udev ]`
+      into `nixos/configuration.nix`.
+    '';
+    homepage = "https://github.com/mooltipass/moolticute";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      kirikaza
+      hughobrien
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/my/mytetra/package.nix b/pkgs/by-name/my/mytetra/package.nix
new file mode 100644
index 000000000000..373864b8f1b1
--- /dev/null
+++ b/pkgs/by-name/my/mytetra/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  libsForQt5,
+  xdg-utils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mytetra";
+  version = "1.44.183";
+
+  src = fetchFromGitHub {
+    owner = "xintrea";
+    repo = "mytetra_dev";
+    rev = "v.${version}";
+    sha256 = "sha256-9fPioIws+9rzczCsbtOS/ra4eW5FZZeiKmDpqJqx3MQ=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    makeWrapper
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [ libsForQt5.qtsvg ];
+
+  hardeningDisable = [ "format" ];
+
+  # K&R-style declarations in vendored mimetex break under gcc 15's C23 default.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
+  preBuild = ''
+    substituteInPlace app/app.pro \
+      --replace /usr/local/bin $out/bin \
+      --replace /usr/share $out/share
+
+    substituteInPlace app/src/views/mainWindow/MainWindow.cpp \
+      --replace ":/resource/pic/logo.svg" "$out/share/icons/hicolor/48x48/apps/mytetra.png"
+
+    # https://github.com/xintrea/mytetra_dev/issues/164
+    substituteInPlace thirdParty/mimetex/mimetex.c \
+      --replace "const char *strcasestr" "char *strcasestr"
+  '';
+
+  postFixup = ''
+    # make xdg-open overrideable at runtime
+    wrapProgram $out/bin/mytetra \
+      --suffix PATH : ${xdg-utils}/bin
+  '';
+
+  meta = {
+    description = "Smart manager for information collecting";
+    mainProgram = "mytetra";
+    homepage = "https://webhamster.ru/site/page/index/articles/projectcode/138";
+    license = lib.licenses.gpl3;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/of/ofono-phonesim/package.nix b/pkgs/by-name/of/ofono-phonesim/package.nix
new file mode 100644
index 000000000000..f5e929dd690d
--- /dev/null
+++ b/pkgs/by-name/of/ofono-phonesim/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoreconfHook,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "ofono-phonesim";
+  version = "unstable-2019-11-18";
+
+  src = fetchzip {
+    url = "https://git.kernel.org/pub/scm/network/ofono/phonesim.git/snapshot/phonesim-adf231a84cd3708b825dc82c56e841dd7e3b4541.tar.gz";
+    sha256 = "1840914sz46l8h2jwa0lymw6dvgj72wq9bhp3k4v4rk6masbf6hp";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+  ];
+
+  makeFlags = [
+    "MOC=${libsForQt5.qtbase.dev}/bin/moc"
+    "UIC=${libsForQt5.qtbase.dev}/bin/uic"
+  ];
+
+  meta = {
+    description = "Phone Simulator for modem testing";
+    mainProgram = "phonesim";
+    homepage = "https://01.org/ofono";
+    license = lib.licenses.gpl2;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/op/openhantek6022/package.nix b/pkgs/by-name/op/openhantek6022/package.nix
new file mode 100644
index 000000000000..481dd40bb622
--- /dev/null
+++ b/pkgs/by-name/op/openhantek6022/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  cmake,
+  libsForQt5,
+  fftw,
+  libusb1,
+  libglvnd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openhantek6022";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenHantek";
+    repo = "OpenHantek6022";
+    rev = version;
+    sha256 = "sha256-FT+DyfD5WHBblRXWXFnyB2xwoIgoh84oB+QN32wx78c=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    fftw
+    libusb1
+    libglvnd
+    libsForQt5.qtbase
+    libsForQt5.qttools
+  ];
+
+  postPatch = ''
+    # Fix up install paths & checks
+    sed -i 's#if(EXISTS ".*")#if(1)#g' CMakeLists.txt
+    sed -i 's#/lib/udev#lib/udev#g' CMakeLists.txt
+    sed -i 's#/usr/share#share#g' CMakeLists.txt
+  '';
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Free software for Hantek and compatible (Voltcraft/Darkwire/Protek/Acetech) USB digital signal oscilloscopes";
+    mainProgram = "OpenHantek";
+    homepage = "https://github.com/OpenHantek/OpenHantek6022";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ baracoder ];
+    platforms = libsForQt5.qtbase.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/pd/pdfhummus/package.nix b/pkgs/by-name/pd/pdfhummus/package.nix
new file mode 100644
index 000000000000..8cf89b119ded
--- /dev/null
+++ b/pkgs/by-name/pd/pdfhummus/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+  zlib,
+  freetype,
+  libjpeg,
+  libtiff,
+  libpng,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pdfhummus";
+  version = "4.8.1";
+
+  src = fetchFromGitHub {
+    owner = "galkahana";
+    repo = "PDF-Writer";
+    rev = "v${version}";
+    hash = "sha256-uTy7XUUCje57pcwACNeeEMwdLCjsMMV5nSOmg9JpeRc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+  ];
+
+  propagatedBuildInputs = [
+    zlib
+    freetype
+    libjpeg
+    libtiff
+    libpng
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    "-DUSE_BUNDLED=OFF"
+    # Use bundled LibAesgm
+    "-DUSE_UNBUNDLED_FALLBACK_BUNDLED=ON"
+  ];
+
+  meta = {
+    description = "Fast and Free C++ Library for Creating, Parsing an Manipulating PDF Files and Streams";
+    homepage = "https://www.pdfhummus.com";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ wineee ];
+  };
+}
diff --git a/pkgs/by-name/pr/proxmark3/package.nix b/pkgs/by-name/pr/proxmark3/package.nix
new file mode 100644
index 000000000000..868e5796ddeb
--- /dev/null
+++ b/pkgs/by-name/pr/proxmark3/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gcc-arm-embedded,
+  readline,
+  bzip2,
+  openssl,
+  jansson,
+  gd,
+  whereami,
+  lua,
+  lz4,
+  udevCheckHook,
+  nix-update-script,
+  withGui ? true,
+  libsForQt5,
+  withPython ? true,
+  python3,
+  withBlueshark ? false,
+  bluez5,
+  withGeneric ? false,
+  withSmall ? false,
+  withoutFunctions ? [ ],
+  hardwarePlatform ? if withGeneric then "PM3GENERIC" else "PM3RDV4",
+  hardwarePlatformExtras ? lib.optionalString withBlueshark "BTADDON",
+  standalone ? "LF_SAMYRUN",
+}:
+assert withBlueshark -> stdenv.hostPlatform.isLinux;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "proxmark3";
+  version = "4.21128";
+
+  src = fetchFromGitHub {
+    owner = "RfidResearchGroup";
+    repo = "proxmark3";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KlSYbYEdLVsQCbRilqolGewH5ra9QXOHVgYk34aCous=";
+  };
+
+  postPatch = ''
+    # Remove hardcoded paths on Darwin
+    substituteInPlace Makefile.defs \
+      --replace-fail "/usr/bin/ar" "ar" \
+      --replace-fail "/usr/bin/ranlib" "ranlib"
+    # Replace hardcoded path to libwhereami
+    # Replace darwin sed syntax with gnused
+    substituteInPlace client/Makefile \
+      --replace-fail "/usr/include/whereami.h" "${whereami}/include/whereami.h" \
+      --replace-fail "sed -E -i '''" "sed -i"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    gcc-arm-embedded
+    udevCheckHook
+  ]
+  ++ lib.optional withGui libsForQt5.wrapQtAppsHook;
+  buildInputs = [
+    readline
+    bzip2
+    openssl
+    jansson
+    gd
+    lz4
+    whereami
+    lua
+  ]
+  ++ lib.optional withGui libsForQt5.qtbase
+  ++ lib.optional withPython python3
+  ++ lib.optional withBlueshark bluez5;
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "UDEV_PREFIX=${placeholder "out"}/etc/udev/rules.d"
+    "PLATFORM=${hardwarePlatform}"
+    "PLATFORM_EXTRAS=${hardwarePlatformExtras}"
+    "STANDALONE=${standalone}"
+    "USE_BREW=0"
+  ]
+  ++ lib.optional withSmall "PLATFORM_SIZE=256"
+  ++ map (x: "SKIP_${x}=1") withoutFunctions;
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Client for proxmark3, powerful general purpose RFID tool";
+    homepage = "https://github.com/RfidResearchGroup/proxmark3";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      nyanotech
+      emilytrau
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "pm3";
+  };
+})
diff --git a/pkgs/by-name/qd/qdjango/package.nix b/pkgs/by-name/qd/qdjango/package.nix
new file mode 100644
index 000000000000..ad780ca0d750
--- /dev/null
+++ b/pkgs/by-name/qd/qdjango/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  testers,
+  doxygen,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qdjango";
+  version = "unstable-2018-03-07";
+
+  src = fetchFromGitHub {
+    owner = "jlaine";
+    repo = "qdjango";
+    rev = "bda4755ece9d173a67b880e498027fcdc51598a8";
+    hash = "sha256-5MfRfsIlv73VMvKMBCLviXFovyGH0On5ukLIEy7zwkk=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  postPatch = ''
+    # HTML docs depend on regular docs
+    substituteInPlace qdjango.pro \
+      --replace 'dist.depends = docs' 'htmldocs.depends = docs'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # tst_Auth:constIterator (tests/db/auth/tst_auth.cpp:624) fails on Darwin?
+    # QVERIFY(&*(it += 2) == 0) evals to false
+    substituteInPlace tests/db/db.pro \
+      --replace 'auth' ""
+  '';
+
+  qmakeFlags = [
+    # Uses Qt testing infrastructure via QMake CONFIG testcase,
+    # defaults to installing all testcase targets under Qt prefix
+    # https://github.com/qt/qtbase/blob/29400a683f96867133b28299c0d0bd6bcf40df35/mkspecs/features/testcase.prf#L110-L120
+    "CONFIG+=no_testcase_installs"
+
+    # Qmake-generated pkg-config files default to Qt prefix
+    "QMAKE_PKGCONFIG_PREFIX=${placeholder "out"}"
+  ];
+
+  nativeBuildInputs = [
+    doxygen
+    libsForQt5.qmake
+  ];
+
+  dontWrapQtApps = true;
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  preCheck = ''
+    export QT_PLUGIN_PATH=${lib.getBin libsForQt5.qtbase}/${libsForQt5.qtbase.qtPluginPrefix}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # at this point in the build, install_name for dylibs hasn't been patched yet so we need to set the library path.
+    # for some reason, this doesn't work when just exporting the needed paths even though the autogenerated wrappers
+    # should at most prepend paths? just patch them into the wrappers instead
+    substituteInPlace $(find tests -name target_wrapper.sh) \
+      --replace 'DYLD_LIBRARY_PATH=' "DYLD_LIBRARY_PATH=$PWD/src/db:$PWD/src/http:"
+  '';
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Qt-based C++ web framework";
+    homepage = "https://github.com/jlaine/qdjango";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.all;
+    pkgConfigModules = [
+      "qdjango-db"
+      "qdjango-http"
+    ];
+  };
+})
diff --git a/pkgs/by-name/qe/qelectrotech/package.nix b/pkgs/by-name/qe/qelectrotech/package.nix
new file mode 100644
index 000000000000..7b05c2dec4c5
--- /dev/null
+++ b/pkgs/by-name/qe/qelectrotech/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  cmake,
+  libsForQt5,
+  pugixml,
+}:
+let
+  singleApplication = fetchFromGitHub {
+    owner = "itay-grudev";
+    repo = "SingleApplication";
+    tag = "v3.2.0";
+    hash = "sha256-qjpPYPe1Oism6TetD/dMvTo1qyZKOsOPW+MzzNpJf3A=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "qelectrotech";
+  version = "0.100";
+
+  src = fetchFromGitHub {
+    owner = "qelectrotech";
+    repo = "qelectrotech-source-mirror";
+    tag = version;
+    hash = "sha256-ElkqRiIHSXavXEw1ioFKL1cGnaBb2GXZuxgl98O4WuI=";
+  };
+
+  patches = [
+    # stripped down version of https://codeberg.org/gentoo/gentoo/src/branch/master/sci-electronics/qelectrotech/files/qelectrotech-0.90_pre20250820-cmake.patch
+    ./system-pugixml.patch
+  ];
+
+  # fix wrong cmake conditional
+  postPatch = ''
+    substituteInPlace cmake/fetch_kdeaddons.cmake \
+      --replace-fail "DEFINED BUILD_WITH_KF5" "BUILD_WITH_KF5"
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_WITH_KF5=OFF"
+    # relies on vendored catch2
+    "-DPACKAGE_TESTS=OFF"
+    "-DFETCHCONTENT_SOURCE_DIR_SINGLEAPPLICATION=${singleApplication}"
+    "-DBUILD_PUGIXML=OFF"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+    cmake
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    pugixml
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 qelectrotech $out/bin/qelectrotech
+
+    install -Dm444 -t $out/share/applications misc/qelectrotech.desktop
+
+    mkdir -p $out/share/qelectrotech
+    cp -r elements $out/share/qelectrotech
+    cp -r titleblocks $out/share/qelectrotech
+    cp -r lang $out/share/qelectrotech
+    cp -r examples $out/share/qelectrotech
+
+    mkdir -p $out/share/icons/hicolor
+    cp -r ico $out/share/icons/hicolor
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Free software to create electric diagrams";
+    mainProgram = "qelectrotech";
+    homepage = "https://qelectrotech.org/";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ yvesf ];
+    platforms = libsForQt5.qtbase.meta.platforms;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/by-name/qe/qelectrotech/system-pugixml.patch b/pkgs/by-name/qe/qelectrotech/system-pugixml.patch
new file mode 100644
index 000000000000..4b3295abc448
--- /dev/null
+++ b/pkgs/by-name/qe/qelectrotech/system-pugixml.patch
@@ -0,0 +1,57 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -121,7 +121,6 @@
+   ${QET_DIR}/sources/NameList
+   ${QET_DIR}/sources/NameList/ui
+   ${QET_DIR}/sources/utils
+-  ${QET_DIR}/pugixml/src
+   ${QET_DIR}/sources/dataBase
+   ${QET_DIR}/sources/dataBase/ui
+   ${QET_DIR}/sources/factory/ui
+--- a/cmake/qet_compilation_vars.cmake
++++ b/cmake/qet_compilation_vars.cmake
+@@ -421,10 +421,6 @@
+   ${QET_DIR}/sources/PropertiesEditor/propertieseditorwidget.cpp
+   ${QET_DIR}/sources/PropertiesEditor/propertieseditorwidget.h
+ 
+-  ${QET_DIR}/pugixml/src/pugiconfig.hpp
+-  ${QET_DIR}/pugixml/src/pugixml.cpp
+-  ${QET_DIR}/pugixml/src/pugixml.hpp
+-
+   ${QET_DIR}/sources/qetgraphicsitem/conductor.cpp
+   ${QET_DIR}/sources/qetgraphicsitem/conductor.h
+   ${QET_DIR}/sources/qetgraphicsitem/conductortextitem.cpp
+--- a/sources/diagramcontext.h
++++ b/sources/diagramcontext.h
+@@ -17,7 +17,7 @@
+ */
+ #ifndef DIAGRAM_CONTEXT_H
+ #define DIAGRAM_CONTEXT_H
+-#include "pugixml/src/pugixml.hpp"
++#include <pugixml.hpp>
+ 
+ #include <QDomElement>
+ #include <QHash>
+--- a/sources/ElementsCollection/elementslocation.h
++++ b/sources/ElementsCollection/elementslocation.h
+@@ -20,7 +20,7 @@
+ 
+ #include "../NameList/nameslist.h"
+ #include "../diagramcontext.h"
+-#include "pugixml/src/pugixml.hpp"
++#include <pugixml.hpp>
+ 
+ #include <QIcon>
+ #include <QString>
+--- a/sources/NameList/nameslist.h
++++ b/sources/NameList/nameslist.h
+@@ -17,7 +17,7 @@
+ */
+ #ifndef NAMES_LIST_H
+ #define NAMES_LIST_H
+-#include "pugixml/src/pugixml.hpp"
++#include <pugixml.hpp>
+ 
+ #include <QtXml>
+ /**
+
diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
new file mode 100644
index 000000000000..2c3d79f1716f
--- /dev/null
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  udevCheckHook,
+  udev,
+  libsForQt5,
+  alsa-lib,
+  ola,
+  libftdi1,
+  libusb-compat-0_1,
+  libsndfile,
+  libmad,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qlcplus";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "mcallegari";
+    repo = "qlcplus";
+    rev = "QLC+_${version}";
+    hash = "sha256-gEwcTIJhY78Ts0lUn4MVciV7sPIBkqlxPMa9I1nTHO0=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    pkg-config
+    udevCheckHook
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    udev
+    libsForQt5.qtmultimedia
+    libsForQt5.qtscript
+    libsForQt5.qtserialport
+    libsForQt5.qtwebsockets
+    alsa-lib
+    ola
+    libftdi1
+    libusb-compat-0_1
+    libsndfile
+    libmad
+  ];
+
+  qmakeFlags = [ "INSTALLROOT=$(out)" ];
+
+  postPatch = ''
+    patchShebangs .
+    sed -i -e '/unix:!macx:INSTALLROOT += \/usr/d' \
+            -e "s@\$\$LIBSDIR/qt4/plugins@''${qtPluginPrefix}@" \
+            -e "s@/etc/udev/rules.d@''${out}/lib/udev/rules.d@" \
+      variables.pri
+
+    # Fix gcc-13 build failure by removing blanket -Werror.
+    fgrep Werror variables.pri
+    substituteInPlace variables.pri --replace-fail "QMAKE_CXXFLAGS += -Werror" ""
+  '';
+
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+
+  postInstall = ''
+    ln -sf $out/lib/*/libqlcplus* $out/lib
+  '';
+
+  meta = {
+    description = "Free and cross-platform software to control DMX or analog lighting systems like moving heads, dimmers, scanners etc";
+    maintainers = [ ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    homepage = "https://www.qlcplus.org/";
+  };
+}
diff --git a/pkgs/by-name/qm/qmarkdowntextedit/package.nix b/pkgs/by-name/qm/qmarkdowntextedit/package.nix
new file mode 100644
index 000000000000..56df28267e51
--- /dev/null
+++ b/pkgs/by-name/qm/qmarkdowntextedit/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "qmarkdowntextedit";
+  version = "unstable-2023-04-02";
+
+  src = fetchFromGitHub {
+    owner = "pbek";
+    repo = "qmarkdowntextedit";
+    rev = "a23cc53e7e40e9dcfd0f815b2b3b6a5dc7304405";
+    hash = "sha256-EYBX2SJa8o4R/zEjSFbmFxhLI726WY21XmCkWIqPeFc=";
+  };
+
+  nativeBuildInputs = [ libsForQt5.qmake ];
+
+  dontWrapQtApps = true;
+
+  qmakeFlags = [
+    "qmarkdowntextedit-lib.pro"
+    "PREFIX=${placeholder "out"}"
+    "LIBDIR=${placeholder "out"}/lib"
+  ];
+
+  meta = {
+    description = "C++ Qt QPlainTextEdit widget with markdown highlighting and some other goodies";
+    homepage = "https://github.com/pbek/qmarkdowntextedit";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ wineee ];
+  };
+}
diff --git a/pkgs/by-name/qm/qmediathekview/package.nix b/pkgs/by-name/qm/qmediathekview/package.nix
new file mode 100644
index 000000000000..e83a58bf02d1
--- /dev/null
+++ b/pkgs/by-name/qm/qmediathekview/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  xz,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "QMediathekView";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "adamreichold";
+    repo = "QMediathekView";
+    rev = "v${version}";
+    sha256 = "0i9hac9alaajbra3lx23m0iiq6ww4is00lpbzg5x70agjrwj0nd6";
+  };
+
+  postPatch = ''
+    substituteInPlace QMediathekView.pro \
+      --replace /usr ""
+  '';
+
+  buildInputs = [
+    libsForQt5.qtbase
+    xz
+    boost
+  ];
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  installFlags = [ "INSTALL_ROOT=$(out)" ];
+
+  meta = {
+    description = "Alternative Qt-based front-end for the database maintained by the MediathekView project";
+    inherit (src.meta) homepage;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ dotlambda ];
+    broken = stdenv.hostPlatform.isAarch64;
+    mainProgram = "QMediathekView";
+  };
+}
diff --git a/pkgs/by-name/ra/radeon-profile/package.nix b/pkgs/by-name/ra/radeon-profile/package.nix
new file mode 100644
index 000000000000..a7de444b968a
--- /dev/null
+++ b/pkgs/by-name/ra/radeon-profile/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  libxrandr,
+  libdrm,
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "radeon-profile";
+  version = "20200824";
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtcharts
+    libxrandr
+    libdrm
+  ];
+
+  src =
+    (fetchFromGitHub {
+      owner = "marazmista";
+      repo = "radeon-profile";
+      rev = version;
+      sha256 = "0z6a9w79s5wiy8cvwcdp5wmgf6702d0wzw95f6176yhp4cwy4cq2";
+    })
+    + "/radeon-profile";
+
+  preConfigure = ''
+    substituteInPlace radeon-profile.pro \
+      --replace "/usr/" "$out/"
+  '';
+
+  meta = {
+    description = "Application to read current clocks of AMD Radeon cards";
+    homepage = "https://github.com/marazmista/radeon-profile";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "radeon-profile";
+  };
+
+}
diff --git a/pkgs/by-name/st/structuresynth/package.nix b/pkgs/by-name/st/structuresynth/package.nix
new file mode 100644
index 000000000000..226fd556b304
--- /dev/null
+++ b/pkgs/by-name/st/structuresynth/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  libsForQt5,
+  libGL,
+  libGLU,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "structuresynth";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "alemuntoni";
+    repo = "structuresynth";
+    rev = finalAttrs.version;
+    hash = "sha256-uFz4WPwA586B/5p+DUJ/W8KzbHLBhLIwP6mySZJ1vPY=";
+  };
+
+  patches = [
+    # This PR in 2 commits allow packaging of this project as standalone.
+    # It was merged upstream, so those 2 patches can be removed on next release.
+    (fetchpatch {
+      name = "shared-lib.patch";
+      url = "https://github.com/alemuntoni/StructureSynth/pull/1/commits/fdb87c55a03c6a0faa4335de5d29f0fb547b6102.patch";
+      hash = "sha256-/66x8HGyNhGwoxsbV+QIRFYQNuFSHYXNYkJzAn4jyJI=";
+    })
+    (fetchpatch {
+      name = "install-project.patch";
+      url = "https://github.com/alemuntoni/StructureSynth/pull/1/commits/f96a90f6a4c60e9e0316edd20ea77674a2b764a7.patch";
+      hash = "sha256-cSZAL1N2/Gd0x+9UkTUQxqVlb2m2MM8AA1Zzlo6S35w=";
+    })
+  ];
+
+  outputs = [
+    "dev"
+    "out"
+  ];
+
+  buildInputs = [
+    libGL
+    libGLU
+    libsForQt5.qtbase
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  meta = {
+    description = "Generate 3D structures by specifying a design grammar";
+    homepage = "https://github.com/alemuntoni/StructureSynth";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/by-name/su/subsurface/package.nix b/pkgs/by-name/su/subsurface/package.nix
new file mode 100644
index 000000000000..fbc41a4b5e54
--- /dev/null
+++ b/pkgs/by-name/su/subsurface/package.nix
@@ -0,0 +1,187 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  writeShellScriptBin,
+  cmake,
+  pkg-config,
+  curl,
+  grantlee,
+  hidapi,
+  libgit2,
+  libssh2,
+  libusb1,
+  libxml2,
+  libxslt,
+  libzip,
+  zlib,
+  libsForQt5,
+  libxcomposite,
+  bluez,
+  writeScript,
+}:
+
+let
+  version = "6.0.5504";
+
+  subsurfaceSrc = (
+    fetchFromGitHub {
+      owner = "Subsurface";
+      repo = "subsurface";
+      rev = "28ad7132d2283a3fc06872de6526bc19c077d203";
+      hash = "sha256-PQwBfm4oPGLU1HRFIcbgTYOYLeVhmEBgN5U8fnUMMlQ=";
+      fetchSubmodules = true;
+    }
+  );
+
+  libdc = stdenv.mkDerivation {
+    pname = "libdivecomputer-ssrf";
+    inherit version;
+
+    src = subsurfaceSrc;
+
+    sourceRoot = "${subsurfaceSrc.name}/libdivecomputer";
+
+    nativeBuildInputs = [
+      autoreconfHook
+      pkg-config
+    ];
+
+    buildInputs = [
+      zlib
+      libusb1
+      bluez
+      hidapi
+    ];
+
+    enableParallelBuilding = true;
+
+    meta = {
+      homepage = "https://www.libdivecomputer.org";
+      description = "Cross-platform and open source library for communication with dive computers from various manufacturers";
+      maintainers = with lib.maintainers; [ mguentner ];
+      license = lib.licenses.lgpl21;
+      platforms = lib.platforms.all;
+    };
+  };
+
+  googlemaps = stdenv.mkDerivation rec {
+    pname = "googlemaps";
+    version = "0.0.0.2";
+
+    src = fetchFromGitHub {
+      owner = "vladest";
+      repo = "googlemaps";
+      rev = "v.${version}";
+      hash = "sha256-PfSLFQeCeVNcCVDCZehxyNLQGT6gff5jNxMW8lAaP8c=";
+    };
+
+    nativeBuildInputs = [ libsForQt5.qmake ];
+
+    buildInputs = [
+      libsForQt5.qtbase
+      libsForQt5.qtlocation
+      libxcomposite
+    ];
+
+    dontWrapQtApps = true;
+
+    pluginsSubdir = "lib/qt-${libsForQt5.qtbase.qtCompatVersion}/plugins";
+
+    installPhase = ''
+      mkdir -p $out $(dirname ${pluginsSubdir}/geoservices)
+      mkdir -p ${pluginsSubdir}/geoservices
+      mv *.so ${pluginsSubdir}/geoservices
+      mv lib $out/
+    '';
+
+    meta = {
+      inherit (src.meta) homepage;
+      description = "QtLocation plugin for Google maps tile API";
+      maintainers = [ ];
+      license = lib.licenses.mit;
+      platforms = lib.platforms.all;
+    };
+  };
+
+  get-version = writeShellScriptBin "get-version" ''
+    echo -n ${version}
+  '';
+
+in
+stdenv.mkDerivation {
+  pname = "subsurface";
+  inherit version;
+
+  src = subsurfaceSrc;
+
+  postPatch = ''
+    install -m555 -t scripts ${lib.getExe get-version}
+  '';
+
+  buildInputs = [
+    bluez
+    curl
+    googlemaps
+    grantlee
+    libdc
+    libgit2
+    libssh2
+    libxml2
+    libxslt
+    libzip
+    libsForQt5.qtbase
+    libsForQt5.qtconnectivity
+    libsForQt5.qtsvg
+    libsForQt5.qttools
+    libsForQt5.qtpositioning
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+    pkg-config
+  ];
+
+  cmakeFlags = [
+    "-DLIBDC_FROM_PKGCONFIG=ON"
+    "-DNO_PRINTING=OFF"
+  ];
+
+  passthru = {
+    inherit version libdc googlemaps;
+    updateScript = writeScript "update-subsurface" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p git common-updater-scripts
+
+      set -eu -o pipefail
+      tmpdir=$(mktemp -d)
+      pushd $tmpdir
+      git clone -b current https://github.com/subsurface/subsurface.git
+      cd subsurface
+      sed -i '1s/#!\/bin\/bash/#!\/usr\/bin\/env bash/' ./scripts/get-version.sh
+      # this returns 6.0.????-local
+      new_version=$(./scripts/get-version.sh | cut -d '-' -f 1)
+      new_rev=$(git rev-list -1 HEAD)
+      popd
+      update-source-version subsurface "$new_version" --rev="$new_rev"
+      rm -rf $tmpdir
+    '';
+  };
+
+  meta = {
+    description = "Divelog program";
+    mainProgram = "subsurface";
+    longDescription = ''
+      Subsurface can track single- and multi-tank dives using air, Nitrox or TriMix.
+      It allows tracking of dive locations including GPS coordinates (which can also
+      conveniently be entered using a map interface), logging of equipment used and
+      names of other divers, and lets users rate dives and provide additional notes.
+    '';
+    homepage = "https://subsurface-divelog.org";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ mguentner ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ti/tiled/package.nix b/pkgs/by-name/ti/tiled/package.nix
new file mode 100644
index 000000000000..51178cec800d
--- /dev/null
+++ b/pkgs/by-name/ti/tiled/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  qbs,
+  libsForQt5,
+  zlib,
+  zstd,
+  libGL,
+}:
+
+let
+  qtEnv = libsForQt5.env "tiled-qt-env" [
+    libsForQt5.qtbase
+    libsForQt5.qtdeclarative
+    libsForQt5.qtsvg
+    libsForQt5.qttools
+    libsForQt5.qtwayland
+  ];
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tiled";
+  version = "1.12.1";
+
+  src = fetchFromGitHub {
+    owner = "mapeditor";
+    repo = "tiled";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-7Z6ibZyfFWdsxvz6rlGOqB9toULr4h2qa2uX9QXh1uU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qbs
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qtEnv
+    zlib
+    zstd
+    libGL
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  configurePhase = ''
+    runHook preConfigure
+
+    qbs setup-qt --settings-dir . ${qtEnv}/bin/qmake qtenv
+    qbs config --settings-dir . defaultProfile qtenv
+    qbs resolve --settings-dir . config:release qbs.installPrefix:/ projects.Tiled.installHeaders:true
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    qbs build --settings-dir . config:release
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    qbs install --settings-dir . --install-root $out config:release
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Free, easy to use and flexible tile map editor";
+    homepage = "https://www.mapeditor.org/";
+    license = with lib.licenses; [
+      bsd2 # libtiled and tmxviewer
+      gpl2Plus # all the rest
+    ];
+    maintainers = with lib.maintainers; [
+      dywedir
+      ryan4yin
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/vi/vite/package.nix b/pkgs/by-name/vi/vite/package.nix
new file mode 100644
index 000000000000..845c479a5b34
--- /dev/null
+++ b/pkgs/by-name/vi/vite/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  lib,
+  cmake,
+  libGLU,
+  libGL,
+  glm,
+  glew,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vite";
+  version = "1.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.inria.fr";
+    owner = "solverstack";
+    repo = "vite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z2M4BazLzO/NCcq/VKb+tgrZ6QUs+AX0BbzJW809Krg=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "cmake4-fix";
+      url = "https://gitlab.inria.fr/solverstack/vite/-/commit/0359f78c8b11ced3a79ac4d73f4ecb9087eba1e8.patch";
+      hash = "sha256-UMg21ZlwyRSVQ4CD1oKNUkT+RNxqOIQi2WNBLbYPkJg=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtcharts
+    libGLU
+    libGL
+    glm
+    glew
+  ];
+
+  meta = {
+    description = "Visual Trace Explorer (ViTE), a tool to visualize execution traces";
+    mainProgram = "vite";
+
+    longDescription = ''
+      ViTE is a trace explorer. It is a tool to visualize execution
+      traces in Pajé or OTF format for debugging and profiling
+      parallel or distributed applications.
+    '';
+
+    homepage = "http://vite.gforge.inria.fr/";
+    license = lib.licenses.cecill20;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/wo/wolfram-engine/l10ns.nix b/pkgs/by-name/wo/wolfram-engine/l10ns.nix
new file mode 100644
index 000000000000..b362e6de0594
--- /dev/null
+++ b/pkgs/by-name/wo/wolfram-engine/l10ns.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  requireFile,
+  lang,
+  majorVersion ? null,
+}:
+
+let
+  allVersions =
+    lib.flip map
+      # N.B. Versions in this list should be ordered from newest to oldest.
+      [
+        {
+          version = "14.1.0";
+          lang = "en";
+          language = "English";
+          sha256 = "1kxdvm3i7nn3ws784y972h2br1n0y82kkkjvz7c5llssv6d3pgj8";
+          installer = "WolframEngine_14.1.0_LIN.sh";
+        }
+        {
+          version = "13.3.0";
+          lang = "en";
+          language = "English";
+          sha256 = "96106ac8ed6d0e221a68d846117615c14025320f927e5e0ed95b1965eda68e31";
+          installer = "WolframEngine_13.3.0_LINUX.sh";
+        }
+        {
+          version = "13.2.0";
+          lang = "en";
+          language = "English";
+          sha256 = "1xvg1n64iq52jxnk9y551m5iwkkz6cxzwyw28h8d0kq36aaiky24";
+          installer = "WolframEngine_13.2.0_LINUX.sh";
+        }
+        {
+          version = "13.1.0";
+          lang = "en";
+          language = "English";
+          sha256 = "1659kyp38a8xknic95pynx9fsgn96i8jn9lnk89pc8n6vydw1460";
+          installer = "WolframEngine_13.1.0_LINUX.sh";
+        }
+        {
+          version = "13.0.1";
+          lang = "en";
+          language = "English";
+          sha256 = "1rrxi7d51m02407k719fq829jzanh550wr810i22n3irhk8axqga";
+          installer = "WolframEngine_13.0.1_LINUX.sh";
+        }
+        {
+          version = "13.0.0";
+          lang = "en";
+          language = "English";
+          sha256 = "10cpwllz9plxz22iqdh6xgkxqphl9s9nq8ax16pafjll6j9kqy1q";
+          installer = "WolframEngine_13.0.0_LINUX.sh";
+        }
+      ]
+      (
+        {
+          version,
+          lang,
+          language,
+          sha256,
+          installer,
+        }:
+        {
+          inherit version lang;
+          name = "wolfram-engine-${version}" + lib.optionalString (lang != "en") "-${lang}";
+          src = requireFile {
+            name = installer;
+            message = ''
+              This nix expression requires that ${installer} is
+              already part of the store. Download the file from
+              https://www.wolfram.com/engine/ and add it to the nix store
+              with nix-store --add-fixed sha256 <FILE>.
+            '';
+            inherit sha256;
+          };
+        }
+      );
+  minVersion =
+    if majorVersion == null then
+      lib.elemAt (builtins.splitVersion (lib.elemAt allVersions 0).version) 0
+    else
+      majorVersion;
+  maxVersion = toString (1 + builtins.fromJSON minVersion);
+in
+lib.findFirst (
+  l: (l.lang == lang && l.version >= minVersion && l.version < maxVersion)
+) (throw "Version ${minVersion} in language ${lang} not supported") allVersions
diff --git a/pkgs/by-name/wo/wolfram-engine/package.nix b/pkgs/by-name/wo/wolfram-engine/package.nix
new file mode 100644
index 000000000000..0dcd79b98ea8
--- /dev/null
+++ b/pkgs/by-name/wo/wolfram-engine/package.nix
@@ -0,0 +1,168 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  requireFile,
+  alsa-lib,
+  dbus,
+  fontconfig,
+  freetype,
+  gcc,
+  glib,
+  installShellFiles,
+  libssh2,
+  ncurses,
+  opencv4,
+  openssl,
+  unixodbc,
+  xkeyboard_config,
+  libxtst,
+  libxrender,
+  libxrandr,
+  libxmu,
+  libxi,
+  libxfixes,
+  libxext,
+  libxcursor,
+  libx11,
+  libsm,
+  libice,
+  libxcb,
+  zlib,
+  libxml2,
+  libuuid,
+  lang ? "en",
+  libGL,
+  libGLU,
+  libsForQt5,
+}:
+
+let
+  l10n = import ./l10ns.nix {
+    lib = lib;
+    inherit requireFile lang;
+  };
+  dirName = "WolframEngine";
+in
+stdenv.mkDerivation rec {
+  pname = "wolfram-engine";
+
+  inherit (l10n) version src;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    installShellFiles
+    libsForQt5.wrapQtAppsHook
+  ];
+  dontWrapQtApps = true;
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    fontconfig
+    freetype
+    gcc.cc
+    gcc.libc
+    glib
+    libssh2
+    ncurses
+    opencv4
+    openssl
+    (lib.getLib stdenv.cc.cc)
+    unixodbc
+    xkeyboard_config
+    libxml2
+    libuuid
+    zlib
+    libGL
+    libGLU
+    libx11
+    libxext
+    libxtst
+    libxi
+    libxmu
+    libxrender
+    libxcb
+    libxcursor
+    libxfixes
+    libxrandr
+    libice
+    libsm
+  ];
+
+  # some bundled libs are found through LD_LIBRARY_PATH
+  autoPatchelfIgnoreMissingDeps = true;
+
+  ldpath =
+    lib.makeLibraryPath buildInputs
+    + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") (
+      ":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs
+    );
+
+  unpackPhase = ''
+    # find offset from file
+    offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
+    dd if="$src" ibs=$offset skip=1 | tar -xf -
+    cd Unix
+  '';
+
+  installPhase = ''
+    cd Installer
+    sed -i -e 's/^PATH=/# PATH=/' -e 's/=`id -[ug]`/=0/' MathInstaller
+
+    # Installer wants to write default config in HOME
+    export HOME=$(mktemp -d)
+
+    # Fix the installation script
+    patchShebangs MathInstaller
+    substituteInPlace MathInstaller \
+      --replace-fail '`hostname`' "" \
+      --replace-fail "chgrp" "# chgrp" \
+      --replace-fail "chown" ": # chown"
+
+    # Install the desktop items
+    export XDG_DATA_HOME="$out/share"
+
+    ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/${dirName} -silent
+
+    # Fix library paths
+    cd $out/libexec/${dirName}/Executables
+    for path in MathKernel math mcc wolfram; do
+      makeWrapper $out/libexec/${dirName}/Executables/$path $out/bin/$path --set LD_LIBRARY_PATH "${zlib}/lib:${lib.getLib stdenv.cc.cc}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}"
+    done
+
+    for path in WolframKernel wolframscript; do
+      makeWrapper $out/libexec/${dirName}/SystemFiles/Kernel/Binaries/Linux-x86-64/$path $out/bin/$path --set LD_LIBRARY_PATH "${zlib}/lib:${lib.getLib stdenv.cc.cc}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}"
+    done
+
+    wrapQtApp "$out/libexec/${dirName}/SystemFiles/FrontEnd/Binaries/Linux-x86-64/WolframPlayer" \
+      --set LD_LIBRARY_PATH "${zlib}/lib:${lib.getLib stdenv.cc.cc}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}" \
+      --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb"
+    if ! isELF "$out/libexec/${dirName}/SystemFiles/FrontEnd/Binaries/Linux-x86-64/WolframPlayer"; then
+      substituteInPlace $out/libexec/${dirName}/SystemFiles/FrontEnd/Binaries/Linux-x86-64/WolframPlayer \
+        --replace-fail "TopDirectory=" "TopDirectory=$out/libexec/${dirName} #";
+    fi
+
+    for path in WolframPlayer wolframplayer; do
+      makeWrapper $out/libexec/${dirName}/Executables/$path $out/bin/$path
+    done
+
+    # Install man pages
+    installManPage $out/libexec/${dirName}/SystemFiles/SystemDocumentation/Unix/*
+  '';
+
+  # This is primarily an IO bound build; there's little benefit to building remotely.
+  preferLocalBuild = true;
+
+  # Stripping causes the program to core dump.
+  dontStrip = true;
+
+  meta = {
+    description = "Wolfram Engine computational software system";
+    homepage = "https://www.wolfram.com/engine/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ fbeffa ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/development/libraries/libosmscout/default.nix b/pkgs/development/libraries/libosmscout/default.nix
deleted file mode 100644
index 7c850d962ff1..000000000000
--- a/pkgs/development/libraries/libosmscout/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  marisa,
-  qttools,
-  qtlocation,
-}:
-
-stdenv.mkDerivation {
-  pname = "libosmscout";
-  version = "2022.04.25";
-
-  src = fetchFromGitHub {
-    owner = "Framstag";
-    repo = "libosmscout";
-    rev = "4c3b28472864b8e9cdda80a05ec73ef22cb39323";
-    sha256 = "sha256-Qe5TkF4BwlsEI7emC0gdc7SmS4QrSGLiO0QdjuJA09g=";
-  };
-
-  patches = [
-    # Fix build with libxml v2.12
-    # FIXME: Remove at next package update
-    (fetchpatch {
-      name = "libxml-2.12-fix.patch";
-      url = "https://github.com/Framstag/libosmscout/commit/db7b307de1a1146a6868015a0adfc2e21b7d5e39.patch";
-      hash = "sha256-5NDamzb2K18sMVfREnUNksgD2NL7ELzLl83SlGIveO0=";
-    })
-  ];
-
-  cmakeFlags = [ "-DOSMSCOUT_BUILD_TESTS=OFF" ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    marisa
-    qttools
-    qtlocation
-  ];
-
-  meta = {
-    description = "Simple, high-level interfaces for offline location and POI lokup, rendering and routing functionalities based on OpenStreetMap (OSM) data";
-    homepage = "https://libosmscout.sourceforge.net/";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = [ lib.maintainers.Thra11 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/pdfhummus/default.nix b/pkgs/development/libraries/pdfhummus/default.nix
deleted file mode 100644
index e32984e33602..000000000000
--- a/pkgs/development/libraries/pdfhummus/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  zlib,
-  freetype,
-  libjpeg,
-  libtiff,
-  libpng,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pdfhummus";
-  version = "4.8.1";
-
-  src = fetchFromGitHub {
-    owner = "galkahana";
-    repo = "PDF-Writer";
-    rev = "v${version}";
-    hash = "sha256-uTy7XUUCje57pcwACNeeEMwdLCjsMMV5nSOmg9JpeRc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    qtbase
-  ];
-
-  propagatedBuildInputs = [
-    zlib
-    freetype
-    libjpeg
-    libtiff
-    libpng
-  ];
-
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    "-DUSE_BUNDLED=OFF"
-    # Use bundled LibAesgm
-    "-DUSE_UNBUNDLED_FALLBACK_BUNDLED=ON"
-  ];
-
-  meta = {
-    description = "Fast and Free C++ Library for Creating, Parsing an Manipulating PDF Files and Streams";
-    homepage = "https://www.pdfhummus.com";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ wineee ];
-  };
-}
diff --git a/pkgs/development/libraries/qdjango/default.nix b/pkgs/development/libraries/qdjango/default.nix
deleted file mode 100644
index d0f1a66b440a..000000000000
--- a/pkgs/development/libraries/qdjango/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  testers,
-  doxygen,
-  qmake,
-  qtbase,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qdjango";
-  version = "unstable-2018-03-07";
-
-  src = fetchFromGitHub {
-    owner = "jlaine";
-    repo = "qdjango";
-    rev = "bda4755ece9d173a67b880e498027fcdc51598a8";
-    hash = "sha256-5MfRfsIlv73VMvKMBCLviXFovyGH0On5ukLIEy7zwkk=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  postPatch = ''
-    # HTML docs depend on regular docs
-    substituteInPlace qdjango.pro \
-      --replace 'dist.depends = docs' 'htmldocs.depends = docs'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # tst_Auth:constIterator (tests/db/auth/tst_auth.cpp:624) fails on Darwin?
-    # QVERIFY(&*(it += 2) == 0) evals to false
-    substituteInPlace tests/db/db.pro \
-      --replace 'auth' ""
-  '';
-
-  qmakeFlags = [
-    # Uses Qt testing infrastructure via QMake CONFIG testcase,
-    # defaults to installing all testcase targets under Qt prefix
-    # https://github.com/qt/qtbase/blob/29400a683f96867133b28299c0d0bd6bcf40df35/mkspecs/features/testcase.prf#L110-L120
-    "CONFIG+=no_testcase_installs"
-
-    # Qmake-generated pkg-config files default to Qt prefix
-    "QMAKE_PKGCONFIG_PREFIX=${placeholder "out"}"
-  ];
-
-  nativeBuildInputs = [
-    doxygen
-    qmake
-  ];
-
-  dontWrapQtApps = true;
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  preCheck = ''
-    export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # at this point in the build, install_name for dylibs hasn't been patched yet so we need to set the library path.
-    # for some reason, this doesn't work when just exporting the needed paths even though the autogenerated wrappers
-    # should at most prepend paths? just patch them into the wrappers instead
-    substituteInPlace $(find tests -name target_wrapper.sh) \
-      --replace 'DYLD_LIBRARY_PATH=' "DYLD_LIBRARY_PATH=$PWD/src/db:$PWD/src/http:"
-  '';
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "Qt-based C++ web framework";
-    homepage = "https://github.com/jlaine/qdjango";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-    platforms = lib.platforms.all;
-    pkgConfigModules = [
-      "qdjango-db"
-      "qdjango-http"
-    ];
-  };
-})
diff --git a/pkgs/development/libraries/qmarkdowntextedit/default.nix b/pkgs/development/libraries/qmarkdowntextedit/default.nix
deleted file mode 100644
index ad75505c3642..000000000000
--- a/pkgs/development/libraries/qmarkdowntextedit/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-}:
-
-stdenv.mkDerivation {
-  pname = "qmarkdowntextedit";
-  version = "unstable-2023-04-02";
-
-  src = fetchFromGitHub {
-    owner = "pbek";
-    repo = "qmarkdowntextedit";
-    rev = "a23cc53e7e40e9dcfd0f815b2b3b6a5dc7304405";
-    hash = "sha256-EYBX2SJa8o4R/zEjSFbmFxhLI726WY21XmCkWIqPeFc=";
-  };
-
-  nativeBuildInputs = [ qmake ];
-
-  dontWrapQtApps = true;
-
-  qmakeFlags = [
-    "qmarkdowntextedit-lib.pro"
-    "PREFIX=${placeholder "out"}"
-    "LIBDIR=${placeholder "out"}/lib"
-  ];
-
-  meta = {
-    description = "C++ Qt QPlainTextEdit widget with markdown highlighting and some other goodies";
-    homepage = "https://github.com/pbek/qmarkdowntextedit";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ wineee ];
-  };
-}
diff --git a/pkgs/development/libraries/structuresynth/default.nix b/pkgs/development/libraries/structuresynth/default.nix
deleted file mode 100644
index 23b44fb28d19..000000000000
--- a/pkgs/development/libraries/structuresynth/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  qtbase,
-  wrapQtAppsHook,
-  libGL,
-  libGLU,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "structuresynth";
-  version = "1.5.1";
-
-  src = fetchFromGitHub {
-    owner = "alemuntoni";
-    repo = "structuresynth";
-    rev = finalAttrs.version;
-    hash = "sha256-uFz4WPwA586B/5p+DUJ/W8KzbHLBhLIwP6mySZJ1vPY=";
-  };
-
-  patches = [
-    # This PR in 2 commits allow packaging of this project as standalone.
-    # It was merged upstream, so those 2 patches can be removed on next release.
-    (fetchpatch {
-      name = "shared-lib.patch";
-      url = "https://github.com/alemuntoni/StructureSynth/pull/1/commits/fdb87c55a03c6a0faa4335de5d29f0fb547b6102.patch";
-      hash = "sha256-/66x8HGyNhGwoxsbV+QIRFYQNuFSHYXNYkJzAn4jyJI=";
-    })
-    (fetchpatch {
-      name = "install-project.patch";
-      url = "https://github.com/alemuntoni/StructureSynth/pull/1/commits/f96a90f6a4c60e9e0316edd20ea77674a2b764a7.patch";
-      hash = "sha256-cSZAL1N2/Gd0x+9UkTUQxqVlb2m2MM8AA1Zzlo6S35w=";
-    })
-  ];
-
-  outputs = [
-    "dev"
-    "out"
-  ];
-
-  buildInputs = [
-    libGL
-    libGLU
-    qtbase
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  meta = {
-    description = "Generate 3D structures by specifying a design grammar";
-    homepage = "https://github.com/alemuntoni/StructureSynth";
-    license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ nim65s ];
-  };
-})
diff --git a/pkgs/development/tools/ofono-phonesim/default.nix b/pkgs/development/tools/ofono-phonesim/default.nix
deleted file mode 100644
index 32a33f54b0ea..000000000000
--- a/pkgs/development/tools/ofono-phonesim/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  autoreconfHook,
-  pkg-config,
-  wrapQtAppsHook,
-  qtbase,
-}:
-
-stdenv.mkDerivation {
-  pname = "ofono-phonesim";
-  version = "unstable-2019-11-18";
-
-  src = fetchzip {
-    url = "https://git.kernel.org/pub/scm/network/ofono/phonesim.git/snapshot/phonesim-adf231a84cd3708b825dc82c56e841dd7e3b4541.tar.gz";
-    sha256 = "1840914sz46l8h2jwa0lymw6dvgj72wq9bhp3k4v4rk6masbf6hp";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-  ];
-
-  makeFlags = [
-    "MOC=${qtbase.dev}/bin/moc"
-    "UIC=${qtbase.dev}/bin/uic"
-  ];
-
-  meta = {
-    description = "Phone Simulator for modem testing";
-    mainProgram = "phonesim";
-    homepage = "https://01.org/ofono";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/tools/misc/radeon-profile/default.nix b/pkgs/tools/misc/radeon-profile/default.nix
deleted file mode 100644
index 5299fde25113..000000000000
--- a/pkgs/tools/misc/radeon-profile/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  wrapQtAppsHook,
-  qtbase,
-  qtcharts,
-  libxrandr,
-  libdrm,
-}:
-
-stdenv.mkDerivation rec {
-
-  pname = "radeon-profile";
-  version = "20200824";
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    qtcharts
-    libxrandr
-    libdrm
-  ];
-
-  src =
-    (fetchFromGitHub {
-      owner = "marazmista";
-      repo = "radeon-profile";
-      rev = version;
-      sha256 = "0z6a9w79s5wiy8cvwcdp5wmgf6702d0wzw95f6176yhp4cwy4cq2";
-    })
-    + "/radeon-profile";
-
-  preConfigure = ''
-    substituteInPlace radeon-profile.pro \
-      --replace "/usr/" "$out/"
-  '';
-
-  meta = {
-    description = "Application to read current clocks of AMD Radeon cards";
-    homepage = "https://github.com/marazmista/radeon-profile";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "radeon-profile";
-  };
-
-}
diff --git a/pkgs/tools/security/proxmark3/default.nix b/pkgs/tools/security/proxmark3/default.nix
deleted file mode 100644
index 2c0ac5017148..000000000000
--- a/pkgs/tools/security/proxmark3/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  gcc-arm-embedded,
-  readline,
-  bzip2,
-  openssl,
-  jansson,
-  gd,
-  whereami,
-  lua,
-  lz4,
-  udevCheckHook,
-  nix-update-script,
-  withGui ? true,
-  wrapQtAppsHook,
-  qtbase,
-  withPython ? true,
-  python3,
-  withBlueshark ? false,
-  bluez5,
-  withGeneric ? false,
-  withSmall ? false,
-  withoutFunctions ? [ ],
-  hardwarePlatform ? if withGeneric then "PM3GENERIC" else "PM3RDV4",
-  hardwarePlatformExtras ? lib.optionalString withBlueshark "BTADDON",
-  standalone ? "LF_SAMYRUN",
-}:
-assert withBlueshark -> stdenv.hostPlatform.isLinux;
-stdenv.mkDerivation (finalAttrs: {
-  pname = "proxmark3";
-  version = "4.21128";
-
-  src = fetchFromGitHub {
-    owner = "RfidResearchGroup";
-    repo = "proxmark3";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-KlSYbYEdLVsQCbRilqolGewH5ra9QXOHVgYk34aCous=";
-  };
-
-  postPatch = ''
-    # Remove hardcoded paths on Darwin
-    substituteInPlace Makefile.defs \
-      --replace-fail "/usr/bin/ar" "ar" \
-      --replace-fail "/usr/bin/ranlib" "ranlib"
-    # Replace hardcoded path to libwhereami
-    # Replace darwin sed syntax with gnused
-    substituteInPlace client/Makefile \
-      --replace-fail "/usr/include/whereami.h" "${whereami}/include/whereami.h" \
-      --replace-fail "sed -E -i '''" "sed -i"
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    gcc-arm-embedded
-    udevCheckHook
-  ]
-  ++ lib.optional withGui wrapQtAppsHook;
-  buildInputs = [
-    readline
-    bzip2
-    openssl
-    jansson
-    gd
-    lz4
-    whereami
-    lua
-  ]
-  ++ lib.optional withGui qtbase
-  ++ lib.optional withPython python3
-  ++ lib.optional withBlueshark bluez5;
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "UDEV_PREFIX=${placeholder "out"}/etc/udev/rules.d"
-    "PLATFORM=${hardwarePlatform}"
-    "PLATFORM_EXTRAS=${hardwarePlatformExtras}"
-    "STANDALONE=${standalone}"
-    "USE_BREW=0"
-  ]
-  ++ lib.optional withSmall "PLATFORM_SIZE=256"
-  ++ map (x: "SKIP_${x}=1") withoutFunctions;
-  enableParallelBuilding = true;
-
-  doInstallCheck = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Client for proxmark3, powerful general purpose RFID tool";
-    homepage = "https://github.com/RfidResearchGroup/proxmark3";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      nyanotech
-      emilytrau
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "pm3";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 237d9282846f..043a12e29b48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2783,8 +2783,6 @@ with pkgs;
     }
   );
 
-  mytetra = libsForQt5.callPackage ../applications/office/mytetra { };
-
   nerd-fonts = recurseIntoAttrs (callPackage ../data/fonts/nerd-fonts { });
 
   maple-mono = recurseIntoAttrs (callPackage ../data/fonts/maple-font { });
@@ -2874,8 +2872,6 @@ with pkgs;
 
   nwdiag = with python3Packages; toPythonApplication nwdiag;
 
-  ofono-phonesim = libsForQt5.callPackage ../development/tools/ofono-phonesim { };
-
   ola = callPackage ../applications/misc/ola {
     protobuf = protobuf_21;
   };
@@ -2886,8 +2882,6 @@ with pkgs;
 
   open-interpreter = with python3Packages; toPythonApplication open-interpreter;
 
-  openhantek6022 = libsForQt5.callPackage ../applications/science/electronics/openhantek6022 { };
-
   openmvs = callPackage ../applications/science/misc/openmvs {
     inherit (llvmPackages) openmp;
   };
@@ -3060,8 +3054,6 @@ with pkgs;
 
   po4a = perlPackages.Po4a;
 
-  proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix { };
-
   pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;
 
   pyinfra = with python3Packages; toPythonApplication pyinfra;
@@ -3084,14 +3076,8 @@ with pkgs;
 
   mpi = openmpi; # this attribute should used to build MPI applications
 
-  qlcplus = libsForQt5.callPackage ../applications/misc/qlcplus { };
-
-  qmarkdowntextedit = libsForQt5.callPackage ../development/libraries/qmarkdowntextedit { };
-
   quota = if stdenv.hostPlatform.isLinux then linuxquota else unixtools.quota;
 
-  radeon-profile = libsForQt5.callPackage ../tools/misc/radeon-profile { };
-
   rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
 
   rapidgzip = with python3Packages; toPythonApplication rapidgzip;
@@ -3200,8 +3186,6 @@ with pkgs;
 
   strip-nondeterminism = perlPackages.strip-nondeterminism;
 
-  subsurface = libsForQt5.callPackage ../applications/misc/subsurface { };
-
   sumorobot-manager =
     python3Packages.callPackage ../applications/science/robotics/sumorobot-manager
       { };
@@ -3248,8 +3232,6 @@ with pkgs;
     extraFonts = true;
   };
 
-  tiled = libsForQt5.callPackage ../applications/editors/tiled { };
-
   tinc = callPackage ../tools/networking/tinc { };
 
   tinc_pre = callPackage ../tools/networking/tinc/pre.nix { };
@@ -6557,8 +6539,6 @@ with pkgs;
 
   libmicrohttpd = libmicrohttpd_1_0;
 
-  libosmscout = libsForQt5.callPackage ../development/libraries/libosmscout { };
-
   libpeas = callPackage ../development/libraries/libpeas { };
   libpeas2 = callPackage ../development/libraries/libpeas/2.x.nix { };
 
@@ -6937,8 +6917,6 @@ with pkgs;
 
   pcre2 = callPackage ../development/libraries/pcre2 { };
 
-  pdfhummus = libsForQt5.callPackage ../development/libraries/pdfhummus { };
-
   inherit
     (callPackage ../development/libraries/physfs {
     })
@@ -7008,8 +6986,6 @@ with pkgs;
 
   pth = if stdenv.hostPlatform.isMusl then npth else gnupth;
 
-  qdjango = libsForQt5.callPackage ../development/libraries/qdjango { };
-
   quartoMinimal = quarto.override {
     rWrapper = null;
     python3 = null;
@@ -7234,8 +7210,6 @@ with pkgs;
 
   streamlink-twitch-gui-bin = callPackage ../applications/video/streamlink-twitch-gui/bin.nix { };
 
-  structuresynth = libsForQt5.callPackage ../development/libraries/structuresynth { };
-
   szurubooru = callPackage ../servers/web-apps/szurubooru { };
 
   tclap = tclap_1_2;
@@ -7909,8 +7883,6 @@ with pkgs;
     ];
   };
 
-  mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
-
   moodle = callPackage ../servers/web-apps/moodle { };
 
   moodle-utils = callPackage ../servers/web-apps/moodle/moodle-utils.nix { };
@@ -8868,8 +8840,6 @@ with pkgs;
 
   activitywatch = callPackage ../applications/office/activitywatch/wrapper.nix { };
 
-  masterpdfeditor4 = libsForQt5.callPackage ../applications/misc/masterpdfeditor4 { };
-
   inherit
     ({
       pdfstudio2021 = callPackage ../applications/misc/pdfstudio { year = "2021"; };
@@ -9304,12 +9274,8 @@ with pkgs;
 
   m32edit = callPackage ../applications/audio/midas/m32edit.nix { };
 
-  manuskript = libsForQt5.callPackage ../applications/editors/manuskript { };
-
   minari = python3Packages.toPythonApplication python3Packages.minari;
 
-  molsketch = libsForQt5.callPackage ../applications/editors/molsketch { };
-
   graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
   graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
@@ -9607,8 +9573,6 @@ with pkgs;
     lua = lua5;
   };
 
-  moolticute = libsForQt5.callPackage ../applications/misc/moolticute { };
-
   mopidyPackages = recurseIntoAttrs (
     callPackages ../applications/audio/mopidy {
       python = python3;
@@ -9834,8 +9798,6 @@ with pkgs;
 
   qbittorrent-enhanced-nox = qbittorrent-enhanced.override { guiSupport = false; };
 
-  qelectrotech = libsForQt5.callPackage ../applications/misc/qelectrotech { };
-
   qemu-python-utils = python3Packages.toPythonApplication (
     python3Packages.qemu.override {
       fuseSupport = true;
@@ -9854,8 +9816,6 @@ with pkgs;
 
   wrapQemuBinfmtP = callPackage ../by-name/qe/qemu/binfmt-p-wrapper.nix { };
 
-  qmediathekview = libsForQt5.callPackage ../applications/video/qmediathekview { };
-
   qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
   qmplay2-qt6 = qmplay2.override { qtVersion = "6"; };
 
@@ -11061,8 +11021,6 @@ with pkgs;
 
   trilinos-mpi = trilinos.override { withMPI = true; };
 
-  wolfram-engine = libsForQt5.callPackage ../applications/science/math/wolfram-engine { };
-
   wolfram-for-jupyter-kernel = callPackage ../applications/editors/jupyter-kernels/wolfram { };
 
   ### SCIENCE/MOLECULAR-DYNAMICS
@@ -11329,8 +11287,6 @@ with pkgs;
     python3 = python312; # fails to build otherwise
   };
 
-  vite = libsForQt5.callPackage ../applications/science/misc/vite { };
-
   ### SCIENCE / PHYSICS
 
   hepmc3 = callPackage ../development/libraries/physics/hepmc3 {
