From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deluge{,d}: migrate to by-name
Date: Thu, 11 Jun 2026 15:42:22 +0000
Message-ID: <530768.patch.f5ca6a2c32bc@nixpkgs.nixlore.dev>
In-Reply-To: <530768@nixpkgs.nixlore.dev>
References: <530768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530768/commits/f5ca6a2c32bcd304baa1b994648912d10681b230
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../networking/p2p/deluge/default.nix         | 133 ------------------
 pkgs/by-name/de/deluge-gtk/package.nix        |  97 +++++++++++++
 pkgs/by-name/de/deluged/package.nix           |  88 ++++++++++++
 pkgs/top-level/all-packages.nix               |   6 +-
 4 files changed, 186 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/deluge/default.nix
 create mode 100644 pkgs/by-name/de/deluge-gtk/package.nix
 create mode 100644 pkgs/by-name/de/deluged/package.nix

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
deleted file mode 100644
index 471b1ed8f77a..000000000000
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ /dev/null
@@ -1,133 +0,0 @@
-{
-  lib,
-  fetchurl,
-  intltool,
-  libtorrent-rasterbar,
-  python3Packages,
-  gtk3,
-  libappindicator-gtk3,
-  glib,
-  gobject-introspection,
-  librsvg,
-  wrapGAppsHook3,
-  nixosTests,
-}:
-
-let
-  inherit (lib) optionals;
-
-  pypkgs = python3Packages;
-
-  generic =
-    { pname, withGUI }:
-    pypkgs.buildPythonPackage (finalAttrs: {
-      inherit pname;
-      version = "2.2.0";
-      format = "setuptools";
-
-      strictDeps = true;
-      __structuredAttrs = true;
-
-      src = fetchurl {
-        url = "http://download.deluge-torrent.org/source/${lib.versions.majorMinor finalAttrs.version}/deluge-${finalAttrs.version}.tar.xz";
-        hash = "sha256-ubonK1ukKq8caU5sKWKKuBbMGnAKN7rAiqy1JXFgas0=";
-      };
-
-      propagatedBuildInputs =
-        with pypkgs;
-        [
-          twisted
-          mako
-          chardet
-          pyxdg
-          pyopenssl
-          service-identity
-          libtorrent-rasterbar.dev
-          libtorrent-rasterbar.python
-          # pkg_resources was removed in setuptools>=82; deluge 2.2.0 still uses it
-          # standard-pkg-resources is an independent PyPI redistribution providing it
-          # TODO: remove once deluge migrates off pkg_resources
-          standard-pkg-resources
-          setproctitle
-          pillow
-          rencode
-          six
-          zope-interface
-          dbus-python
-        ]
-        ++ optionals withGUI [
-          pycairo
-          librsvg
-          gtk3
-          gobject-introspection
-          pygobject3
-          libappindicator-gtk3
-        ];
-
-      nativeBuildInputs = [
-        intltool
-        glib
-      ]
-      ++ optionals withGUI [
-        gobject-introspection
-        wrapGAppsHook3
-      ];
-
-      nativeCheckInputs = with pypkgs; [
-        pytestCheckHook
-        pytest-twisted
-        pytest-cov-stub
-        mock
-        mccabe
-        pylint
-      ];
-
-      doCheck = false; # tests are not working at all
-
-      postInstall = ''
-        install -Dm444 -t $out/lib/systemd/system packaging/systemd/*.service
-      ''
-      + (
-        if withGUI then
-          ''
-            mkdir -p $out/share
-            cp -R deluge/ui/data/{icons,pixmaps} $out/share/
-            install -Dm444 -t $out/share/applications deluge/ui/data/share/applications/deluge.desktop
-          ''
-        else
-          ''
-            rm -r $out/bin/deluge-gtk
-            rm -r $out/${python3Packages.python.sitePackages}/deluge/ui/gtk3
-            rm -r $out/share/{icons,man/man1/deluge-gtk*,pixmaps}
-          ''
-      );
-
-      postFixup = ''
-        for f in $out/lib/systemd/system/*; do
-          substituteInPlace $f --replace /usr/bin $out/bin
-        done
-      '';
-
-      passthru.tests = { inherit (nixosTests) deluge; };
-
-      meta = {
-        description = "Torrent client";
-        homepage = "https://deluge-torrent.org";
-        license = lib.licenses.gpl3Plus;
-        maintainers = with lib.maintainers; [ a-peirogon ];
-        platforms = lib.platforms.all;
-      };
-    });
-
-in
-rec {
-  deluge-gtk = generic {
-    pname = "deluge-gtk";
-    withGUI = true;
-  };
-  deluged = generic {
-    pname = "deluged";
-    withGUI = false;
-  };
-  deluge = deluge-gtk;
-}
diff --git a/pkgs/by-name/de/deluge-gtk/package.nix b/pkgs/by-name/de/deluge-gtk/package.nix
new file mode 100644
index 000000000000..f0fa9c62e614
--- /dev/null
+++ b/pkgs/by-name/de/deluge-gtk/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  fetchurl,
+  intltool,
+  libtorrent-rasterbar,
+  python3Packages,
+  gtk3,
+  glib,
+  gobject-introspection,
+  librsvg,
+  wrapGAppsHook3,
+  nixosTests,
+}:
+
+let
+  inherit (lib) optionals;
+
+  pypkgs = python3Packages;
+in
+
+pypkgs.buildPythonPackage (finalAttrs: {
+  pname = "deluge-gtk";
+  version = "2.2.0";
+  format = "setuptools";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "http://download.deluge-torrent.org/source/${lib.versions.majorMinor finalAttrs.version}/deluge-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ubonK1ukKq8caU5sKWKKuBbMGnAKN7rAiqy1JXFgas0=";
+  };
+
+  propagatedBuildInputs = with pypkgs; [
+    twisted
+    mako
+    chardet
+    pyxdg
+    pyopenssl
+    service-identity
+    libtorrent-rasterbar.dev
+    libtorrent-rasterbar.python
+    setuptools
+    setproctitle
+    pillow
+    rencode
+    six
+    zope-interface
+    dbus-python
+    pycairo
+    librsvg
+    gtk3
+    gobject-introspection
+    pygobject3
+  ];
+
+  nativeBuildInputs = [
+    intltool
+    glib
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  nativeCheckInputs = with pypkgs; [
+    pytestCheckHook
+    pytest-twisted
+    pytest-cov-stub
+    mock
+    mccabe
+    pylint
+  ];
+
+  doCheck = false; # tests are not working at all
+
+  postInstall = ''
+    install -Dm444 -t $out/lib/systemd/system packaging/systemd/*.service
+    mkdir -p $out/share
+    cp -R deluge/ui/data/{icons,pixmaps} $out/share/
+    install -Dm444 -t $out/share/applications deluge/ui/data/share/applications/deluge.desktop
+  '';
+
+  postFixup = ''
+    for f in $out/lib/systemd/system/*; do
+      substituteInPlace $f --replace /usr/bin $out/bin
+    done
+  '';
+
+  passthru.tests = { inherit (nixosTests) deluge; };
+
+  meta = {
+    description = "Torrent client";
+    homepage = "https://deluge-torrent.org";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ a-peirogon ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/de/deluged/package.nix b/pkgs/by-name/de/deluged/package.nix
new file mode 100644
index 000000000000..bb1ce66446b3
--- /dev/null
+++ b/pkgs/by-name/de/deluged/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  fetchurl,
+  intltool,
+  libtorrent-rasterbar,
+  python3Packages,
+  glib,
+  gobject-introspection,
+  librsvg,
+  nixosTests,
+}:
+
+let
+  pypkgs = python3Packages;
+in
+
+pypkgs.buildPythonPackage (finalAttrs: {
+  pname = "deluged";
+  version = "2.2.0";
+  format = "setuptools";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "http://download.deluge-torrent.org/source/${lib.versions.majorMinor finalAttrs.version}/deluge-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ubonK1ukKq8caU5sKWKKuBbMGnAKN7rAiqy1JXFgas0=";
+  };
+
+  propagatedBuildInputs = with pypkgs; [
+    twisted
+    mako
+    chardet
+    pyxdg
+    pyopenssl
+    service-identity
+    libtorrent-rasterbar.dev
+    libtorrent-rasterbar.python
+    setuptools
+    setproctitle
+    pillow
+    rencode
+    six
+    zope-interface
+    dbus-python
+    pycairo
+    librsvg
+  ];
+
+  nativeBuildInputs = [
+    intltool
+    glib
+  ];
+
+  nativeCheckInputs = with pypkgs; [
+    pytestCheckHook
+    pytest-twisted
+    pytest-cov-stub
+    mock
+    mccabe
+    pylint
+  ];
+
+  doCheck = false; # tests are not working at all
+
+  postInstall = ''
+    install -Dm444 -t $out/lib/systemd/system packaging/systemd/*.service
+    rm -rf $out/bin/deluge-gtk
+    rm -rf $out/${python3Packages.python.sitePackages}/deluge/ui/gtk3
+    rm -rf $out/share/icons $out/share/pixmaps $out/share/man/man1/deluge-gtk*
+  '';
+
+  postFixup = ''
+    for f in $out/lib/systemd/system/*; do
+      substituteInPlace $f --replace /usr/bin $out/bin
+    done
+  '';
+
+  passthru.tests = { inherit (nixosTests) deluge; };
+
+  meta = {
+    description = "Torrent client";
+    homepage = "https://deluge-torrent.org";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ a-peirogon ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97c27a7fd487..47e34ee7c1c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1915,11 +1915,7 @@ with pkgs;
 
   dconf2nix = callPackage ../development/tools/haskell/dconf2nix { };
 
-  inherit (callPackages ../applications/networking/p2p/deluge { })
-    deluge-gtk
-    deluged
-    deluge
-    ;
+  deluge = deluge-gtk;
 
   deluge-2_x = deluge;
 
