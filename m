From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/52] mate.panel{,-with-applets}: move to top-level
Date: Sun, 08 Feb 2026 21:25:30 +0000
Message-ID: <488488.patch.b558b7a520af@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/b558b7a520af677dbb70cc045679c525870c5dd2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-panel-with-applets/package.nix    |  70 +++++++++++
 pkgs/by-name/ma/mate-panel/package.nix        | 117 ++++++++++++++++++
 pkgs/desktops/mate/default.nix                |   4 +-
 pkgs/desktops/mate/mate-panel/default.nix     | 117 ------------------
 .../desktops/mate/mate-panel/with-applets.nix |  70 -----------
 5 files changed, 189 insertions(+), 189 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-panel-with-applets/package.nix
 create mode 100644 pkgs/by-name/ma/mate-panel/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-panel/default.nix
 delete mode 100644 pkgs/desktops/mate/mate-panel/with-applets.nix

diff --git a/pkgs/by-name/ma/mate-panel-with-applets/package.nix b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
new file mode 100644
index 000000000000..b63e6d7a886b
--- /dev/null
+++ b/pkgs/by-name/ma/mate-panel-with-applets/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  glib,
+  wrapGAppsHook3,
+  lndir,
+  marco,
+  mate-panel,
+  panelApplets,
+  applets ? [ ],
+  useDefaultApplets ? true,
+}:
+
+let
+  selectedApplets = applets ++ (lib.optionals useDefaultApplets panelApplets);
+in
+stdenv.mkDerivation {
+  pname = "${mate-panel.pname}-with-applets";
+  inherit (mate-panel) version outputs;
+
+  src = null;
+
+  paths = [
+    mate-panel.out
+    mate-panel.man
+  ]
+  ++ selectedApplets;
+  passAsFile = [ "paths" ];
+
+  nativeBuildInputs = [
+    glib
+    wrapGAppsHook3
+  ];
+
+  buildInputs =
+    lib.forEach selectedApplets (x: x.buildInputs)
+    ++ selectedApplets
+    ++ [ mate-panel ]
+    ++ mate-panel.buildInputs
+    ++ mate-panel.propagatedBuildInputs;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    for i in $(cat $pathsPath); do
+      ${lndir}/bin/lndir -silent $i $out
+    done
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set MATE_PANEL_APPLETS_DIR "$out/share/mate-panel/applets"
+      --set MATE_PANEL_EXTRA_MODULES "$out/lib/mate-panel/applets"
+      # Workspace switcher settings
+      --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath marco}"
+    )
+  '';
+
+  inherit (mate-panel) meta;
+}
diff --git a/pkgs/by-name/ma/mate-panel/package.nix b/pkgs/by-name/ma/mate-panel/package.nix
new file mode 100644
index 000000000000..b7254ad1181b
--- /dev/null
+++ b/pkgs/by-name/ma/mate-panel/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  gtk-doc,
+  itstool,
+  glib,
+  gtk-layer-shell,
+  gtk3,
+  libmateweather,
+  libwnck,
+  librsvg,
+  libxml2,
+  dconf,
+  dconf-editor,
+  mate-common,
+  mate-desktop,
+  mate-menus,
+  hicolor-icon-theme,
+  wayland,
+  gobject-introspection,
+  wrapGAppsHook3,
+  yelp-tools,
+  marco,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-panel";
+  version = "1.28.7";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-panel";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-8GS6JY5kS2YKscItAo8dzudgkZeG51JsSBUj0EfLiZQ=";
+  };
+
+  nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
+    gobject-introspection
+    gettext
+    gtk-doc
+    itstool
+    libxml2 # xmllint
+    mate-common # mate-common.m4 macros
+    pkg-config
+    wrapGAppsHook3
+    yelp-tools
+  ];
+
+  buildInputs = [
+    gtk-layer-shell
+    libmateweather
+    libwnck
+    librsvg
+    dconf
+    mate-desktop
+    mate-menus
+    hicolor-icon-theme
+    wayland
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gtk3
+    # Optionally for the ca.desrt.dconf-editor.Settings schema
+    # This is propagated for mate_panel_applet_settings_new and applet's wrapGAppsHook3
+    dconf-editor
+  ];
+
+  # Needed for Wayland support.
+  configureFlags = [ "--with-in-process-applets=all" ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  makeFlags = [
+    "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0/"
+    "INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0"
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # Workspace switcher settings, works only when passed after gtk3 schemas in the wrapper for some reason
+      --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath marco}"
+    )
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "MATE panel";
+    homepage = "https://github.com/mate-desktop/mate-panel";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+      fdl11Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 88a9375640fb..7501da0d515a 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -21,8 +21,6 @@ let
           url = if url == null then "https://git.mate-desktop.org/${pname}" else url;
         };
 
-      mate-panel = callPackage ./mate-panel { };
-      mate-panel-with-applets = callPackage ./mate-panel/with-applets.nix { };
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
@@ -127,4 +125,6 @@ lib.makeScope pkgs.newScope packages
   caja-extensions = lib.warnOnInstantiate "‘mate.caja-extensions’ was moved to top-level. Please use ‘pkgs.caja-extensions’ directly" pkgs.caja-extensions; # Added on 2026-02-08
   caja = lib.warnOnInstantiate "‘mate.caja’ was moved to top-level. Please use ‘pkgs.caja’ directly" pkgs.caja; # Added on 2026-02-08
   caja-with-extensions = lib.warnOnInstantiate "‘mate.caja-with-extensions’ was moved to top-level. Please use ‘pkgs.caja-with-extensions’ directly" pkgs.caja-with-extensions; # Added on 2026-02-08
+  mate-panel = lib.warnOnInstantiate "‘mate.mate-panel’ was moved to top-level. Please use ‘pkgs.mate-panel’ directly" pkgs.mate-panel; # Added on 2026-02-08
+  mate-panel-with-applets = lib.warnOnInstantiate "‘mate.mate-panel-with-applets’ was moved to top-level. Please use ‘pkgs.mate-panel-with-applets’ directly" pkgs.mate-panel-with-applets; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-panel/default.nix b/pkgs/desktops/mate/mate-panel/default.nix
deleted file mode 100644
index b7254ad1181b..000000000000
--- a/pkgs/desktops/mate/mate-panel/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf-archive,
-  autoreconfHook,
-  pkg-config,
-  gettext,
-  gtk-doc,
-  itstool,
-  glib,
-  gtk-layer-shell,
-  gtk3,
-  libmateweather,
-  libwnck,
-  librsvg,
-  libxml2,
-  dconf,
-  dconf-editor,
-  mate-common,
-  mate-desktop,
-  mate-menus,
-  hicolor-icon-theme,
-  wayland,
-  gobject-introspection,
-  wrapGAppsHook3,
-  yelp-tools,
-  marco,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-panel";
-  version = "1.28.7";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "mate-panel";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-8GS6JY5kS2YKscItAo8dzudgkZeG51JsSBUj0EfLiZQ=";
-  };
-
-  nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
-    gobject-introspection
-    gettext
-    gtk-doc
-    itstool
-    libxml2 # xmllint
-    mate-common # mate-common.m4 macros
-    pkg-config
-    wrapGAppsHook3
-    yelp-tools
-  ];
-
-  buildInputs = [
-    gtk-layer-shell
-    libmateweather
-    libwnck
-    librsvg
-    dconf
-    mate-desktop
-    mate-menus
-    hicolor-icon-theme
-    wayland
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    gtk3
-    # Optionally for the ca.desrt.dconf-editor.Settings schema
-    # This is propagated for mate_panel_applet_settings_new and applet's wrapGAppsHook3
-    dconf-editor
-  ];
-
-  # Needed for Wayland support.
-  configureFlags = [ "--with-in-process-applets=all" ];
-
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  makeFlags = [
-    "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0/"
-    "INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0"
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # Workspace switcher settings, works only when passed after gtk3 schemas in the wrapper for some reason
-      --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath marco}"
-    )
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "MATE panel";
-    homepage = "https://github.com/mate-desktop/mate-panel";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-      fdl11Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
diff --git a/pkgs/desktops/mate/mate-panel/with-applets.nix b/pkgs/desktops/mate/mate-panel/with-applets.nix
deleted file mode 100644
index b63e6d7a886b..000000000000
--- a/pkgs/desktops/mate/mate-panel/with-applets.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  stdenv,
-  lib,
-  glib,
-  wrapGAppsHook3,
-  lndir,
-  marco,
-  mate-panel,
-  panelApplets,
-  applets ? [ ],
-  useDefaultApplets ? true,
-}:
-
-let
-  selectedApplets = applets ++ (lib.optionals useDefaultApplets panelApplets);
-in
-stdenv.mkDerivation {
-  pname = "${mate-panel.pname}-with-applets";
-  inherit (mate-panel) version outputs;
-
-  src = null;
-
-  paths = [
-    mate-panel.out
-    mate-panel.man
-  ]
-  ++ selectedApplets;
-  passAsFile = [ "paths" ];
-
-  nativeBuildInputs = [
-    glib
-    wrapGAppsHook3
-  ];
-
-  buildInputs =
-    lib.forEach selectedApplets (x: x.buildInputs)
-    ++ selectedApplets
-    ++ [ mate-panel ]
-    ++ mate-panel.buildInputs
-    ++ mate-panel.propagatedBuildInputs;
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    for i in $(cat $pathsPath); do
-      ${lndir}/bin/lndir -silent $i $out
-    done
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --set MATE_PANEL_APPLETS_DIR "$out/share/mate-panel/applets"
-      --set MATE_PANEL_EXTRA_MODULES "$out/lib/mate-panel/applets"
-      # Workspace switcher settings
-      --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath marco}"
-    )
-  '';
-
-  inherit (mate-panel) meta;
-}
