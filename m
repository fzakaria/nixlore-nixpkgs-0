From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {ibus,ibus-with-plugins}: move to by-name
Date: Sat, 06 Jun 2026 19:12:59 +0000
Message-ID: <528910.patch.5ca9ff267f51@nixpkgs.nixlore.dev>
In-Reply-To: <528910@nixpkgs.nixlore.dev>
References: <528910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528910/commits/5ca9ff267f515db8dc57ea1756841b08f82c13b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c14796461a9069142fd55be6b2e2800bf9c8c5a)
---
 pkgs/by-name/ib/ibus-with-plugins/package.nix | 116 +++++++++
 .../ib/ibus/build-without-dbus-launch.patch   |  26 ++
 pkgs/by-name/ib/ibus/fix-paths.patch          |  52 ++++
 pkgs/by-name/ib/ibus/package.nix              | 243 ++++++++++++++++++
 pkgs/by-name/ib/ibus/vala-parallelism.patch   |  13 +
 .../ibus/build-without-dbus-launch.patch      |  26 --
 pkgs/tools/inputmethods/ibus/default.nix      | 243 ------------------
 pkgs/tools/inputmethods/ibus/fix-paths.patch  |  52 ----
 .../inputmethods/ibus/vala-parallelism.patch  |  13 -
 pkgs/tools/inputmethods/ibus/wrapper.nix      | 116 ---------
 pkgs/top-level/all-packages.nix               |   4 -
 11 files changed, 450 insertions(+), 454 deletions(-)
 create mode 100644 pkgs/by-name/ib/ibus-with-plugins/package.nix
 create mode 100644 pkgs/by-name/ib/ibus/build-without-dbus-launch.patch
 create mode 100644 pkgs/by-name/ib/ibus/fix-paths.patch
 create mode 100644 pkgs/by-name/ib/ibus/package.nix
 create mode 100644 pkgs/by-name/ib/ibus/vala-parallelism.patch
 delete mode 100644 pkgs/tools/inputmethods/ibus/build-without-dbus-launch.patch
 delete mode 100644 pkgs/tools/inputmethods/ibus/default.nix
 delete mode 100644 pkgs/tools/inputmethods/ibus/fix-paths.patch
 delete mode 100644 pkgs/tools/inputmethods/ibus/vala-parallelism.patch
 delete mode 100644 pkgs/tools/inputmethods/ibus/wrapper.nix

diff --git a/pkgs/by-name/ib/ibus-with-plugins/package.nix b/pkgs/by-name/ib/ibus-with-plugins/package.nix
new file mode 100644
index 000000000000..0166fa777d70
--- /dev/null
+++ b/pkgs/by-name/ib/ibus-with-plugins/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  buildEnv,
+  makeWrapper,
+  dconf,
+  hicolor-icon-theme,
+  ibus,
+  librsvg,
+  plugins ? [ ],
+}:
+
+buildEnv {
+  name = "ibus-with-plugins-" + lib.getVersion ibus;
+
+  paths = [ ibus ] ++ plugins;
+
+  pathsToLink = [
+    "/bin"
+    "/etc"
+    "/lib"
+    "/libexec"
+    "/share"
+    # Need to link contents so that the directories are writeable.
+    "/lib/systemd"
+    "/share/dbus-1/services"
+    "/share/systemd/user"
+    "/share/systemd/user/gnome-session.target.wants"
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [ ibus ] ++ plugins;
+
+  postBuild = ''
+    for prog in ibus; do
+        wrapProgram "$out/bin/$prog" \
+          --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
+          --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
+          --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
+          --set IBUS_COMPONENT_PATH "$out/share/ibus/component/" \
+          --set IBUS_DATAROOTDIR "$out/share" \
+          --set IBUS_LIBEXECDIR "$out/libexec" \
+          --set IBUS_LOCALEDIR "$out/share/locale" \
+          --set IBUS_PREFIX "$out" \
+          --set IBUS_TABLE_BIN_PATH "$out/bin" \
+          --set IBUS_TABLE_DATA_DIR "$out/share" \
+          --set IBUS_TABLE_LIB_LOCATION "$out/libexec" \
+          --set IBUS_TABLE_LOCATION "$out/share/ibus-table" \
+          --prefix PYTHONPATH : "$PYTHONPATH" \
+          --prefix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
+          --suffix XDG_DATA_DIRS : "${hicolor-icon-theme}/share"
+    done
+
+    for prog in ibus-daemon; do
+        wrapProgram "$out/bin/$prog" \
+          --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
+          --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
+          --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
+          --set IBUS_COMPONENT_PATH "$out/share/ibus/component/" \
+          --set IBUS_DATAROOTDIR "$out/share" \
+          --set IBUS_LIBEXECDIR "$out/libexec" \
+          --set IBUS_LOCALEDIR "$out/share/locale" \
+          --set IBUS_PREFIX "$out" \
+          --set IBUS_TABLE_BIN_PATH "$out/bin" \
+          --set IBUS_TABLE_DATA_DIR "$out/share" \
+          --set IBUS_TABLE_LIB_LOCATION "$out/libexec" \
+          --set IBUS_TABLE_LOCATION "$out/share/ibus-table" \
+          --prefix PYTHONPATH : "$PYTHONPATH" \
+          --prefix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
+          --suffix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" \
+          --add-flags "--cache=refresh"
+    done
+
+    ibusPackage="${ibus}"
+
+    # Update services.
+    for service in \
+        "share/dbus-1/services/org.freedesktop.IBus.service" \
+        "share/systemd/user/org.freedesktop.IBus.session.generic.service" \
+        "share/systemd/user/org.freedesktop.IBus.session.GNOME.service"
+    do
+        unlink "$out/$service"
+        substitute "$ibusPackage/$service" "$out/$service" --replace "$ibusPackage/bin" "$out/bin"
+    done
+
+    # Re-create relative symbolic links.
+    for link in \
+        "$out/share/systemd/user/gnome-session.target.wants/"*
+    do
+        target="$link"
+        until [[ "''${target:0:1}" != "/" ]]; do
+            target="$(readlink "$target")"
+        done
+        unlink "$link"
+        ln -s "$target" "$link"
+    done
+
+    # Update absolute symbolic links.
+    for link in \
+        "$out/lib/systemd/user"
+    do
+        target="$(readlink -f "$link")"
+        relativeTarget="''${target#$ibusPackage/}"
+        if [[ "$ibusPackage/$relativeTarget" != "$target" ]]; then
+            >&2 echo "File $link does not point to to a file in $ibusPackage"
+            exit 1
+        fi
+        unlink "$link"
+        ln -s "$out/$relativeTarget" "$link"
+    done
+  '';
+
+  inherit (ibus) meta;
+}
diff --git a/pkgs/by-name/ib/ibus/build-without-dbus-launch.patch b/pkgs/by-name/ib/ibus/build-without-dbus-launch.patch
new file mode 100644
index 000000000000..cff6787667fa
--- /dev/null
+++ b/pkgs/by-name/ib/ibus/build-without-dbus-launch.patch
@@ -0,0 +1,26 @@
+diff --git a/data/dconf/make-dconf-override-db.sh b/data/dconf/make-dconf-override-db.sh
+index 32cb1530..375baa41 100755
+--- a/data/dconf/make-dconf-override-db.sh
++++ b/data/dconf/make-dconf-override-db.sh
+@@ -12,15 +12,6 @@ export XDG_CACHE_HOME="$TMPDIR/cache"
+ export GSETTINGS_SCHEMA_DIR="$TMPDIR/schemas"
+ mkdir -p $XDG_CONFIG_HOME $XDG_CACHE_HOME $GSETTINGS_SCHEMA_DIR
+ 
+-eval `dbus-launch --sh-syntax`
+-
+-trap cleanup EXIT
+-
+-cleanup() {
+-  test $? -eq 0 && exit
+-  rm -rf $TMPDIR; kill $DBUS_SESSION_BUS_PID
+-}
+-
+ # in case that schema is not installed on the system
+ glib-compile-schemas --targetdir "$GSETTINGS_SCHEMA_DIR" "$PWD"
+ 
+@@ -57,5 +48,3 @@ if [ -d $TMPDIR/cache/gvfs ] ; then
+     umount $TMPDIR/cache/gvfs
+ fi
+ rm -rf $TMPDIR
+-
+-kill $DBUS_SESSION_BUS_PID
diff --git a/pkgs/by-name/ib/ibus/fix-paths.patch b/pkgs/by-name/ib/ibus/fix-paths.patch
new file mode 100644
index 000000000000..a97f22171c1e
--- /dev/null
+++ b/pkgs/by-name/ib/ibus/fix-paths.patch
@@ -0,0 +1,52 @@
+diff --git a/configure.ac b/configure.ac
+index a3cdb2da..cade9466 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -531,12 +531,12 @@
+     PKG_CHECK_MODULES(PYTHON, [pygobject-3.0 >= $PYGOBJECT_REQUIRED])
+ 
+     if test x"$pyoverridesdir" = x""; then
+-        pyoverridesdir=`$PYTHON -c "import gi; print(gi._overridesdir)"`
++        pyoverridesdir="$prefix/@pythonSitePackages@/gi/overrides"
+     fi
+     AC_SUBST(pyoverridesdir)
+ 
+     if test x"$enable_python2" = x"yes"; then
+-        py2overridesdir=`$PYTHON2 -c "import gi; print(gi._overridesdir)"`
++        py2overridesdir="$prefix/@pythonSitePackages@/gi/overrides"
+         AC_SUBST(py2overridesdir)
+     fi
+ fi
+@@ -502,7 +502,7 @@ if test x"$enable_python_library" = x"yes"; then
+     PYTHON2_VERSION=`$PYTHON2 -c "import sys; sys.stdout.write(sys.version[[:3]])"`
+     PYTHON2_LIBDIR="$PYTHON2_PREFIX/lib/python$PYTHON2_VERSION"
+     python2dir="$PYTHON2_LIBDIR/site-packages"
+-    pkgpython2dir="$python2dir/ibus"
++    pkgpython2dir="$prefix/@pythonSitePackages@/ibus"
+     AC_SUBST(pkgpython2dir)
+ else
+     enable_python_library="no (disabled, use --enable-python-library to enable)"
+diff --git a/data/dconf/Makefile.am b/data/dconf/Makefile.am
+index 5360f033..6d5e726f 100644
+--- a/data/dconf/Makefile.am
++++ b/data/dconf/Makefile.am
+@@ -50,7 +50,7 @@ man_5dir = $(mandir)/man5
+ 
+ install-data-hook:
+ 	if test -z "$(DESTDIR)"; then \
+-	    dconf update; \
++	    true; \
+ 	fi
+ 
+ EXTRA_DIST = \
+diff --git a/setup/ibus-setup.in b/setup/ibus-setup.in
+index 474ce8a8..ee30808e 100644
+--- a/setup/ibus-setup.in
++++ b/setup/ibus-setup.in
+@@ -27,5 +27,5 @@ export IBUS_PREFIX=@prefix@
+ export IBUS_DATAROOTDIR=@datarootdir@
+ export IBUS_LOCALEDIR=@localedir@
+ export IBUS_LIBEXECDIR=${libexecdir}
+-exec ${PYTHON:-@PYTHON@} @prefix@/share/ibus/setup/main.py "$@"
++exec @pythonInterpreter@ @prefix@/share/ibus/setup/main.py "$@"
+ 
diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
new file mode 100644
index 000000000000..4437b30dc434
--- /dev/null
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -0,0 +1,243 @@
+{
+  lib,
+  stdenv,
+  replaceVars,
+  fetchFromGitHub,
+  autoreconfHook,
+  gettext,
+  makeWrapper,
+  pkg-config,
+  vala,
+  wrapGAppsHook3,
+  dbus,
+  systemd,
+  dconf ? null,
+  glib,
+  gdk-pixbuf,
+  gobject-introspection,
+  gtk3,
+  gtk4,
+  gtk-doc,
+  libdbusmenu-gtk3,
+  runCommand,
+  isocodes,
+  cldr-annotations,
+  unicode-character-database,
+  unicode-emoji,
+  python3,
+  json-glib,
+  libnotify ? null,
+  enableUI ? !libOnly,
+  withWayland ? !libOnly,
+  libxkbcommon,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  buildPackages,
+  runtimeShell,
+  nixosTests,
+  versionCheckHook,
+  nix-update-script,
+  libx11,
+  libOnly ? false,
+}:
+
+let
+  python3Runtime = python3.withPackages (ps: with ps; [ pygobject3 ]);
+  python3BuildEnv = python3.pythonOnBuildForHost.buildEnv.override {
+    # ImportError: No module named site
+    postBuild = ''
+      makeWrapper ${glib.dev}/bin/gdbus-codegen $out/bin/gdbus-codegen --unset PYTHONPATH
+      makeWrapper ${glib.dev}/bin/glib-genmarshal $out/bin/glib-genmarshal --unset PYTHONPATH
+      makeWrapper ${glib.dev}/bin/glib-mkenums $out/bin/glib-mkenums --unset PYTHONPATH
+    '';
+  };
+  # make-dconf-override-db.sh needs to execute dbus-launch in the sandbox,
+  # it will fail to read /etc/dbus-1/session.conf unless we add this flag
+  dbus-launch =
+    runCommand "sandbox-dbus-launch"
+      {
+        nativeBuildInputs = [ makeWrapper ];
+      }
+      ''
+        makeWrapper ${dbus}/bin/dbus-launch $out/bin/dbus-launch \
+          --add-flags --config-file=${dbus}/share/dbus-1/session.conf
+      '';
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ibus";
+  version = "1.5.33";
+
+  src = fetchFromGitHub {
+    owner = "ibus";
+    repo = "ibus";
+    tag = finalAttrs.version;
+    hash = "sha256-cpNZI6KbL9zUJHw1szpWl4lOEAvlBdd+FA6xGh1sYYY=";
+  };
+
+  patches = [
+    (replaceVars ./fix-paths.patch {
+      pythonInterpreter = python3Runtime.interpreter;
+      pythonSitePackages = python3.sitePackages;
+      # patch context
+      prefix = null;
+      datarootdir = null;
+      localedir = null;
+      # removed line only
+      PYTHON = null;
+    })
+    ./build-without-dbus-launch.patch
+    # https://github.com/NixOS/nixpkgs/issues/230290
+    ./vala-parallelism.patch
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals (!libOnly) [
+    "installedTests"
+  ];
+
+  postPatch = ''
+    # Maintainer does not want to create separate tarballs for final release candidate and release versions,
+    # so we need to set `ibus_released` to `1` in `configure.ac`. Otherwise, anyone running `ibus version` gets
+    # a version with an inaccurate `-rcX` suffix.
+    # https://github.com/ibus/ibus/issues/2584
+    substituteInPlace configure.ac --replace "m4_define([ibus_released], [0])" "m4_define([ibus_released], [1])"
+
+    patchShebangs --build data/dconf/make-dconf-override-db.sh
+    cp ${buildPackages.gtk-doc}/share/gtk-doc/data/gtk-doc.make .
+    substituteInPlace bus/services/org.freedesktop.IBus.session.GNOME.service.in --replace "ExecStart=sh" "ExecStart=${runtimeShell}"
+    substituteInPlace bus/services/org.freedesktop.IBus.session.generic.service.in --replace "ExecStart=sh" "ExecStart=${runtimeShell}"
+  '';
+
+  preAutoreconf = "touch ChangeLog";
+
+  configureFlags = [
+    # The `AX_PROG_{CC,CXX}_FOR_BUILD` autoconf macros can pick up unwrapped GCC binaries,
+    # so we set `{CC,CXX}_FOR_BUILD` to override that behavior.
+    # https://github.com/NixOS/nixpkgs/issues/21751
+    "CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
+    "CXX_FOR_BUILD=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++"
+    "GLIB_COMPILE_RESOURCES=${lib.getDev buildPackages.glib}/bin/glib-compile-resources"
+    "PKG_CONFIG_VAPIGEN_VAPIGEN=${lib.getBin buildPackages.vala}/bin/vapigen"
+    "--disable-memconf"
+    "--disable-gtk2"
+    "--with-python=${python3BuildEnv.interpreter}"
+    (lib.enableFeature (!libOnly && dconf != null) "dconf")
+    (lib.enableFeature (!libOnly && libnotify != null) "libnotify")
+    (lib.enableFeature withWayland "wayland")
+    (lib.enableFeature enableUI "ui")
+    (lib.enableFeature (!libOnly) "gtk3")
+    (lib.enableFeature (!libOnly) "gtk4")
+    (lib.enableFeature (!libOnly) "xim")
+    (lib.enableFeature (!libOnly) "appindicator")
+    (lib.enableFeature (!libOnly) "tests")
+    (lib.enableFeature (!libOnly) "install-tests")
+    (lib.enableFeature (!libOnly) "emoji-dict")
+    (lib.enableFeature (!libOnly) "unicode-dict")
+  ]
+  ++ lib.optionals (!libOnly) [
+    "--with-unicode-emoji-dir=${unicode-emoji}/share/unicode/emoji"
+    "--with-emoji-annotation-dir=${cldr-annotations}/share/unicode/cldr/common/annotations"
+    "--with-ucd-dir=${unicode-character-database}/share/unicode"
+  ];
+
+  makeFlags = lib.optionals (!libOnly) [
+    "test_execsdir=${placeholder "installedTests"}/libexec/installed-tests/ibus"
+    "test_sourcesdir=${placeholder "installedTests"}/share/installed-tests/ibus"
+  ];
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gtk-doc
+    gettext
+    makeWrapper
+    pkg-config
+    python3BuildEnv
+    dbus-launch
+    glib # required to satisfy AM_PATH_GLIB_2_0
+    vala
+    gobject-introspection
+  ]
+  ++ lib.optionals (!libOnly) [
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals withWayland [
+    wayland-scanner
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  buildInputs = [
+    dbus
+    systemd
+    dconf
+    python3.pkgs.pygobject3 # for pygobject overrides
+    isocodes
+    json-glib
+    libx11
+    vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
+  ]
+  ++ lib.optionals (!libOnly) [
+    gtk3
+    gtk4
+    gdk-pixbuf
+    libdbusmenu-gtk3
+    libnotify
+  ]
+  ++ lib.optionals withWayland [
+    libxkbcommon
+    wayland
+    wayland-protocols
+    wayland-scanner # For cross, build uses $PKG_CONFIG to look for wayland-scanner
+  ];
+
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  doCheck = false; # requires X11 daemon
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  versionCheckProgram = "${placeholder "out"}/bin/ibus";
+
+  postInstall = lib.optionalString (!libOnly) ''
+    # It has some hardcoded FHS paths and also we do not use it
+    # since we set up the environment in NixOS tests anyway.
+    moveToOutput "bin/ibus-desktop-testing-runner" "$installedTests"
+  '';
+
+  postFixup = lib.optionalString (!libOnly) ''
+    # set necessary environment also for tests
+    for f in $installedTests/libexec/installed-tests/ibus/*; do
+        wrapGApp $f
+    done
+  '';
+
+  passthru = {
+    tests = lib.optionalAttrs (!libOnly) {
+      installed-tests = nixosTests.installed-tests.ibus;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://github.com/ibus/ibus/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/ibus/ibus";
+    description = "Intelligent Input Bus, input method framework";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "ibus";
+    maintainers = with lib.maintainers; [ ttuegel ];
+  };
+})
diff --git a/pkgs/by-name/ib/ibus/vala-parallelism.patch b/pkgs/by-name/ib/ibus/vala-parallelism.patch
new file mode 100644
index 000000000000..f4c47a76c39c
--- /dev/null
+++ b/pkgs/by-name/ib/ibus/vala-parallelism.patch
@@ -0,0 +1,13 @@
+diff --git a/ui/gtk3/Makefile.am b/ui/gtk3/Makefile.am
+index 3ada6501..2066a8f5 100644
+--- a/ui/gtk3/Makefile.am
++++ b/ui/gtk3/Makefile.am
+@@ -304,6 +304,8 @@ panelbinding.o: $(srcdir)/panelbinding.c
+ 	$(AM_V_CC_no)$(COMPILE) -c -o $@ $<
+ 	$(NULL)
+ 
++.NOTPARALLEL:
++
+ MAINTAINERCLEANFILES += extension.c panelbinding.c
+ 
+ man_seven_DATA = ibus-emoji.7
diff --git a/pkgs/tools/inputmethods/ibus/build-without-dbus-launch.patch b/pkgs/tools/inputmethods/ibus/build-without-dbus-launch.patch
deleted file mode 100644
index cff6787667fa..000000000000
--- a/pkgs/tools/inputmethods/ibus/build-without-dbus-launch.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/data/dconf/make-dconf-override-db.sh b/data/dconf/make-dconf-override-db.sh
-index 32cb1530..375baa41 100755
---- a/data/dconf/make-dconf-override-db.sh
-+++ b/data/dconf/make-dconf-override-db.sh
-@@ -12,15 +12,6 @@ export XDG_CACHE_HOME="$TMPDIR/cache"
- export GSETTINGS_SCHEMA_DIR="$TMPDIR/schemas"
- mkdir -p $XDG_CONFIG_HOME $XDG_CACHE_HOME $GSETTINGS_SCHEMA_DIR
- 
--eval `dbus-launch --sh-syntax`
--
--trap cleanup EXIT
--
--cleanup() {
--  test $? -eq 0 && exit
--  rm -rf $TMPDIR; kill $DBUS_SESSION_BUS_PID
--}
--
- # in case that schema is not installed on the system
- glib-compile-schemas --targetdir "$GSETTINGS_SCHEMA_DIR" "$PWD"
- 
-@@ -57,5 +48,3 @@ if [ -d $TMPDIR/cache/gvfs ] ; then
-     umount $TMPDIR/cache/gvfs
- fi
- rm -rf $TMPDIR
--
--kill $DBUS_SESSION_BUS_PID
diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
deleted file mode 100644
index 4437b30dc434..000000000000
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ /dev/null
@@ -1,243 +0,0 @@
-{
-  lib,
-  stdenv,
-  replaceVars,
-  fetchFromGitHub,
-  autoreconfHook,
-  gettext,
-  makeWrapper,
-  pkg-config,
-  vala,
-  wrapGAppsHook3,
-  dbus,
-  systemd,
-  dconf ? null,
-  glib,
-  gdk-pixbuf,
-  gobject-introspection,
-  gtk3,
-  gtk4,
-  gtk-doc,
-  libdbusmenu-gtk3,
-  runCommand,
-  isocodes,
-  cldr-annotations,
-  unicode-character-database,
-  unicode-emoji,
-  python3,
-  json-glib,
-  libnotify ? null,
-  enableUI ? !libOnly,
-  withWayland ? !libOnly,
-  libxkbcommon,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  buildPackages,
-  runtimeShell,
-  nixosTests,
-  versionCheckHook,
-  nix-update-script,
-  libx11,
-  libOnly ? false,
-}:
-
-let
-  python3Runtime = python3.withPackages (ps: with ps; [ pygobject3 ]);
-  python3BuildEnv = python3.pythonOnBuildForHost.buildEnv.override {
-    # ImportError: No module named site
-    postBuild = ''
-      makeWrapper ${glib.dev}/bin/gdbus-codegen $out/bin/gdbus-codegen --unset PYTHONPATH
-      makeWrapper ${glib.dev}/bin/glib-genmarshal $out/bin/glib-genmarshal --unset PYTHONPATH
-      makeWrapper ${glib.dev}/bin/glib-mkenums $out/bin/glib-mkenums --unset PYTHONPATH
-    '';
-  };
-  # make-dconf-override-db.sh needs to execute dbus-launch in the sandbox,
-  # it will fail to read /etc/dbus-1/session.conf unless we add this flag
-  dbus-launch =
-    runCommand "sandbox-dbus-launch"
-      {
-        nativeBuildInputs = [ makeWrapper ];
-      }
-      ''
-        makeWrapper ${dbus}/bin/dbus-launch $out/bin/dbus-launch \
-          --add-flags --config-file=${dbus}/share/dbus-1/session.conf
-      '';
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ibus";
-  version = "1.5.33";
-
-  src = fetchFromGitHub {
-    owner = "ibus";
-    repo = "ibus";
-    tag = finalAttrs.version;
-    hash = "sha256-cpNZI6KbL9zUJHw1szpWl4lOEAvlBdd+FA6xGh1sYYY=";
-  };
-
-  patches = [
-    (replaceVars ./fix-paths.patch {
-      pythonInterpreter = python3Runtime.interpreter;
-      pythonSitePackages = python3.sitePackages;
-      # patch context
-      prefix = null;
-      datarootdir = null;
-      localedir = null;
-      # removed line only
-      PYTHON = null;
-    })
-    ./build-without-dbus-launch.patch
-    # https://github.com/NixOS/nixpkgs/issues/230290
-    ./vala-parallelism.patch
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals (!libOnly) [
-    "installedTests"
-  ];
-
-  postPatch = ''
-    # Maintainer does not want to create separate tarballs for final release candidate and release versions,
-    # so we need to set `ibus_released` to `1` in `configure.ac`. Otherwise, anyone running `ibus version` gets
-    # a version with an inaccurate `-rcX` suffix.
-    # https://github.com/ibus/ibus/issues/2584
-    substituteInPlace configure.ac --replace "m4_define([ibus_released], [0])" "m4_define([ibus_released], [1])"
-
-    patchShebangs --build data/dconf/make-dconf-override-db.sh
-    cp ${buildPackages.gtk-doc}/share/gtk-doc/data/gtk-doc.make .
-    substituteInPlace bus/services/org.freedesktop.IBus.session.GNOME.service.in --replace "ExecStart=sh" "ExecStart=${runtimeShell}"
-    substituteInPlace bus/services/org.freedesktop.IBus.session.generic.service.in --replace "ExecStart=sh" "ExecStart=${runtimeShell}"
-  '';
-
-  preAutoreconf = "touch ChangeLog";
-
-  configureFlags = [
-    # The `AX_PROG_{CC,CXX}_FOR_BUILD` autoconf macros can pick up unwrapped GCC binaries,
-    # so we set `{CC,CXX}_FOR_BUILD` to override that behavior.
-    # https://github.com/NixOS/nixpkgs/issues/21751
-    "CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
-    "CXX_FOR_BUILD=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++"
-    "GLIB_COMPILE_RESOURCES=${lib.getDev buildPackages.glib}/bin/glib-compile-resources"
-    "PKG_CONFIG_VAPIGEN_VAPIGEN=${lib.getBin buildPackages.vala}/bin/vapigen"
-    "--disable-memconf"
-    "--disable-gtk2"
-    "--with-python=${python3BuildEnv.interpreter}"
-    (lib.enableFeature (!libOnly && dconf != null) "dconf")
-    (lib.enableFeature (!libOnly && libnotify != null) "libnotify")
-    (lib.enableFeature withWayland "wayland")
-    (lib.enableFeature enableUI "ui")
-    (lib.enableFeature (!libOnly) "gtk3")
-    (lib.enableFeature (!libOnly) "gtk4")
-    (lib.enableFeature (!libOnly) "xim")
-    (lib.enableFeature (!libOnly) "appindicator")
-    (lib.enableFeature (!libOnly) "tests")
-    (lib.enableFeature (!libOnly) "install-tests")
-    (lib.enableFeature (!libOnly) "emoji-dict")
-    (lib.enableFeature (!libOnly) "unicode-dict")
-  ]
-  ++ lib.optionals (!libOnly) [
-    "--with-unicode-emoji-dir=${unicode-emoji}/share/unicode/emoji"
-    "--with-emoji-annotation-dir=${cldr-annotations}/share/unicode/cldr/common/annotations"
-    "--with-ucd-dir=${unicode-character-database}/share/unicode"
-  ];
-
-  makeFlags = lib.optionals (!libOnly) [
-    "test_execsdir=${placeholder "installedTests"}/libexec/installed-tests/ibus"
-    "test_sourcesdir=${placeholder "installedTests"}/share/installed-tests/ibus"
-  ];
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gtk-doc
-    gettext
-    makeWrapper
-    pkg-config
-    python3BuildEnv
-    dbus-launch
-    glib # required to satisfy AM_PATH_GLIB_2_0
-    vala
-    gobject-introspection
-  ]
-  ++ lib.optionals (!libOnly) [
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals withWayland [
-    wayland-scanner
-  ];
-
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  buildInputs = [
-    dbus
-    systemd
-    dconf
-    python3.pkgs.pygobject3 # for pygobject overrides
-    isocodes
-    json-glib
-    libx11
-    vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
-  ]
-  ++ lib.optionals (!libOnly) [
-    gtk3
-    gtk4
-    gdk-pixbuf
-    libdbusmenu-gtk3
-    libnotify
-  ]
-  ++ lib.optionals withWayland [
-    libxkbcommon
-    wayland
-    wayland-protocols
-    wayland-scanner # For cross, build uses $PKG_CONFIG to look for wayland-scanner
-  ];
-
-  enableParallelBuilding = true;
-  strictDeps = true;
-
-  doCheck = false; # requires X11 daemon
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "version";
-  versionCheckProgram = "${placeholder "out"}/bin/ibus";
-
-  postInstall = lib.optionalString (!libOnly) ''
-    # It has some hardcoded FHS paths and also we do not use it
-    # since we set up the environment in NixOS tests anyway.
-    moveToOutput "bin/ibus-desktop-testing-runner" "$installedTests"
-  '';
-
-  postFixup = lib.optionalString (!libOnly) ''
-    # set necessary environment also for tests
-    for f in $installedTests/libexec/installed-tests/ibus/*; do
-        wrapGApp $f
-    done
-  '';
-
-  passthru = {
-    tests = lib.optionalAttrs (!libOnly) {
-      installed-tests = nixosTests.installed-tests.ibus;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    changelog = "https://github.com/ibus/ibus/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/ibus/ibus";
-    description = "Intelligent Input Bus, input method framework";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "ibus";
-    maintainers = with lib.maintainers; [ ttuegel ];
-  };
-})
diff --git a/pkgs/tools/inputmethods/ibus/fix-paths.patch b/pkgs/tools/inputmethods/ibus/fix-paths.patch
deleted file mode 100644
index a97f22171c1e..000000000000
--- a/pkgs/tools/inputmethods/ibus/fix-paths.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index a3cdb2da..cade9466 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -531,12 +531,12 @@
-     PKG_CHECK_MODULES(PYTHON, [pygobject-3.0 >= $PYGOBJECT_REQUIRED])
- 
-     if test x"$pyoverridesdir" = x""; then
--        pyoverridesdir=`$PYTHON -c "import gi; print(gi._overridesdir)"`
-+        pyoverridesdir="$prefix/@pythonSitePackages@/gi/overrides"
-     fi
-     AC_SUBST(pyoverridesdir)
- 
-     if test x"$enable_python2" = x"yes"; then
--        py2overridesdir=`$PYTHON2 -c "import gi; print(gi._overridesdir)"`
-+        py2overridesdir="$prefix/@pythonSitePackages@/gi/overrides"
-         AC_SUBST(py2overridesdir)
-     fi
- fi
-@@ -502,7 +502,7 @@ if test x"$enable_python_library" = x"yes"; then
-     PYTHON2_VERSION=`$PYTHON2 -c "import sys; sys.stdout.write(sys.version[[:3]])"`
-     PYTHON2_LIBDIR="$PYTHON2_PREFIX/lib/python$PYTHON2_VERSION"
-     python2dir="$PYTHON2_LIBDIR/site-packages"
--    pkgpython2dir="$python2dir/ibus"
-+    pkgpython2dir="$prefix/@pythonSitePackages@/ibus"
-     AC_SUBST(pkgpython2dir)
- else
-     enable_python_library="no (disabled, use --enable-python-library to enable)"
-diff --git a/data/dconf/Makefile.am b/data/dconf/Makefile.am
-index 5360f033..6d5e726f 100644
---- a/data/dconf/Makefile.am
-+++ b/data/dconf/Makefile.am
-@@ -50,7 +50,7 @@ man_5dir = $(mandir)/man5
- 
- install-data-hook:
- 	if test -z "$(DESTDIR)"; then \
--	    dconf update; \
-+	    true; \
- 	fi
- 
- EXTRA_DIST = \
-diff --git a/setup/ibus-setup.in b/setup/ibus-setup.in
-index 474ce8a8..ee30808e 100644
---- a/setup/ibus-setup.in
-+++ b/setup/ibus-setup.in
-@@ -27,5 +27,5 @@ export IBUS_PREFIX=@prefix@
- export IBUS_DATAROOTDIR=@datarootdir@
- export IBUS_LOCALEDIR=@localedir@
- export IBUS_LIBEXECDIR=${libexecdir}
--exec ${PYTHON:-@PYTHON@} @prefix@/share/ibus/setup/main.py "$@"
-+exec @pythonInterpreter@ @prefix@/share/ibus/setup/main.py "$@"
- 
diff --git a/pkgs/tools/inputmethods/ibus/vala-parallelism.patch b/pkgs/tools/inputmethods/ibus/vala-parallelism.patch
deleted file mode 100644
index f4c47a76c39c..000000000000
--- a/pkgs/tools/inputmethods/ibus/vala-parallelism.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/ui/gtk3/Makefile.am b/ui/gtk3/Makefile.am
-index 3ada6501..2066a8f5 100644
---- a/ui/gtk3/Makefile.am
-+++ b/ui/gtk3/Makefile.am
-@@ -304,6 +304,8 @@ panelbinding.o: $(srcdir)/panelbinding.c
- 	$(AM_V_CC_no)$(COMPILE) -c -o $@ $<
- 	$(NULL)
- 
-+.NOTPARALLEL:
-+
- MAINTAINERCLEANFILES += extension.c panelbinding.c
- 
- man_seven_DATA = ibus-emoji.7
diff --git a/pkgs/tools/inputmethods/ibus/wrapper.nix b/pkgs/tools/inputmethods/ibus/wrapper.nix
deleted file mode 100644
index 0166fa777d70..000000000000
--- a/pkgs/tools/inputmethods/ibus/wrapper.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  buildEnv,
-  makeWrapper,
-  dconf,
-  hicolor-icon-theme,
-  ibus,
-  librsvg,
-  plugins ? [ ],
-}:
-
-buildEnv {
-  name = "ibus-with-plugins-" + lib.getVersion ibus;
-
-  paths = [ ibus ] ++ plugins;
-
-  pathsToLink = [
-    "/bin"
-    "/etc"
-    "/lib"
-    "/libexec"
-    "/share"
-    # Need to link contents so that the directories are writeable.
-    "/lib/systemd"
-    "/share/dbus-1/services"
-    "/share/systemd/user"
-    "/share/systemd/user/gnome-session.target.wants"
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  buildInputs = [ ibus ] ++ plugins;
-
-  postBuild = ''
-    for prog in ibus; do
-        wrapProgram "$out/bin/$prog" \
-          --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
-          --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
-          --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
-          --set IBUS_COMPONENT_PATH "$out/share/ibus/component/" \
-          --set IBUS_DATAROOTDIR "$out/share" \
-          --set IBUS_LIBEXECDIR "$out/libexec" \
-          --set IBUS_LOCALEDIR "$out/share/locale" \
-          --set IBUS_PREFIX "$out" \
-          --set IBUS_TABLE_BIN_PATH "$out/bin" \
-          --set IBUS_TABLE_DATA_DIR "$out/share" \
-          --set IBUS_TABLE_LIB_LOCATION "$out/libexec" \
-          --set IBUS_TABLE_LOCATION "$out/share/ibus-table" \
-          --prefix PYTHONPATH : "$PYTHONPATH" \
-          --prefix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
-          --suffix XDG_DATA_DIRS : "${hicolor-icon-theme}/share"
-    done
-
-    for prog in ibus-daemon; do
-        wrapProgram "$out/bin/$prog" \
-          --set GDK_PIXBUF_MODULE_FILE ${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache \
-          --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH:$out/lib/girepository-1.0" \
-          --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
-          --set IBUS_COMPONENT_PATH "$out/share/ibus/component/" \
-          --set IBUS_DATAROOTDIR "$out/share" \
-          --set IBUS_LIBEXECDIR "$out/libexec" \
-          --set IBUS_LOCALEDIR "$out/share/locale" \
-          --set IBUS_PREFIX "$out" \
-          --set IBUS_TABLE_BIN_PATH "$out/bin" \
-          --set IBUS_TABLE_DATA_DIR "$out/share" \
-          --set IBUS_TABLE_LIB_LOCATION "$out/libexec" \
-          --set IBUS_TABLE_LOCATION "$out/share/ibus-table" \
-          --prefix PYTHONPATH : "$PYTHONPATH" \
-          --prefix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
-          --suffix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" \
-          --add-flags "--cache=refresh"
-    done
-
-    ibusPackage="${ibus}"
-
-    # Update services.
-    for service in \
-        "share/dbus-1/services/org.freedesktop.IBus.service" \
-        "share/systemd/user/org.freedesktop.IBus.session.generic.service" \
-        "share/systemd/user/org.freedesktop.IBus.session.GNOME.service"
-    do
-        unlink "$out/$service"
-        substitute "$ibusPackage/$service" "$out/$service" --replace "$ibusPackage/bin" "$out/bin"
-    done
-
-    # Re-create relative symbolic links.
-    for link in \
-        "$out/share/systemd/user/gnome-session.target.wants/"*
-    do
-        target="$link"
-        until [[ "''${target:0:1}" != "/" ]]; do
-            target="$(readlink "$target")"
-        done
-        unlink "$link"
-        ln -s "$target" "$link"
-    done
-
-    # Update absolute symbolic links.
-    for link in \
-        "$out/lib/systemd/user"
-    do
-        target="$(readlink -f "$link")"
-        relativeTarget="''${target#$ibusPackage/}"
-        if [[ "$ibusPackage/$relativeTarget" != "$target" ]]; then
-            >&2 echo "File $link does not point to to a file in $ibusPackage"
-            exit 1
-        fi
-        unlink "$link"
-        ln -s "$out/$relativeTarget" "$link"
-    done
-  '';
-
-  inherit (ibus) meta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f28f828bce33..d5f15bdd1dd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1955,8 +1955,6 @@ with pkgs;
 
   skkDictionaries = recurseIntoAttrs (callPackages ../tools/inputmethods/skk/skk-dicts { });
 
-  ibus = callPackage ../tools/inputmethods/ibus { };
-
   ibus-engines = recurseIntoAttrs {
     anthy = callPackage ../tools/inputmethods/ibus-engines/ibus-anthy { };
 
@@ -2000,8 +1998,6 @@ with pkgs;
     };
   };
 
-  ibus-with-plugins = callPackage ../tools/inputmethods/ibus/wrapper.nix { };
-
   interception-tools = callPackage ../tools/inputmethods/interception-tools { };
   interception-tools-plugins = recurseIntoAttrs {
     caps2esc = callPackage ../tools/inputmethods/interception-tools/caps2esc.nix { };
