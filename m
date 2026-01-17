From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] libhandy{,_0}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:43 +0000
Message-ID: <480855.patch.5762bc6568c9@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/5762bc6568c9421af6097877fe2aa80d7aa0938f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libhandy/package.nix          | 151 ++++++++++++++++++
 pkgs/by-name/li/libhandy_0/package.nix        |  87 ++++++++++
 pkgs/development/libraries/libhandy/0.x.nix   |  86 ----------
 .../libraries/libhandy/default.nix            | 151 ------------------
 pkgs/top-level/all-packages.nix               |   5 -
 5 files changed, 238 insertions(+), 242 deletions(-)
 create mode 100644 pkgs/by-name/li/libhandy/package.nix
 create mode 100644 pkgs/by-name/li/libhandy_0/package.nix
 delete mode 100644 pkgs/development/libraries/libhandy/0.x.nix
 delete mode 100644 pkgs/development/libraries/libhandy/default.nix

diff --git a/pkgs/by-name/li/libhandy/package.nix b/pkgs/by-name/li/libhandy/package.nix
new file mode 100644
index 000000000000..283e598d6a17
--- /dev/null
+++ b/pkgs/by-name/li/libhandy/package.nix
@@ -0,0 +1,151 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  vala,
+  gi-docgen,
+  glib,
+  gsettings-desktop-schemas,
+  gtk3,
+  enableGlade ? false,
+  glade,
+  xvfb-run,
+  gdk-pixbuf,
+  librsvg,
+  libxml2,
+  hicolor-icon-theme,
+  at-spi2-atk,
+  at-spi2-core,
+  gnome,
+  libhandy,
+  runCommand,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libhandy";
+  version = "1.8.3";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ]
+  ++ lib.optionals enableGlade [
+    "glade"
+  ];
+  outputBin = "dev";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/libhandy/${lib.versions.majorMinor version}/libhandy-${version}.tar.xz";
+    hash = "sha256-BbSXIpBz/1V/ELMm4HTFBm+HQ6MC1IIKuXvLXNLasIc=";
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    gi-docgen
+    meson
+    ninja
+    pkg-config
+    vala
+  ]
+  ++ lib.optionals enableGlade [
+    libxml2 # for xmllint
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    gtk3
+  ]
+  ++ lib.optionals enableGlade [
+    glade
+  ];
+
+  nativeCheckInputs = [
+    xvfb-run
+    at-spi2-atk
+    at-spi2-core
+    librsvg
+    hicolor-icon-theme
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+    "-Dglade_catalog=${if enableGlade then "enabled" else "disabled"}"
+  ];
+
+  # Uses define_variable in pkg-config, but we still need it to use the glade output
+  env = {
+    PKG_CONFIG_GLADEUI_2_0_MODULEDIR = "${placeholder "glade"}/lib/glade/modules";
+    PKG_CONFIG_GLADEUI_2_0_CATALOGDIR = "${placeholder "glade"}/share/glade/catalogs";
+  };
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  checkPhase = ''
+    runHook preCheck
+
+    testEnvironment=(
+      # Disable portal since we cannot run it in tests.
+      HDY_DISABLE_PORTAL=1
+
+      "XDG_DATA_DIRS=${
+        lib.concatStringsSep ":" [
+          # HdySettings needs to be initialized from “org.gnome.desktop.interface” GSettings schema when portal is not used for color scheme.
+          # It will not actually be used since the “color-scheme” key will only have been introduced in GNOME 42, falling back to detecting theme name.
+          # See hdy_settings_constructed function in https://gitlab.gnome.org/GNOME/libhandy/-/commit/bb68249b005c445947bfb2bee66c91d0fe9c41a4
+          (glib.getSchemaDataDirPath gsettings-desktop-schemas)
+
+          # Some tests require icons
+          "${hicolor-icon-theme}/share"
+        ]
+      }"
+    )
+    env "''${testEnvironment[@]}" xvfb-run \
+      meson test --print-errorlogs
+
+    runHook postCheck
+  '';
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libhandy";
+      versionPolicy = "odd-unstable";
+    };
+  }
+  // lib.optionalAttrs (!enableGlade) {
+    glade =
+      let
+        libhandyWithGlade = libhandy.override {
+          enableGlade = true;
+        };
+      in
+      runCommand "${libhandy.name}-glade" { } ''
+        cp -r "${libhandyWithGlade.glade}" "$out"
+        chmod -R +w "$out"
+        sed -e "s#${libhandyWithGlade.out}#${libhandy.out}#g" -e "s#${libhandyWithGlade.glade}#$out#g" -i $(find "$out" -type f)
+      '';
+  };
+
+  meta = {
+    changelog = "https://gitlab.gnome.org/GNOME/libhandy/-/tags/${version}";
+    description = "Building blocks for modern adaptive GNOME apps";
+    mainProgram = "handy-1-demo";
+    homepage = "https://gitlab.gnome.org/GNOME/libhandy";
+    license = lib.licenses.lgpl21Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/li/libhandy_0/package.nix b/pkgs/by-name/li/libhandy_0/package.nix
new file mode 100644
index 000000000000..d1ef1ede527f
--- /dev/null
+++ b/pkgs/by-name/li/libhandy_0/package.nix
@@ -0,0 +1,87 @@
+# Needed for apps that still depend on the unstable version of the library (not libhandy-1)
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  vala,
+  gtk-doc,
+  docbook_xsl,
+  docbook_xml_dtd_43,
+  gtk3,
+  gnome-desktop,
+  dbus,
+  xvfb-run,
+  libxml2,
+  hicolor-icon-theme,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libhandy";
+  version = "0.0.13";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+  outputBin = "dev";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = "libhandy";
+    rev = "v${version}";
+    sha256 = "1y23k623sjkldfrdiwfarpchg5mg58smcy1pkgnwfwca15wm1ra5";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    vala
+    libxml2
+    gtk-doc
+    docbook_xsl
+    docbook_xml_dtd_43
+  ];
+  buildInputs = [
+    gnome-desktop
+    gtk3
+    libxml2
+  ];
+  nativeCheckInputs = [
+    dbus
+    xvfb-run
+    hicolor-icon-theme
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+    "-Dglade_catalog=disabled"
+    "-Dintrospection=enabled"
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  checkPhase = ''
+    NO_AT_BRIDGE=1 \
+    XDG_DATA_DIRS="$XDG_DATA_DIRS:${hicolor-icon-theme}/share" \
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus}/share/dbus-1/session.conf \
+      meson test --print-errorlogs
+  '';
+
+  meta = {
+    description = "Library full of GTK widgets for mobile phones";
+    mainProgram = "handy-0.0-demo";
+    homepage = "https://source.puri.sm/Librem5/libhandy";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libhandy/0.x.nix b/pkgs/development/libraries/libhandy/0.x.nix
deleted file mode 100644
index f6976ba19e0b..000000000000
--- a/pkgs/development/libraries/libhandy/0.x.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  vala,
-  gtk-doc,
-  docbook_xsl,
-  docbook_xml_dtd_43,
-  gtk3,
-  gnome-desktop,
-  dbus,
-  xvfb-run,
-  libxml2,
-  hicolor-icon-theme,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libhandy";
-  version = "0.0.13";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-  outputBin = "dev";
-
-  src = fetchFromGitLab {
-    domain = "source.puri.sm";
-    owner = "Librem5";
-    repo = "libhandy";
-    rev = "v${version}";
-    sha256 = "1y23k623sjkldfrdiwfarpchg5mg58smcy1pkgnwfwca15wm1ra5";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-    vala
-    libxml2
-    gtk-doc
-    docbook_xsl
-    docbook_xml_dtd_43
-  ];
-  buildInputs = [
-    gnome-desktop
-    gtk3
-    libxml2
-  ];
-  nativeCheckInputs = [
-    dbus
-    xvfb-run
-    hicolor-icon-theme
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=true"
-    "-Dglade_catalog=disabled"
-    "-Dintrospection=enabled"
-  ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  checkPhase = ''
-    NO_AT_BRIDGE=1 \
-    XDG_DATA_DIRS="$XDG_DATA_DIRS:${hicolor-icon-theme}/share" \
-    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      meson test --print-errorlogs
-  '';
-
-  meta = {
-    description = "Library full of GTK widgets for mobile phones";
-    mainProgram = "handy-0.0-demo";
-    homepage = "https://source.puri.sm/Librem5/libhandy";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/libhandy/default.nix b/pkgs/development/libraries/libhandy/default.nix
deleted file mode 100644
index 283e598d6a17..000000000000
--- a/pkgs/development/libraries/libhandy/default.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  vala,
-  gi-docgen,
-  glib,
-  gsettings-desktop-schemas,
-  gtk3,
-  enableGlade ? false,
-  glade,
-  xvfb-run,
-  gdk-pixbuf,
-  librsvg,
-  libxml2,
-  hicolor-icon-theme,
-  at-spi2-atk,
-  at-spi2-core,
-  gnome,
-  libhandy,
-  runCommand,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libhandy";
-  version = "1.8.3";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ]
-  ++ lib.optionals enableGlade [
-    "glade"
-  ];
-  outputBin = "dev";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libhandy/${lib.versions.majorMinor version}/libhandy-${version}.tar.xz";
-    hash = "sha256-BbSXIpBz/1V/ELMm4HTFBm+HQ6MC1IIKuXvLXNLasIc=";
-  };
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    gobject-introspection
-    gi-docgen
-    meson
-    ninja
-    pkg-config
-    vala
-  ]
-  ++ lib.optionals enableGlade [
-    libxml2 # for xmllint
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    gtk3
-  ]
-  ++ lib.optionals enableGlade [
-    glade
-  ];
-
-  nativeCheckInputs = [
-    xvfb-run
-    at-spi2-atk
-    at-spi2-core
-    librsvg
-    hicolor-icon-theme
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=true"
-    "-Dglade_catalog=${if enableGlade then "enabled" else "disabled"}"
-  ];
-
-  # Uses define_variable in pkg-config, but we still need it to use the glade output
-  env = {
-    PKG_CONFIG_GLADEUI_2_0_MODULEDIR = "${placeholder "glade"}/lib/glade/modules";
-    PKG_CONFIG_GLADEUI_2_0_CATALOGDIR = "${placeholder "glade"}/share/glade/catalogs";
-  };
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  checkPhase = ''
-    runHook preCheck
-
-    testEnvironment=(
-      # Disable portal since we cannot run it in tests.
-      HDY_DISABLE_PORTAL=1
-
-      "XDG_DATA_DIRS=${
-        lib.concatStringsSep ":" [
-          # HdySettings needs to be initialized from “org.gnome.desktop.interface” GSettings schema when portal is not used for color scheme.
-          # It will not actually be used since the “color-scheme” key will only have been introduced in GNOME 42, falling back to detecting theme name.
-          # See hdy_settings_constructed function in https://gitlab.gnome.org/GNOME/libhandy/-/commit/bb68249b005c445947bfb2bee66c91d0fe9c41a4
-          (glib.getSchemaDataDirPath gsettings-desktop-schemas)
-
-          # Some tests require icons
-          "${hicolor-icon-theme}/share"
-        ]
-      }"
-    )
-    env "''${testEnvironment[@]}" xvfb-run \
-      meson test --print-errorlogs
-
-    runHook postCheck
-  '';
-
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libhandy";
-      versionPolicy = "odd-unstable";
-    };
-  }
-  // lib.optionalAttrs (!enableGlade) {
-    glade =
-      let
-        libhandyWithGlade = libhandy.override {
-          enableGlade = true;
-        };
-      in
-      runCommand "${libhandy.name}-glade" { } ''
-        cp -r "${libhandyWithGlade.glade}" "$out"
-        chmod -R +w "$out"
-        sed -e "s#${libhandyWithGlade.out}#${libhandy.out}#g" -e "s#${libhandyWithGlade.glade}#$out#g" -i $(find "$out" -type f)
-      '';
-  };
-
-  meta = {
-    changelog = "https://gitlab.gnome.org/GNOME/libhandy/-/tags/${version}";
-    description = "Building blocks for modern adaptive GNOME apps";
-    mainProgram = "handy-1-demo";
-    homepage = "https://gitlab.gnome.org/GNOME/libhandy";
-    license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8183fc0f6bef..b8e8ca599ae0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3082,11 +3082,6 @@ with pkgs;
     ;
   lerna = lerna_8;
 
-  libhandy = callPackage ../development/libraries/libhandy { };
-
-  # Needed for apps that still depend on the unstable version of the library (not libhandy-1)
-  libhandy_0 = callPackage ../development/libraries/libhandy/0.x.nix { };
-
   libint = callPackage ../development/libraries/libint { };
   libintPsi4 = callPackage ../development/libraries/libint {
     enableFortran = false;
