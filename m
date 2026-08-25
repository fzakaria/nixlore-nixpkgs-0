From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evolution{,WithPlugins}: move to pkgs/by-name
Date: Tue, 25 Aug 2026 20:52:46 +0000
Message-ID: <556534.patch.b07e33a3c21e@nixpkgs.nixlore.dev>
In-Reply-To: <556534@nixpkgs.nixlore.dev>
References: <556534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556534/commits/b07e33a3c21ec5484d8a35fabca257cf17f7e316
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../evolution/evolution/default.nix           | 160 ------------------
 .../evolution/evolution/wrapper.nix           |  47 -----
 pkgs/by-name/ev/evolution/package.nix         | 160 ++++++++++++++++++
 pkgs/by-name/ev/evolution/with-plugins.nix    |  52 ++++++
 pkgs/top-level/all-packages.nix               |  10 +-
 5 files changed, 213 insertions(+), 216 deletions(-)
 delete mode 100644 pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
 delete mode 100644 pkgs/applications/networking/mailreaders/evolution/evolution/wrapper.nix
 create mode 100644 pkgs/by-name/ev/evolution/package.nix
 create mode 100644 pkgs/by-name/ev/evolution/with-plugins.nix

diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
deleted file mode 100644
index 535c9214dbee..000000000000
--- a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
+++ /dev/null
@@ -1,160 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  ninja,
-  intltool,
-  fetchurl,
-  libxml2,
-  webkitgtk_4_1,
-  highlight,
-  pkg-config,
-  gtk3,
-  glib,
-  libnotify,
-  libpst,
-  gspell,
-  evolution-data-server,
-  libgweather,
-  glib-networking,
-  gsettings-desktop-schemas,
-  wrapGAppsHook3,
-  itstool,
-  shared-mime-info,
-  libical,
-  db,
-  sqlite,
-  adwaita-icon-theme,
-  gnome,
-  gnome-desktop,
-  librsvg,
-  gdk-pixbuf,
-  libsecret,
-  nss,
-  nspr,
-  icu,
-  libcanberra-gtk3,
-  geocode-glib_2,
-  cmark,
-  bogofilter,
-  gst_all_1,
-  procps,
-  p11-kit,
-  openldap,
-  spamassassin,
-  gnutar,
-  gzip,
-  xz,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "evolution";
-  version = "3.60.2";
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/evolution/${lib.versions.majorMinor finalAttrs.version}/evolution-${finalAttrs.version}.tar.xz";
-    hash = "sha256-IYpJ+lBoFV29vTWjDRCi8jfHJGX7HQ4Kp4iJ8DnC7Y8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    intltool
-    itstool
-    libxml2
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    adwaita-icon-theme
-    bogofilter
-    db
-    evolution-data-server
-    gdk-pixbuf
-    glib
-    glib-networking
-    gnome-desktop
-    gsettings-desktop-schemas
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
-    gtk3
-    gspell
-    highlight
-    icu
-    libcanberra-gtk3
-    geocode-glib_2
-    cmark
-    libgweather
-    libical
-    libnotify
-    libpst
-    librsvg
-    libsecret
-    nspr
-    nss
-    openldap
-    p11-kit
-    procps
-    shared-mime-info
-    sqlite
-    webkitgtk_4_1
-  ];
-
-  propagatedUserEnvPkgs = [
-    evolution-data-server
-  ];
-
-  cmakeFlags = [
-    "-DENABLE_AUTOAR=OFF"
-    "-DENABLE_YTNEF=OFF"
-    "-DWITH_SPAMASSASSIN=${spamassassin}/bin/spamassassin"
-    "-DWITH_SA_LEARN=${spamassassin}/bin/sa-learn"
-    "-DWITH_BOGOFILTER=${bogofilter}/bin/bogofilter"
-    "-DWITH_OPENLDAP=${openldap}"
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${
-        lib.makeBinPath [
-          gnutar
-          gzip
-          xz
-        ]
-      }"
-    )
-  '';
-
-  requiredSystemFeatures = [
-    "big-parallel"
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "evolution";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  env = {
-    PKG_CONFIG_CAMEL_1_2_CAMEL_PROVIDERDIR = "${placeholder "out"}/lib/evolution-data-server/camel-providers";
-    PKG_CONFIG_LIBEDATASERVERUI_1_2_UIMODULEDIR = "${placeholder "out"}/lib/evolution-data-server/ui-modules";
-  };
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/GNOME/evolution";
-    description = "Personal information management application that provides integrated mail, calendaring and address book functionality";
-    mainProgram = "evolution";
-    teams = [ lib.teams.gnome ];
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/wrapper.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/wrapper.nix
deleted file mode 100644
index a1e3e525b4ce..000000000000
--- a/pkgs/applications/networking/mailreaders/evolution/evolution/wrapper.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  makeWrapper,
-  symlinkJoin,
-  evolution-data-server,
-  plugins,
-}:
-
-symlinkJoin {
-  name = "evolution-with-plugins";
-  paths = [ evolution-data-server ] ++ plugins;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    declare -a schemas;
-    for plugin in ${toString plugins}; do
-      for schema in $plugin/share/gsettings-schemas/*; do
-        schemas+=($schema);
-      done
-    done
-    for i in $out/bin/* $out/libexec/**; do
-    if [ ! -d $i ]; then
-      echo wrapping $i
-      wrapProgram $i --set EDS_EXTRA_PREFIXES "${lib.concatStringsSep ":" plugins}" --prefix XDG_DATA_DIRS : "''${schemas[@]}"
-    fi
-    done
-
-    fixSymlink () {
-     local link=$1
-     local target=$(readlink $link);
-     local newtarget=$(sed "s@${builtins.storeDir}/[^/]*/@$out/@" <<< "$target")
-     if [[ $target != $newtarget ]] && [[ -d $newtarget ]]; then
-       echo fixing link to point to $newtarget instead of $target
-       rm $link
-       ln -s $newtarget $link
-     fi
-    }
-
-    fixSymlink $out/share/dbus-1/service
-    fixSymlink $out/lib/systemd/user
-    for i in $out/share/dbus-1/services/*.service $out/lib/systemd/user/*.service; do
-      echo fixing service file $i to point to $out
-      sed -i "s@${builtins.storeDir}/[^/]*/@$out/@" $i
-    done
-  '';
-}
diff --git a/pkgs/by-name/ev/evolution/package.nix b/pkgs/by-name/ev/evolution/package.nix
new file mode 100644
index 000000000000..535c9214dbee
--- /dev/null
+++ b/pkgs/by-name/ev/evolution/package.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  intltool,
+  fetchurl,
+  libxml2,
+  webkitgtk_4_1,
+  highlight,
+  pkg-config,
+  gtk3,
+  glib,
+  libnotify,
+  libpst,
+  gspell,
+  evolution-data-server,
+  libgweather,
+  glib-networking,
+  gsettings-desktop-schemas,
+  wrapGAppsHook3,
+  itstool,
+  shared-mime-info,
+  libical,
+  db,
+  sqlite,
+  adwaita-icon-theme,
+  gnome,
+  gnome-desktop,
+  librsvg,
+  gdk-pixbuf,
+  libsecret,
+  nss,
+  nspr,
+  icu,
+  libcanberra-gtk3,
+  geocode-glib_2,
+  cmark,
+  bogofilter,
+  gst_all_1,
+  procps,
+  p11-kit,
+  openldap,
+  spamassassin,
+  gnutar,
+  gzip,
+  xz,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "evolution";
+  version = "3.60.2";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/evolution/${lib.versions.majorMinor finalAttrs.version}/evolution-${finalAttrs.version}.tar.xz";
+    hash = "sha256-IYpJ+lBoFV29vTWjDRCi8jfHJGX7HQ4Kp4iJ8DnC7Y8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    intltool
+    itstool
+    libxml2
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    adwaita-icon-theme
+    bogofilter
+    db
+    evolution-data-server
+    gdk-pixbuf
+    glib
+    glib-networking
+    gnome-desktop
+    gsettings-desktop-schemas
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    gtk3
+    gspell
+    highlight
+    icu
+    libcanberra-gtk3
+    geocode-glib_2
+    cmark
+    libgweather
+    libical
+    libnotify
+    libpst
+    librsvg
+    libsecret
+    nspr
+    nss
+    openldap
+    p11-kit
+    procps
+    shared-mime-info
+    sqlite
+    webkitgtk_4_1
+  ];
+
+  propagatedUserEnvPkgs = [
+    evolution-data-server
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_AUTOAR=OFF"
+    "-DENABLE_YTNEF=OFF"
+    "-DWITH_SPAMASSASSIN=${spamassassin}/bin/spamassassin"
+    "-DWITH_SA_LEARN=${spamassassin}/bin/sa-learn"
+    "-DWITH_BOGOFILTER=${bogofilter}/bin/bogofilter"
+    "-DWITH_OPENLDAP=${openldap}"
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${
+        lib.makeBinPath [
+          gnutar
+          gzip
+          xz
+        ]
+      }"
+    )
+  '';
+
+  requiredSystemFeatures = [
+    "big-parallel"
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "evolution";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  env = {
+    PKG_CONFIG_CAMEL_1_2_CAMEL_PROVIDERDIR = "${placeholder "out"}/lib/evolution-data-server/camel-providers";
+    PKG_CONFIG_LIBEDATASERVERUI_1_2_UIMODULEDIR = "${placeholder "out"}/lib/evolution-data-server/ui-modules";
+  };
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/GNOME/evolution";
+    description = "Personal information management application that provides integrated mail, calendaring and address book functionality";
+    mainProgram = "evolution";
+    teams = [ lib.teams.gnome ];
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ev/evolution/with-plugins.nix b/pkgs/by-name/ev/evolution/with-plugins.nix
new file mode 100644
index 000000000000..2cbdb6a537a9
--- /dev/null
+++ b/pkgs/by-name/ev/evolution/with-plugins.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  makeWrapper,
+  symlinkJoin,
+  evolution,
+  evolution-data-server,
+  evolution-ews,
+  plugins ? [
+    evolution
+    evolution-ews
+  ],
+}:
+
+symlinkJoin {
+  name = "evolution-with-plugins";
+  paths = [ evolution-data-server ] ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    declare -a schemas;
+    for plugin in ${toString plugins}; do
+      for schema in $plugin/share/gsettings-schemas/*; do
+        schemas+=($schema);
+      done
+    done
+    for i in $out/bin/* $out/libexec/**; do
+    if [ ! -d $i ]; then
+      echo wrapping $i
+      wrapProgram $i --set EDS_EXTRA_PREFIXES "${lib.concatStringsSep ":" plugins}" --prefix XDG_DATA_DIRS : "''${schemas[@]}"
+    fi
+    done
+
+    fixSymlink () {
+     local link=$1
+     local target=$(readlink $link);
+     local newtarget=$(sed "s@${builtins.storeDir}/[^/]*/@$out/@" <<< "$target")
+     if [[ $target != $newtarget ]] && [[ -d $newtarget ]]; then
+       echo fixing link to point to $newtarget instead of $target
+       rm $link
+       ln -s $newtarget $link
+     fi
+    }
+
+    fixSymlink $out/share/dbus-1/service
+    fixSymlink $out/lib/systemd/user
+    for i in $out/share/dbus-1/services/*.service $out/lib/systemd/user/*.service; do
+      echo fixing service file $i to point to $out
+      sed -i "s@${builtins.storeDir}/[^/]*/@$out/@" $i
+    done
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e7726cb782c..78e53f042f03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8474,15 +8474,7 @@ with pkgs;
     withGtk3 = false;
     withGtk4 = true;
   };
-  evolution = callPackage ../applications/networking/mailreaders/evolution/evolution { };
-  evolutionWithPlugins =
-    callPackage ../applications/networking/mailreaders/evolution/evolution/wrapper.nix
-      {
-        plugins = [
-          evolution
-          evolution-ews
-        ];
-      };
+  evolutionWithPlugins = callPackage ../by-name/ev/evolution/with-plugins.nix { };
 
   firewalld-gui = firewalld.override { withGui = true; };
 
