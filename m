From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] gtkmm{2,3,4}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:15 +0000
Message-ID: <480855.patch.b6cc7f21ec62@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/b6cc7f21ec62ed3834cda080001fa711bd6d2271
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gt/gtkmm2/package.nix       | 61 +++++++++++++++
 pkgs/by-name/gt/gtkmm3/package.nix       | 84 ++++++++++++++++++++
 pkgs/by-name/gt/gtkmm4/package.nix       | 98 ++++++++++++++++++++++++
 pkgs/development/libraries/gtkmm/2.x.nix | 61 ---------------
 pkgs/development/libraries/gtkmm/3.x.nix | 84 --------------------
 pkgs/development/libraries/gtkmm/4.x.nix | 98 ------------------------
 pkgs/top-level/all-packages.nix          |  4 -
 7 files changed, 243 insertions(+), 247 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtkmm2/package.nix
 create mode 100644 pkgs/by-name/gt/gtkmm3/package.nix
 create mode 100644 pkgs/by-name/gt/gtkmm4/package.nix
 delete mode 100644 pkgs/development/libraries/gtkmm/2.x.nix
 delete mode 100644 pkgs/development/libraries/gtkmm/3.x.nix
 delete mode 100644 pkgs/development/libraries/gtkmm/4.x.nix

diff --git a/pkgs/by-name/gt/gtkmm2/package.nix b/pkgs/by-name/gt/gtkmm2/package.nix
new file mode 100644
index 000000000000..02da63e96792
--- /dev/null
+++ b/pkgs/by-name/gt/gtkmm2/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gtk2,
+  glibmm,
+  cairomm,
+  pangomm,
+  atkmm,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtkmm";
+  version = "2.24.5";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gtkmm/${lib.versions.majorMinor version}/gtkmm-${version}.tar.xz";
+    sha256 = "0680a53b7bf90b4e4bf444d1d89e6df41c777e0bacc96e9c09fc4dd2f5fe6b72";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  propagatedBuildInputs = [
+    glibmm
+    gtk2
+    atkmm
+    cairomm
+    pangomm
+  ];
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "C++ interface to the GTK graphical user interface library";
+
+    longDescription = ''
+      gtkmm is the official C++ interface for the popular GUI library
+      GTK.  Highlights include typesafe callbacks, and a
+      comprehensive set of widgets that are easily extensible via
+      inheritance.  You can create user interfaces either in code or
+      with the Glade User Interface designer, using libglademm.
+      There's extensive documentation, including API reference and a
+      tutorial.
+    '';
+
+    homepage = "https://gtkmm.org/";
+
+    license = lib.licenses.lgpl2Plus;
+
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/gt/gtkmm3/package.nix b/pkgs/by-name/gt/gtkmm3/package.nix
new file mode 100644
index 000000000000..d261bd1ef552
--- /dev/null
+++ b/pkgs/by-name/gt/gtkmm3/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  meson,
+  ninja,
+  python3,
+  gtk3,
+  glibmm,
+  cairomm,
+  pangomm,
+  atkmm,
+  libepoxy,
+  gnome,
+  glib,
+  gdk-pixbuf,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtkmm";
+  version = "3.24.10";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gtkmm/${lib.versions.majorMinor version}/gtkmm-${version}.tar.xz";
+    sha256 = "erfiJmgIcW4mw5kkrOH7RtqGwX7znZiWJMQjFLMrWnY=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    python3
+    glib
+    gdk-pixbuf # for gdk-pixbuf-pixdata
+  ];
+  buildInputs = [ libepoxy ];
+
+  propagatedBuildInputs = [
+    glibmm
+    gtk3
+    atkmm
+    cairomm
+    pangomm
+  ];
+
+  # https://bugzilla.gnome.org/show_bug.cgi?id=764521
+  doCheck = false;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gtkmm";
+      attrPath = "gtkmm3";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "C++ interface to the GTK graphical user interface library";
+
+    longDescription = ''
+      gtkmm is the official C++ interface for the popular GUI library
+      GTK.  Highlights include typesafe callbacks, and a
+      comprehensive set of widgets that are easily extensible via
+      inheritance.  You can create user interfaces either in code or
+      with the Glade User Interface designer, using libglademm.
+      There's extensive documentation, including API reference and a
+      tutorial.
+    '';
+
+    homepage = "https://gtkmm.gnome.org/";
+
+    license = lib.licenses.lgpl2Plus;
+
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/gt/gtkmm4/package.nix b/pkgs/by-name/gt/gtkmm4/package.nix
new file mode 100644
index 000000000000..2a426090e29d
--- /dev/null
+++ b/pkgs/by-name/gt/gtkmm4/package.nix
@@ -0,0 +1,98 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  meson,
+  ninja,
+  python3,
+  gtk4,
+  glib,
+  glibmm_2_68,
+  cairomm_1_16,
+  pangomm_2_48,
+  libepoxy,
+  gnome,
+  makeFontsConf,
+  xvfb-run,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtkmm";
+  version = "4.20.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gtkmm/${lib.versions.majorMinor version}/gtkmm-${version}.tar.xz";
+    hash = "sha256-2q2b+bcPkJdfkXgfx6ZWySOpE3QmH1dsiDzTrr1ZyDM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    python3
+    glib # glib-compile-resources
+  ];
+
+  buildInputs = [
+    libepoxy
+  ];
+
+  propagatedBuildInputs = [
+    glibmm_2_68
+    gtk4
+    cairomm_1_16
+    pangomm_2_48
+  ];
+
+  nativeCheckInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    xvfb-run
+  ];
+
+  # Tests require fontconfig.
+  FONTCONFIG_FILE = makeFontsConf {
+    fontDirectories = [ ];
+  };
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "xvfb-run -s '-screen 0 800x600x24'"} \
+      meson test --print-errorlogs
+
+    runHook postCheck
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gtkmm";
+      attrPath = "gtkmm4";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    description = "C++ interface to the GTK graphical user interface library";
+    longDescription = ''
+      gtkmm is the official C++ interface for the popular GUI library
+      GTK.  Highlights include typesafe callbacks, and a
+      comprehensive set of widgets that are easily extensible via
+      inheritance.  You can create user interfaces either in code or
+      with the Glade User Interface designer, using libglademm.
+      There's extensive documentation, including API reference and a
+      tutorial.
+    '';
+    homepage = "https://gtkmm.org/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/gtkmm/2.x.nix b/pkgs/development/libraries/gtkmm/2.x.nix
deleted file mode 100644
index 02da63e96792..000000000000
--- a/pkgs/development/libraries/gtkmm/2.x.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtk2,
-  glibmm,
-  cairomm,
-  pangomm,
-  atkmm,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtkmm";
-  version = "2.24.5";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtkmm/${lib.versions.majorMinor version}/gtkmm-${version}.tar.xz";
-    sha256 = "0680a53b7bf90b4e4bf444d1d89e6df41c777e0bacc96e9c09fc4dd2f5fe6b72";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  propagatedBuildInputs = [
-    glibmm
-    gtk2
-    atkmm
-    cairomm
-    pangomm
-  ];
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "C++ interface to the GTK graphical user interface library";
-
-    longDescription = ''
-      gtkmm is the official C++ interface for the popular GUI library
-      GTK.  Highlights include typesafe callbacks, and a
-      comprehensive set of widgets that are easily extensible via
-      inheritance.  You can create user interfaces either in code or
-      with the Glade User Interface designer, using libglademm.
-      There's extensive documentation, including API reference and a
-      tutorial.
-    '';
-
-    homepage = "https://gtkmm.org/";
-
-    license = lib.licenses.lgpl2Plus;
-
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/gtkmm/3.x.nix b/pkgs/development/libraries/gtkmm/3.x.nix
deleted file mode 100644
index d261bd1ef552..000000000000
--- a/pkgs/development/libraries/gtkmm/3.x.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  python3,
-  gtk3,
-  glibmm,
-  cairomm,
-  pangomm,
-  atkmm,
-  libepoxy,
-  gnome,
-  glib,
-  gdk-pixbuf,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtkmm";
-  version = "3.24.10";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtkmm/${lib.versions.majorMinor version}/gtkmm-${version}.tar.xz";
-    sha256 = "erfiJmgIcW4mw5kkrOH7RtqGwX7znZiWJMQjFLMrWnY=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    python3
-    glib
-    gdk-pixbuf # for gdk-pixbuf-pixdata
-  ];
-  buildInputs = [ libepoxy ];
-
-  propagatedBuildInputs = [
-    glibmm
-    gtk3
-    atkmm
-    cairomm
-    pangomm
-  ];
-
-  # https://bugzilla.gnome.org/show_bug.cgi?id=764521
-  doCheck = false;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gtkmm";
-      attrPath = "gtkmm3";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "C++ interface to the GTK graphical user interface library";
-
-    longDescription = ''
-      gtkmm is the official C++ interface for the popular GUI library
-      GTK.  Highlights include typesafe callbacks, and a
-      comprehensive set of widgets that are easily extensible via
-      inheritance.  You can create user interfaces either in code or
-      with the Glade User Interface designer, using libglademm.
-      There's extensive documentation, including API reference and a
-      tutorial.
-    '';
-
-    homepage = "https://gtkmm.gnome.org/";
-
-    license = lib.licenses.lgpl2Plus;
-
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/gtkmm/4.x.nix b/pkgs/development/libraries/gtkmm/4.x.nix
deleted file mode 100644
index 2a426090e29d..000000000000
--- a/pkgs/development/libraries/gtkmm/4.x.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  python3,
-  gtk4,
-  glib,
-  glibmm_2_68,
-  cairomm_1_16,
-  pangomm_2_48,
-  libepoxy,
-  gnome,
-  makeFontsConf,
-  xvfb-run,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtkmm";
-  version = "4.20.0";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gtkmm/${lib.versions.majorMinor version}/gtkmm-${version}.tar.xz";
-    hash = "sha256-2q2b+bcPkJdfkXgfx6ZWySOpE3QmH1dsiDzTrr1ZyDM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    python3
-    glib # glib-compile-resources
-  ];
-
-  buildInputs = [
-    libepoxy
-  ];
-
-  propagatedBuildInputs = [
-    glibmm_2_68
-    gtk4
-    cairomm_1_16
-    pangomm_2_48
-  ];
-
-  nativeCheckInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    xvfb-run
-  ];
-
-  # Tests require fontconfig.
-  FONTCONFIG_FILE = makeFontsConf {
-    fontDirectories = [ ];
-  };
-
-  doCheck = true;
-
-  checkPhase = ''
-    runHook preCheck
-
-    ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "xvfb-run -s '-screen 0 800x600x24'"} \
-      meson test --print-errorlogs
-
-    runHook postCheck
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gtkmm";
-      attrPath = "gtkmm4";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "C++ interface to the GTK graphical user interface library";
-    longDescription = ''
-      gtkmm is the official C++ interface for the popular GUI library
-      GTK.  Highlights include typesafe callbacks, and a
-      comprehensive set of widgets that are easily extensible via
-      inheritance.  You can create user interfaces either in code or
-      with the Glade User Interface designer, using libglademm.
-      There's extensive documentation, including API reference and a
-      tutorial.
-    '';
-    homepage = "https://gtkmm.org/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ raskin ];
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67d586801fac..6545a0727f87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7002,10 +7002,6 @@ with pkgs;
     x11Support = true;
   };
 
-  gtkmm2 = callPackage ../development/libraries/gtkmm/2.x.nix { };
-  gtkmm3 = callPackage ../development/libraries/gtkmm/3.x.nix { };
-  gtkmm4 = callPackage ../development/libraries/gtkmm/4.x.nix { };
-
   gtk-sharp-2_0 = callPackage ../development/libraries/gtk-sharp/2.0.nix { };
 
   gtk-sharp-3_0 = callPackage ../development/libraries/gtk-sharp/3.0.nix { };
