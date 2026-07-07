From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] system-config-printer: migrate to by-name
Date: Tue, 07 Jul 2026 22:29:33 +0000
Message-ID: <539397.patch.a8503d0b1c4a@nixpkgs.nixlore.dev>
In-Reply-To: <539397@nixpkgs.nixlore.dev>
References: <539397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539397/commits/a8503d0b1c4a6dba5f51dc94abc743c2b91a5a59
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../detect_serverbindir.patch                 |  17 ++
 .../system-config-printer/gettext-0.25.patch  |  24 +++
 .../sy/system-config-printer/package.nix      | 155 ++++++++++++++++++
 .../sy/system-config-printer/pep517.patch     |  16 ++
 .../misc/system-config-printer/default.nix    | 155 ------------------
 .../detect_serverbindir.patch                 |  17 --
 .../system-config-printer/gettext-0.25.patch  |  24 ---
 .../misc/system-config-printer/pep517.patch   |  16 --
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 212 insertions(+), 214 deletions(-)
 create mode 100644 pkgs/by-name/sy/system-config-printer/detect_serverbindir.patch
 create mode 100644 pkgs/by-name/sy/system-config-printer/gettext-0.25.patch
 create mode 100644 pkgs/by-name/sy/system-config-printer/package.nix
 create mode 100644 pkgs/by-name/sy/system-config-printer/pep517.patch
 delete mode 100644 pkgs/tools/misc/system-config-printer/default.nix
 delete mode 100644 pkgs/tools/misc/system-config-printer/detect_serverbindir.patch
 delete mode 100644 pkgs/tools/misc/system-config-printer/gettext-0.25.patch
 delete mode 100644 pkgs/tools/misc/system-config-printer/pep517.patch

diff --git a/pkgs/by-name/sy/system-config-printer/detect_serverbindir.patch b/pkgs/by-name/sy/system-config-printer/detect_serverbindir.patch
new file mode 100644
index 000000000000..2cd3058f2330
--- /dev/null
+++ b/pkgs/by-name/sy/system-config-printer/detect_serverbindir.patch
@@ -0,0 +1,17 @@
+diff --git a/cupshelpers/config.py.in b/cupshelpers/config.py.in
+index 55abbfc..1244327 100644
+--- a/cupshelpers/config.py.in
++++ b/cupshelpers/config.py.in
+@@ -22,3 +22,12 @@
+ prefix="@prefix@"
+ sysconfdir="@sysconfdir@"
+ cupsserverbindir="@cupsserverbindir@"
++
++try:
++    with open("/etc/cups/cups-files.conf") as config:
++        for cfgline in config:
++            args = cfgline.split(" ")
++            if len(args) == 2 and args[0] == "ServerBin":
++                cupsserverbindir = args[1].strip()
++except OSError:
++    pass
diff --git a/pkgs/by-name/sy/system-config-printer/gettext-0.25.patch b/pkgs/by-name/sy/system-config-printer/gettext-0.25.patch
new file mode 100644
index 000000000000..b87dd397ee4c
--- /dev/null
+++ b/pkgs/by-name/sy/system-config-printer/gettext-0.25.patch
@@ -0,0 +1,24 @@
+diff --git a/Makefile.am b/Makefile.am
+index 9993ca0d..678fa629 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -1,5 +1,7 @@
+ SUBDIRS=. po
+ 
++ACLOCAL_AMFLAGS = -I m4
++
+ EXPORT_MODULES=					\
+ 	cupshelpers/__init__.py			\
+ 	cupshelpers/cupshelpers.py		\
+diff --git a/configure.ac b/configure.ac
+index 9398fd3e..3b6d8e0e 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -2,7 +2,6 @@ AC_INIT(system-config-printer, 1.5.18)
+ AC_CONFIG_SRCDIR(system-config-printer.py)
+ AM_INIT_AUTOMAKE([dist-xz dist-bzip2 subdir-objects 1.6])
+ AM_GNU_GETTEXT_VERSION(0.20)
+-AX_REQUIRE_DEFINED([AM_GNU_GETTEXT])
+ AM_GNU_GETTEXT([external])
+ AM_PATH_PYTHON([3])
+ PACKAGE="AC_PACKAGE_NAME"
diff --git a/pkgs/by-name/sy/system-config-printer/package.nix b/pkgs/by-name/sy/system-config-printer/package.nix
new file mode 100644
index 000000000000..529ee7f68aaf
--- /dev/null
+++ b/pkgs/by-name/sy/system-config-printer/package.nix
@@ -0,0 +1,155 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  udev,
+  pkg-config,
+  glib,
+  xmlto,
+  wrapGAppsHook3,
+  docbook_xml_dtd_412,
+  docbook_xsl,
+  libxml2Python,
+  desktop-file-utils,
+  libusb1,
+  cups,
+  gdk-pixbuf,
+  pango,
+  atk,
+  libnotify,
+  gobject-introspection,
+  libsecret,
+  packagekit,
+  libcupsfilters,
+  gettext,
+  libtool,
+  autoconf-archive,
+  python3Packages,
+  autoreconfHook,
+  bash,
+  fetchpatch,
+}:
+
+let
+  libxml2 = libxml2Python;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "system-config-printer";
+  version = "1.5.18";
+
+  src = fetchFromGitHub {
+    owner = "openPrinting";
+    repo = "system-config-printer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l3HEnYycP56vZWREWkAyHmcFgtu09dy4Ds65u7eqNZk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  prePatch = ''
+    # for automake
+    touch README ChangeLog
+    # for tests
+    substituteInPlace Makefile.am --replace /bin/bash ${bash}/bin/bash
+  '';
+
+  patches = [
+    ./detect_serverbindir.patch
+    # fix typeerror, remove on next release
+    (fetchpatch {
+      url = "https://github.com/OpenPrinting/system-config-printer/commit/399b3334d6519639cfe7f1c0457e2475b8ee5230.patch";
+      hash = "sha256-JCdGmZk2vRn3X1BDxOJaY3Aw8dr0ODVzi0oY20ZWfRs=";
+      excludes = [ "NEWS" ];
+    })
+
+    # switch to pep517 build tools
+    ./pep517.patch
+
+    # FIXME: remove when gettext is fixed
+    ./gettext-0.25.patch
+  ];
+
+  buildInputs = [
+    glib
+    udev
+    libusb1
+    cups
+    python3Packages.python
+    libnotify
+    gdk-pixbuf
+    pango
+    atk
+    packagekit
+    libsecret
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    libtool
+    autoconf-archive
+    xmlto
+    libxml2
+    docbook_xml_dtd_412
+    docbook_xsl
+    desktop-file-utils
+    python3Packages.wrapPython
+    python3Packages.build
+    python3Packages.installer
+    python3Packages.setuptools
+    python3Packages.wheel
+    wrapGAppsHook3
+    autoreconfHook
+    gobject-introspection
+  ];
+
+  pythonPath =
+    with python3Packages;
+    requiredPythonModules [
+      pycups
+      pycurl
+      dbus-python
+      pygobject3
+      pycairo
+      pysmbc
+    ];
+
+  configureFlags = [
+    "--with-udev-rules"
+    "--with-udevdir=${placeholder "out"}/etc/udev"
+    "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
+  ];
+
+  stripDebugList = [
+    "bin"
+    "lib"
+    "etc/udev"
+  ];
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  postInstall = ''
+    buildPythonPath "$out ''${pythonPath[*]}"
+    gappsWrapperArgs+=(
+      --prefix PATH : "$program_PATH"
+      --set CUPS_DATADIR "${libcupsfilters}/share/cups"
+    )
+
+    find $out/share/system-config-printer -name \*.py -type f -perm -0100 -print0 | while read -d "" f; do
+      patchPythonScript "$f"
+    done
+    patchPythonScript $out/etc/udev/udev-add-printer
+
+    substituteInPlace $out/etc/udev/rules.d/70-printers.rules \
+      --replace "udev-configure-printer" "$out/etc/udev/udev-configure-printer"
+  '';
+
+  meta = {
+    homepage = "https://github.com/openprinting/system-config-printer";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+  };
+})
diff --git a/pkgs/by-name/sy/system-config-printer/pep517.patch b/pkgs/by-name/sy/system-config-printer/pep517.patch
new file mode 100644
index 000000000000..1b02a548564f
--- /dev/null
+++ b/pkgs/by-name/sy/system-config-printer/pep517.patch
@@ -0,0 +1,16 @@
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -59,11 +59,11 @@ dbus/org.fedoraproject.Config.Printing.service: dbus/org.fedoraproject.Config.Pr
+ 
+ # Use distutils to build the module.
+ all-local: .stamp-distutils-in-builddir config.py cupshelpers/config.py
+-	$(PYTHON) setup.py build
++	$(PYTHON) -m build --no-isolation --outdir dist/ --wheel
+ 
+ # Use distutils to install the module.
+ install-exec-local: .stamp-distutils-in-builddir
+-	$(PYTHON) setup.py install --prefix=$(DESTDIR)$(prefix)
++	$(PYTHON) -m installer --prefix=$(prefix) dist/*.whl
+ 
+ # Uninstall the module, crossing our fingers that we know enough
+ # about how distutils works to do this.  Unfortunately, distutils
diff --git a/pkgs/tools/misc/system-config-printer/default.nix b/pkgs/tools/misc/system-config-printer/default.nix
deleted file mode 100644
index 529ee7f68aaf..000000000000
--- a/pkgs/tools/misc/system-config-printer/default.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  udev,
-  pkg-config,
-  glib,
-  xmlto,
-  wrapGAppsHook3,
-  docbook_xml_dtd_412,
-  docbook_xsl,
-  libxml2Python,
-  desktop-file-utils,
-  libusb1,
-  cups,
-  gdk-pixbuf,
-  pango,
-  atk,
-  libnotify,
-  gobject-introspection,
-  libsecret,
-  packagekit,
-  libcupsfilters,
-  gettext,
-  libtool,
-  autoconf-archive,
-  python3Packages,
-  autoreconfHook,
-  bash,
-  fetchpatch,
-}:
-
-let
-  libxml2 = libxml2Python;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "system-config-printer";
-  version = "1.5.18";
-
-  src = fetchFromGitHub {
-    owner = "openPrinting";
-    repo = "system-config-printer";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-l3HEnYycP56vZWREWkAyHmcFgtu09dy4Ds65u7eqNZk=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  prePatch = ''
-    # for automake
-    touch README ChangeLog
-    # for tests
-    substituteInPlace Makefile.am --replace /bin/bash ${bash}/bin/bash
-  '';
-
-  patches = [
-    ./detect_serverbindir.patch
-    # fix typeerror, remove on next release
-    (fetchpatch {
-      url = "https://github.com/OpenPrinting/system-config-printer/commit/399b3334d6519639cfe7f1c0457e2475b8ee5230.patch";
-      hash = "sha256-JCdGmZk2vRn3X1BDxOJaY3Aw8dr0ODVzi0oY20ZWfRs=";
-      excludes = [ "NEWS" ];
-    })
-
-    # switch to pep517 build tools
-    ./pep517.patch
-
-    # FIXME: remove when gettext is fixed
-    ./gettext-0.25.patch
-  ];
-
-  buildInputs = [
-    glib
-    udev
-    libusb1
-    cups
-    python3Packages.python
-    libnotify
-    gdk-pixbuf
-    pango
-    atk
-    packagekit
-    libsecret
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    libtool
-    autoconf-archive
-    xmlto
-    libxml2
-    docbook_xml_dtd_412
-    docbook_xsl
-    desktop-file-utils
-    python3Packages.wrapPython
-    python3Packages.build
-    python3Packages.installer
-    python3Packages.setuptools
-    python3Packages.wheel
-    wrapGAppsHook3
-    autoreconfHook
-    gobject-introspection
-  ];
-
-  pythonPath =
-    with python3Packages;
-    requiredPythonModules [
-      pycups
-      pycurl
-      dbus-python
-      pygobject3
-      pycairo
-      pysmbc
-    ];
-
-  configureFlags = [
-    "--with-udev-rules"
-    "--with-udevdir=${placeholder "out"}/etc/udev"
-    "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
-  ];
-
-  stripDebugList = [
-    "bin"
-    "lib"
-    "etc/udev"
-  ];
-
-  doCheck = true;
-  doInstallCheck = true;
-
-  postInstall = ''
-    buildPythonPath "$out ''${pythonPath[*]}"
-    gappsWrapperArgs+=(
-      --prefix PATH : "$program_PATH"
-      --set CUPS_DATADIR "${libcupsfilters}/share/cups"
-    )
-
-    find $out/share/system-config-printer -name \*.py -type f -perm -0100 -print0 | while read -d "" f; do
-      patchPythonScript "$f"
-    done
-    patchPythonScript $out/etc/udev/udev-add-printer
-
-    substituteInPlace $out/etc/udev/rules.d/70-printers.rules \
-      --replace "udev-configure-printer" "$out/etc/udev/udev-configure-printer"
-  '';
-
-  meta = {
-    homepage = "https://github.com/openprinting/system-config-printer";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-  };
-})
diff --git a/pkgs/tools/misc/system-config-printer/detect_serverbindir.patch b/pkgs/tools/misc/system-config-printer/detect_serverbindir.patch
deleted file mode 100644
index 2cd3058f2330..000000000000
--- a/pkgs/tools/misc/system-config-printer/detect_serverbindir.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/cupshelpers/config.py.in b/cupshelpers/config.py.in
-index 55abbfc..1244327 100644
---- a/cupshelpers/config.py.in
-+++ b/cupshelpers/config.py.in
-@@ -22,3 +22,12 @@
- prefix="@prefix@"
- sysconfdir="@sysconfdir@"
- cupsserverbindir="@cupsserverbindir@"
-+
-+try:
-+    with open("/etc/cups/cups-files.conf") as config:
-+        for cfgline in config:
-+            args = cfgline.split(" ")
-+            if len(args) == 2 and args[0] == "ServerBin":
-+                cupsserverbindir = args[1].strip()
-+except OSError:
-+    pass
diff --git a/pkgs/tools/misc/system-config-printer/gettext-0.25.patch b/pkgs/tools/misc/system-config-printer/gettext-0.25.patch
deleted file mode 100644
index b87dd397ee4c..000000000000
--- a/pkgs/tools/misc/system-config-printer/gettext-0.25.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/Makefile.am b/Makefile.am
-index 9993ca0d..678fa629 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -1,5 +1,7 @@
- SUBDIRS=. po
- 
-+ACLOCAL_AMFLAGS = -I m4
-+
- EXPORT_MODULES=					\
- 	cupshelpers/__init__.py			\
- 	cupshelpers/cupshelpers.py		\
-diff --git a/configure.ac b/configure.ac
-index 9398fd3e..3b6d8e0e 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -2,7 +2,6 @@ AC_INIT(system-config-printer, 1.5.18)
- AC_CONFIG_SRCDIR(system-config-printer.py)
- AM_INIT_AUTOMAKE([dist-xz dist-bzip2 subdir-objects 1.6])
- AM_GNU_GETTEXT_VERSION(0.20)
--AX_REQUIRE_DEFINED([AM_GNU_GETTEXT])
- AM_GNU_GETTEXT([external])
- AM_PATH_PYTHON([3])
- PACKAGE="AC_PACKAGE_NAME"
diff --git a/pkgs/tools/misc/system-config-printer/pep517.patch b/pkgs/tools/misc/system-config-printer/pep517.patch
deleted file mode 100644
index 1b02a548564f..000000000000
--- a/pkgs/tools/misc/system-config-printer/pep517.patch
+++ /dev/null
@@ -1,16 +0,0 @@
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -59,11 +59,11 @@ dbus/org.fedoraproject.Config.Printing.service: dbus/org.fedoraproject.Config.Pr
- 
- # Use distutils to build the module.
- all-local: .stamp-distutils-in-builddir config.py cupshelpers/config.py
--	$(PYTHON) setup.py build
-+	$(PYTHON) -m build --no-isolation --outdir dist/ --wheel
- 
- # Use distutils to install the module.
- install-exec-local: .stamp-distutils-in-builddir
--	$(PYTHON) setup.py install --prefix=$(DESTDIR)$(prefix)
-+	$(PYTHON) -m installer --prefix=$(prefix) dist/*.whl
- 
- # Uninstall the module, crossing our fingers that we know enough
- # about how distutils works to do this.  Unfortunately, distutils
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faff473666dc..b11b9545f1e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2927,8 +2927,6 @@ with pkgs;
 
   subzerod = with python3Packages; toPythonApplication subzerod;
 
-  system-config-printer = callPackage ../tools/misc/system-config-printer { };
-
   tartube-yt-dlp = tartube.override {
     youtube-dl = yt-dlp;
   };
