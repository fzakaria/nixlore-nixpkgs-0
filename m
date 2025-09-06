From: "Mihai Fufezan" <fufexan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] howdy: init at 3.0.0
Date: Sat, 06 Sep 2025 09:14:46 +0000
Message-ID: <440630.patch.444bf0e3a216@nixpkgs.nixlore.dev>
In-Reply-To: <440630@nixpkgs.nixlore.dev>
References: <440630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440630/commits/444bf0e3a2168f801fd73c16fb85da658930af37
X-GitHub-Login: Boom-Hacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ho/howdy/dont-install-config.patch        |  16 ++
 pkgs/by-name/ho/howdy/fix-gtk-py-path.patch   |  14 ++
 pkgs/by-name/ho/howdy/package.nix             | 155 ++++++++++++++++++
 3 files changed, 185 insertions(+)
 create mode 100644 pkgs/by-name/ho/howdy/dont-install-config.patch
 create mode 100644 pkgs/by-name/ho/howdy/fix-gtk-py-path.patch
 create mode 100644 pkgs/by-name/ho/howdy/package.nix

diff --git a/pkgs/by-name/ho/howdy/dont-install-config.patch b/pkgs/by-name/ho/howdy/dont-install-config.patch
new file mode 100644
index 000000000000..15932cca38f5
--- /dev/null
+++ b/pkgs/by-name/ho/howdy/dont-install-config.patch
@@ -0,0 +1,16 @@
+diff --git a/howdy/src/meson.build b/howdy/src/meson.build
+index 6533951..ef60e0a 100644
+--- a/howdy/src/meson.build
++++ b/howdy/src/meson.build
+@@ -101,11 +101,6 @@ install_data(
+     rename: 'howdy',
+ )
+ 
+-fs = import('fs')
+-if not fs.exists(config_path)
+-    install_data('config.ini', install_dir: confdir, install_mode: 'rwxr--r--', install_tag: 'config')
+-endif
+-
+ install_data('dlib-data/install.sh', 'dlib-data/Readme.md', install_dir: dlibdatadir, install_mode: 'rwxr--r--')
+ 
+ install_man('../howdy.1')
diff --git a/pkgs/by-name/ho/howdy/fix-gtk-py-path.patch b/pkgs/by-name/ho/howdy/fix-gtk-py-path.patch
new file mode 100644
index 000000000000..f3ead460498e
--- /dev/null
+++ b/pkgs/by-name/ho/howdy/fix-gtk-py-path.patch
@@ -0,0 +1,14 @@
+diff --git a/howdy-gtk/meson.build b/howdy-gtk/meson.build
+--- a/howdy-gtk/meson.build
++++ a/howdy-gtk/meson.build
+@@ -24,9 +24,7 @@
+     'src/window.py'
+ )
+
+-py = import('python').find_installation(
+-    # modules: ['gi', 'elevate']
+-)
++py = import('python').find_installation(paths_dict.get('python_path'))
+ py.dependency()
+
+ if get_option('install_in_site_packages')
diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
new file mode 100644
index 000000000000..314ccfafba6e
--- /dev/null
+++ b/pkgs/by-name/ho/howdy/package.nix
@@ -0,0 +1,155 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  bzip2,
+  gobject-introspection,
+  imagemagick,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  makeDesktopItem,
+  makeWrapper,
+  fmt,
+  gettext,
+  gtk3,
+  inih,
+  libevdev,
+  pam,
+  python3,
+  writeShellScriptBin,
+}:
+
+let
+  inherit (lib.attrsets) mapAttrsToList;
+  inherit (lib.lists) concatLists;
+  inherit (lib.strings) concatStrings mesonBool mesonOption;
+
+  data =
+    let
+      baseurl = "https://github.com/davisking/dlib-models/raw/daf943f7819a3dda8aec4276754ef918dc26491f";
+    in
+    {
+      "dlib_face_recognition_resnet_model_v1.dat" = fetchurl {
+        url = "${baseurl}/dlib_face_recognition_resnet_model_v1.dat.bz2";
+        hash = "sha256-q7H2EEHkNEZYVc6Bwr1UboMNKLy+2NJ/++W7QIsRVTo=";
+      };
+      "mmod_human_face_detector.dat" = fetchurl {
+        url = "${baseurl}/mmod_human_face_detector.dat.bz2";
+        hash = "sha256-256eQPCSwRjV6z5kOTWyFoOBcHk1WVFVQcVqK1DZ/IQ=";
+      };
+      "shape_predictor_5_face_landmarks.dat" = fetchurl {
+        url = "${baseurl}/shape_predictor_5_face_landmarks.dat.bz2";
+        hash = "sha256-bnh7vr9cnv23k/bNHwIyMMRBMwZgXyTymfEoaflapHI=";
+      };
+    };
+
+  # wrap howdy and howdy-gtk
+  py = python3.withPackages (p: [
+    p.dlib
+    p.elevate
+    p.face-recognition.override
+    p.keyboard
+    (p.opencv4.override { enableGtk3 = true; })
+    p.pycairo
+    p.pygobject3
+  ]);
+
+  wrappedPy = writeShellScriptBin "python-howdy-wrapper" ''
+    export OMP_NUM_THREADS=1
+    exec ${py.interpreter} "$@"
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "howdy";
+    exec = "howdy-gtk";
+    icon = "howdy";
+    comment = "Howdy facial authentication";
+    desktopName = "Howdy";
+    genericName = "Facial authentication";
+    categories = [
+      "System"
+      "Security"
+    ];
+  };
+in
+stdenv.mkDerivation {
+  pname = "howdy";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "boltgolt";
+    repo = "howdy";
+    rev = "d3ab99382f88f043d15f15c1450ab69433892a1c";
+    hash = "sha256-Xd/uScMnX1GMwLD5GYSbE2CwEtzrhwHocsv0ESKV8IM=";
+  };
+
+  patches = [
+    # Don't install the config file. We handle it in the module.
+    ./dont-install-config.patch
+
+    # Fix python path for howdy-gtk
+    ./fix-gtk-py-path.patch
+  ];
+
+  mesonFlags = concatLists [
+    (mapAttrsToList mesonOption {
+      config_dir = "/etc/howdy";
+      python_path = "${wrappedPy}/bin/python-howdy-wrapper";
+      user_models_dir = "/var/lib/howdy/models";
+    })
+    (mapAttrsToList mesonBool {
+      with_polkit = true;
+    })
+  ];
+
+  nativeBuildInputs = [
+    bzip2
+    gobject-introspection
+    imagemagick
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+    makeWrapper
+  ];
+
+  buildInputs = [
+    fmt
+    gettext
+    gtk3
+    inih
+    libevdev
+    pam
+    py
+  ];
+
+  postInstall = ''
+    # install dlib data
+    rm -rf $out/share/dlib-data/*
+    ${concatStrings (
+      mapAttrsToList (n: v: ''
+        bzip2 -dc ${v} > $out/share/dlib-data/${n}
+      '') data
+    )}
+
+    mkdir -p $out/share/applications
+    cp "${desktopItem}"/share/applications/* "$out/share/applications/"
+
+    for size in 16 24 32 48 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      magick -background none "$out/share/howdy-gtk/logo.png" -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/howdy.png
+    done
+  '';
+
+  meta = {
+    description = "Windows Hello™ style facial authentication for Linux";
+    homepage = "https://github.com/boltgolt/howdy";
+    license = lib.licenses.mit;
+    mainProgram = "howdy";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ fufexan ];
+  };
+}
