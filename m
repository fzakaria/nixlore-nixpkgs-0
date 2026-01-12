From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] gdk-pixbuf{,-xlib}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:44 +0000
Message-ID: <479415.patch.2b1321344f68@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/2b1321344f68faa2c7e14779440d89d597dd9662
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gd/gdk-pixbuf-xlib/package.nix   |  58 ++++++
 .../gd/gdk-pixbuf/installed-tests-path.patch  |  13 ++
 pkgs/by-name/gd/gdk-pixbuf/package.nix        | 181 ++++++++++++++++++
 pkgs/by-name/gd/gdk-pixbuf/setup-hook.sh      |  17 ++
 .../libraries/gdk-pixbuf/default.nix          | 181 ------------------
 .../gdk-pixbuf/installed-tests-path.patch     |  13 --
 .../libraries/gdk-pixbuf/setup-hook.sh        |  17 --
 .../development/libraries/gdk-pixbuf/xlib.nix |  58 ------
 pkgs/top-level/all-packages.nix               |   4 -
 9 files changed, 269 insertions(+), 273 deletions(-)
 create mode 100644 pkgs/by-name/gd/gdk-pixbuf-xlib/package.nix
 create mode 100644 pkgs/by-name/gd/gdk-pixbuf/installed-tests-path.patch
 create mode 100644 pkgs/by-name/gd/gdk-pixbuf/package.nix
 create mode 100644 pkgs/by-name/gd/gdk-pixbuf/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/gdk-pixbuf/default.nix
 delete mode 100644 pkgs/development/libraries/gdk-pixbuf/installed-tests-path.patch
 delete mode 100644 pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/gdk-pixbuf/xlib.nix

diff --git a/pkgs/by-name/gd/gdk-pixbuf-xlib/package.nix b/pkgs/by-name/gd/gdk-pixbuf-xlib/package.nix
new file mode 100644
index 000000000000..3046f380a410
--- /dev/null
+++ b/pkgs/by-name/gd/gdk-pixbuf-xlib/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  docbook-xsl-nons,
+  docbook_xml_dtd_43,
+  gtk-doc,
+  gdk-pixbuf,
+  libX11,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gdk-pixbuf-xlib";
+  version = "2.40.2";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "Archive";
+    repo = "gdk-pixbuf-xlib";
+    rev = version;
+    hash = "sha256-b4EUaYzg2NlBMU90dGQivOvkv9KKSzES/ymPqzrelu8=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    docbook-xsl-nons
+    docbook_xml_dtd_43
+    gtk-doc
+  ];
+
+  propagatedBuildInputs = [
+    gdk-pixbuf
+    libX11
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+  ];
+
+  meta = {
+    description = "Deprecated API for integrating GdkPixbuf with Xlib data types";
+    homepage = "https://gitlab.gnome.org/Archive/gdk-pixbuf-xlib";
+    maintainers = [ ];
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/gd/gdk-pixbuf/installed-tests-path.patch b/pkgs/by-name/gd/gdk-pixbuf/installed-tests-path.patch
new file mode 100644
index 000000000000..1da2b0a10dcd
--- /dev/null
+++ b/pkgs/by-name/gd/gdk-pixbuf/installed-tests-path.patch
@@ -0,0 +1,13 @@
+--- a/tests/meson.build
++++ b/tests/meson.build
+@@ -85,8 +85,8 @@
+   'aero.gif',
+ ]
+ 
+-installed_test_bindir = join_paths(gdk_pixbuf_libexecdir, 'installed-tests', meson.project_name())
+-installed_test_datadir = join_paths(gdk_pixbuf_datadir, 'installed-tests', meson.project_name())
++installed_test_bindir = join_paths('@installedtestsprefix@', 'libexec', 'installed-tests', meson.project_name())
++installed_test_datadir = join_paths('@installedtestsprefix@', 'share', 'installed-tests', meson.project_name())
+ 
+ install_data(test_data, install_dir: installed_test_bindir)
+ install_subdir('test-images', install_dir: installed_test_bindir)
diff --git a/pkgs/by-name/gd/gdk-pixbuf/package.nix b/pkgs/by-name/gd/gdk-pixbuf/package.nix
new file mode 100644
index 000000000000..d91e3971a6f6
--- /dev/null
+++ b/pkgs/by-name/gd/gdk-pixbuf/package.nix
@@ -0,0 +1,181 @@
+{
+  stdenv,
+  fetchurl,
+  nixosTests,
+  fixDarwinDylibNames,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  python3,
+  docutils,
+  gi-docgen,
+  glib,
+  libtiff,
+  libjpeg,
+  libpng,
+  gnome,
+  doCheck ? false,
+  makeWrapper,
+  lib,
+  testers,
+  buildPackages,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  gobject-introspection,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gdk-pixbuf";
+  version = "2.44.4";
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ]
+  ++ lib.optional withIntrospection "devdoc"
+  ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "installedTests";
+
+  src =
+    let
+      inherit (finalAttrs) pname version;
+    in
+    fetchurl {
+      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+      hash = "sha256-k6Gqw/FCeuc0Vzl1gqLDjQSWOKgBeIzL1fSMpge9vRc=";
+    };
+
+  patches = [
+    # Move installed tests to a separate output
+    ./installed-tests-path.patch
+  ];
+
+  # gdk-pixbuf-thumbnailer is not wrapped therefore strictDeps will work
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    python3
+    makeWrapper
+    glib
+
+    # for man pages
+    docutils
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ]
+  ++ lib.optionals withIntrospection [
+    gi-docgen
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    libtiff
+    libjpeg
+    libpng
+  ];
+
+  mesonFlags = [
+    "-Dgio_sniffing=false"
+    "-Dandroid=disabled"
+    "-Dglycin=disabled"
+    (lib.mesonBool "documentation" withIntrospection)
+    (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonEnable "others" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "-Dbuiltin_loaders=all"
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/* # patchShebangs only applies to executables
+    patchShebangs build-aux
+
+    substituteInPlace tests/meson.build --subst-var-by installedtestsprefix "$installedTests"
+
+    # Run-time dependency gi-docgen found: NO (tried pkgconfig and cmake)
+    # it should be a build-time dep for build
+    # TODO: send upstream
+    substituteInPlace docs/meson.build \
+      --replace-fail "dependency('gi-docgen'," "dependency('gi-docgen', native:true," \
+      --replace-fail "'gi-docgen', req" "'gi-docgen', native:true, req"
+
+    # Remove 'ani' loader until proper fix for CVE-2022-48622
+    substituteInPlace meson.build --replace-fail "'ani'," ""
+  '';
+
+  postInstall = ''
+    # All except one utility seem to be only useful during building.
+    moveToOutput "bin" "$dev"
+    moveToOutput "bin/gdk-pixbuf-thumbnailer" "$out"
+
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # meson erroneously installs loaders with .dylib extension on Darwin.
+    # Their @rpath has to be replaced before gdk-pixbuf-query-loaders looks at them.
+    for f in $out/${finalAttrs.passthru.moduleDir}/*.dylib; do
+        install_name_tool -change @rpath/libgdk_pixbuf-2.0.0.dylib $out/lib/libgdk_pixbuf-2.0.0.dylib $f
+        mv $f ''${f%.dylib}.so
+    done
+  ''
+  + lib.optionalString withIntrospection ''
+    # We need to install 'loaders.cache' in lib/gdk-pixbuf-2.0/2.10.0/
+    ${stdenv.hostPlatform.emulator buildPackages} $dev/bin/gdk-pixbuf-query-loaders --update-cache
+  '';
+
+  # The fixDarwinDylibNames hook doesn't patch binaries.
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for f in $out/bin/* $dev/bin/*; do
+        install_name_tool -change @rpath/libgdk_pixbuf-2.0.0.dylib $out/lib/libgdk_pixbuf-2.0.0.dylib $f
+    done
+  '';
+
+  postFixup = lib.optionalString withIntrospection ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  # The tests take an excessive amount of time (> 1.5 hours) and memory (> 6 GB).
+  inherit doCheck;
+
+  setupHook = ./setup-hook.sh;
+
+  separateDebugInfo = stdenv.hostPlatform.isLinux;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = finalAttrs.pname;
+      versionPolicy = "odd-unstable";
+    };
+
+    tests = {
+      installedTests = nixosTests.installed-tests.gdk-pixbuf;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
+
+    # gdk_pixbuf_binarydir and gdk_pixbuf_moduledir variables from gdk-pixbuf-2.0.pc
+    binaryDir = "lib/gdk-pixbuf-2.0/2.10.0";
+    moduleDir = "${finalAttrs.passthru.binaryDir}/loaders";
+  };
+
+  meta = {
+    description = "Library for image loading and manipulation";
+    homepage = "https://gitlab.gnome.org/GNOME/gdk-pixbuf";
+    license = lib.licenses.lgpl21Plus;
+    teams = [ lib.teams.gnome ];
+    mainProgram = "gdk-pixbuf-thumbnailer";
+    pkgConfigModules = [ "gdk-pixbuf-2.0" ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/gd/gdk-pixbuf/setup-hook.sh b/pkgs/by-name/gd/gdk-pixbuf/setup-hook.sh
new file mode 100644
index 000000000000..ecf9793b91f6
--- /dev/null
+++ b/pkgs/by-name/gd/gdk-pixbuf/setup-hook.sh
@@ -0,0 +1,17 @@
+findGdkPixbufLoaders() {
+
+    # choose the longest loaders.cache
+    local loadersCache="$1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
+    if [[ -f "$loadersCache" ]]; then
+        if [[ -f "${GDK_PIXBUF_MODULE_FILE-}" ]]; then
+            if (( "$(cat "$loadersCache" | wc -l)" > "$(cat "$GDK_PIXBUF_MODULE_FILE" | wc -l)" )); then
+                export GDK_PIXBUF_MODULE_FILE="$loadersCache"
+            fi
+        else
+            export GDK_PIXBUF_MODULE_FILE="$loadersCache"
+        fi
+    fi
+
+}
+
+addEnvHooks "$targetOffset" findGdkPixbufLoaders
diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
deleted file mode 100644
index d91e3971a6f6..000000000000
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ /dev/null
@@ -1,181 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  nixosTests,
-  fixDarwinDylibNames,
-  meson,
-  ninja,
-  pkg-config,
-  gettext,
-  python3,
-  docutils,
-  gi-docgen,
-  glib,
-  libtiff,
-  libjpeg,
-  libpng,
-  gnome,
-  doCheck ? false,
-  makeWrapper,
-  lib,
-  testers,
-  buildPackages,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  gobject-introspection,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gdk-pixbuf";
-  version = "2.44.4";
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ]
-  ++ lib.optional withIntrospection "devdoc"
-  ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "installedTests";
-
-  src =
-    let
-      inherit (finalAttrs) pname version;
-    in
-    fetchurl {
-      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-      hash = "sha256-k6Gqw/FCeuc0Vzl1gqLDjQSWOKgBeIzL1fSMpge9vRc=";
-    };
-
-  patches = [
-    # Move installed tests to a separate output
-    ./installed-tests-path.patch
-  ];
-
-  # gdk-pixbuf-thumbnailer is not wrapped therefore strictDeps will work
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    python3
-    makeWrapper
-    glib
-
-    # for man pages
-    docutils
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    fixDarwinDylibNames
-  ]
-  ++ lib.optionals withIntrospection [
-    gi-docgen
-    gobject-introspection
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    libtiff
-    libjpeg
-    libpng
-  ];
-
-  mesonFlags = [
-    "-Dgio_sniffing=false"
-    "-Dandroid=disabled"
-    "-Dglycin=disabled"
-    (lib.mesonBool "documentation" withIntrospection)
-    (lib.mesonEnable "introspection" withIntrospection)
-    (lib.mesonEnable "others" true)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isStatic [
-    "-Dbuiltin_loaders=all"
-  ];
-
-  postPatch = ''
-    chmod +x build-aux/* # patchShebangs only applies to executables
-    patchShebangs build-aux
-
-    substituteInPlace tests/meson.build --subst-var-by installedtestsprefix "$installedTests"
-
-    # Run-time dependency gi-docgen found: NO (tried pkgconfig and cmake)
-    # it should be a build-time dep for build
-    # TODO: send upstream
-    substituteInPlace docs/meson.build \
-      --replace-fail "dependency('gi-docgen'," "dependency('gi-docgen', native:true," \
-      --replace-fail "'gi-docgen', req" "'gi-docgen', native:true, req"
-
-    # Remove 'ani' loader until proper fix for CVE-2022-48622
-    substituteInPlace meson.build --replace-fail "'ani'," ""
-  '';
-
-  postInstall = ''
-    # All except one utility seem to be only useful during building.
-    moveToOutput "bin" "$dev"
-    moveToOutput "bin/gdk-pixbuf-thumbnailer" "$out"
-
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # meson erroneously installs loaders with .dylib extension on Darwin.
-    # Their @rpath has to be replaced before gdk-pixbuf-query-loaders looks at them.
-    for f in $out/${finalAttrs.passthru.moduleDir}/*.dylib; do
-        install_name_tool -change @rpath/libgdk_pixbuf-2.0.0.dylib $out/lib/libgdk_pixbuf-2.0.0.dylib $f
-        mv $f ''${f%.dylib}.so
-    done
-  ''
-  + lib.optionalString withIntrospection ''
-    # We need to install 'loaders.cache' in lib/gdk-pixbuf-2.0/2.10.0/
-    ${stdenv.hostPlatform.emulator buildPackages} $dev/bin/gdk-pixbuf-query-loaders --update-cache
-  '';
-
-  # The fixDarwinDylibNames hook doesn't patch binaries.
-  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for f in $out/bin/* $dev/bin/*; do
-        install_name_tool -change @rpath/libgdk_pixbuf-2.0.0.dylib $out/lib/libgdk_pixbuf-2.0.0.dylib $f
-    done
-  '';
-
-  postFixup = lib.optionalString withIntrospection ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  # The tests take an excessive amount of time (> 1.5 hours) and memory (> 6 GB).
-  inherit doCheck;
-
-  setupHook = ./setup-hook.sh;
-
-  separateDebugInfo = stdenv.hostPlatform.isLinux;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = finalAttrs.pname;
-      versionPolicy = "odd-unstable";
-    };
-
-    tests = {
-      installedTests = nixosTests.installed-tests.gdk-pixbuf;
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    };
-
-    # gdk_pixbuf_binarydir and gdk_pixbuf_moduledir variables from gdk-pixbuf-2.0.pc
-    binaryDir = "lib/gdk-pixbuf-2.0/2.10.0";
-    moduleDir = "${finalAttrs.passthru.binaryDir}/loaders";
-  };
-
-  meta = {
-    description = "Library for image loading and manipulation";
-    homepage = "https://gitlab.gnome.org/GNOME/gdk-pixbuf";
-    license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.gnome ];
-    mainProgram = "gdk-pixbuf-thumbnailer";
-    pkgConfigModules = [ "gdk-pixbuf-2.0" ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/libraries/gdk-pixbuf/installed-tests-path.patch b/pkgs/development/libraries/gdk-pixbuf/installed-tests-path.patch
deleted file mode 100644
index 1da2b0a10dcd..000000000000
--- a/pkgs/development/libraries/gdk-pixbuf/installed-tests-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/tests/meson.build
-+++ b/tests/meson.build
-@@ -85,8 +85,8 @@
-   'aero.gif',
- ]
- 
--installed_test_bindir = join_paths(gdk_pixbuf_libexecdir, 'installed-tests', meson.project_name())
--installed_test_datadir = join_paths(gdk_pixbuf_datadir, 'installed-tests', meson.project_name())
-+installed_test_bindir = join_paths('@installedtestsprefix@', 'libexec', 'installed-tests', meson.project_name())
-+installed_test_datadir = join_paths('@installedtestsprefix@', 'share', 'installed-tests', meson.project_name())
- 
- install_data(test_data, install_dir: installed_test_bindir)
- install_subdir('test-images', install_dir: installed_test_bindir)
diff --git a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
deleted file mode 100644
index ecf9793b91f6..000000000000
--- a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-findGdkPixbufLoaders() {
-
-    # choose the longest loaders.cache
-    local loadersCache="$1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
-    if [[ -f "$loadersCache" ]]; then
-        if [[ -f "${GDK_PIXBUF_MODULE_FILE-}" ]]; then
-            if (( "$(cat "$loadersCache" | wc -l)" > "$(cat "$GDK_PIXBUF_MODULE_FILE" | wc -l)" )); then
-                export GDK_PIXBUF_MODULE_FILE="$loadersCache"
-            fi
-        else
-            export GDK_PIXBUF_MODULE_FILE="$loadersCache"
-        fi
-    fi
-
-}
-
-addEnvHooks "$targetOffset" findGdkPixbufLoaders
diff --git a/pkgs/development/libraries/gdk-pixbuf/xlib.nix b/pkgs/development/libraries/gdk-pixbuf/xlib.nix
deleted file mode 100644
index 3046f380a410..000000000000
--- a/pkgs/development/libraries/gdk-pixbuf/xlib.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  docbook-xsl-nons,
-  docbook_xml_dtd_43,
-  gtk-doc,
-  gdk-pixbuf,
-  libX11,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gdk-pixbuf-xlib";
-  version = "2.40.2";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "Archive";
-    repo = "gdk-pixbuf-xlib";
-    rev = version;
-    hash = "sha256-b4EUaYzg2NlBMU90dGQivOvkv9KKSzES/ymPqzrelu8=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    docbook-xsl-nons
-    docbook_xml_dtd_43
-    gtk-doc
-  ];
-
-  propagatedBuildInputs = [
-    gdk-pixbuf
-    libX11
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=true"
-  ];
-
-  meta = {
-    description = "Deprecated API for integrating GdkPixbuf with Xlib data types";
-    homepage = "https://gitlab.gnome.org/Archive/gdk-pixbuf-xlib";
-    maintainers = [ ];
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5257d93b3764..0d65151eddc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7019,10 +7019,6 @@ with pkgs;
 
   pangomm_2_42 = callPackage ../development/libraries/pangomm/2.42.nix { };
 
-  gdk-pixbuf = callPackage ../development/libraries/gdk-pixbuf { };
-
-  gdk-pixbuf-xlib = callPackage ../development/libraries/gdk-pixbuf/xlib.nix { };
-
   gtk2 = callPackage ../development/libraries/gtk/2.x.nix { };
 
   gtk2-x11 = gtk2.override {
