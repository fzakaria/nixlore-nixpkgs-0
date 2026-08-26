From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {sysprof,libsysprof-capture}: move to pkgs/by-name
Date: Wed, 26 Aug 2026 20:21:18 +0000
Message-ID: <556824.patch.473fb17f75f8@nixpkgs.nixlore.dev>
In-Reply-To: <556824@nixpkgs.nixlore.dev>
References: <556824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556824/commits/473fb17f75f8669f4d592adeade5c0df18552f6a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysprof/capture.nix           | 37 +++++++
 pkgs/by-name/sy/sysprof/package.nix           | 97 +++++++++++++++++++
 .../tools/profiling/sysprof/capture.nix       | 37 -------
 .../tools/profiling/sysprof/default.nix       | 97 -------------------
 pkgs/os-specific/linux/systemd/README.md      |  2 +-
 pkgs/top-level/all-packages.nix               |  4 +-
 6 files changed, 136 insertions(+), 138 deletions(-)
 create mode 100644 pkgs/by-name/sy/sysprof/capture.nix
 create mode 100644 pkgs/by-name/sy/sysprof/package.nix
 delete mode 100644 pkgs/development/tools/profiling/sysprof/capture.nix
 delete mode 100644 pkgs/development/tools/profiling/sysprof/default.nix

diff --git a/pkgs/by-name/sy/sysprof/capture.nix b/pkgs/by-name/sy/sysprof/capture.nix
new file mode 100644
index 000000000000..cd2bd19fda39
--- /dev/null
+++ b/pkgs/by-name/sy/sysprof/capture.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  meson,
+  ninja,
+  sysprof,
+}:
+
+stdenv.mkDerivation {
+  pname = "libsysprof-capture";
+
+  inherit (sysprof) src version;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  mesonFlags = [
+    "-Dsysprofd=none"
+    "-Dgtk=false"
+    "-Dlibsysprof=false"
+    "-Dhelp=false"
+    "-Dtools=false"
+    "-Dtests=false"
+    "-Dexamples=false"
+    "-Dpolkit-agent=disabled" # only useful for sysprof-cli
+    "-Ddebuginfod=disabled"
+  ];
+
+  meta = sysprof.meta // {
+    description = "Static library for Sysprof capture data generation";
+    license = lib.licenses.bsd2Patent;
+    platforms = lib.platforms.all;
+    pkgConfigModules = [ "sysprof-capture-4" ];
+  };
+}
diff --git a/pkgs/by-name/sy/sysprof/package.nix b/pkgs/by-name/sy/sysprof/package.nix
new file mode 100644
index 000000000000..113fe13becdf
--- /dev/null
+++ b/pkgs/by-name/sy/sysprof/package.nix
@@ -0,0 +1,97 @@
+{
+  stdenv,
+  lib,
+  desktop-file-utils,
+  fetchurl,
+  elfutils,
+  gettext,
+  glib,
+  gtk4,
+  json-glib,
+  itstool,
+  libadwaita,
+  libdex,
+  libpanel,
+  libunwind,
+  libxml2,
+  meson,
+  ninja,
+  pkg-config,
+  polkit,
+  shared-mime-info,
+  systemd,
+  wrapGAppsHook4,
+  gnome,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sysprof";
+  version = "50.0";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/sysprof/${lib.versions.major finalAttrs.version}/sysprof-${finalAttrs.version}.tar.xz";
+    hash = "sha256-qs5E6Q6Q9sNLsvvsjMtHuPgRAwgJeNZXWSh4Q8Mp1To=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gettext
+    itstool
+    libxml2
+    meson
+    ninja
+    pkg-config
+    shared-mime-info
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    elfutils
+    glib
+    gtk4
+    json-glib
+    polkit
+    systemd
+    libadwaita
+    libdex
+    libpanel
+    libunwind
+  ];
+
+  strictDeps = true;
+
+  mesonFlags = [
+    "-Dsystemdunitdir=lib/systemd/system"
+    # In a separate libsysprof-capture package
+    "-Dinstall-static=false"
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "sysprof";
+    };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "System-wide profiler for Linux";
+    homepage = "https://gitlab.gnome.org/GNOME/sysprof";
+    longDescription = ''
+      Sysprof is a sampling CPU profiler for Linux that uses the perf_event_open
+      system call to profile the entire system, not just a single
+      application.  Sysprof handles shared libraries and applications
+      do not need to be recompiled.  In fact they don't even have to
+      be restarted.
+    '';
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/tools/profiling/sysprof/capture.nix b/pkgs/development/tools/profiling/sysprof/capture.nix
deleted file mode 100644
index cd2bd19fda39..000000000000
--- a/pkgs/development/tools/profiling/sysprof/capture.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  stdenv,
-  lib,
-  meson,
-  ninja,
-  sysprof,
-}:
-
-stdenv.mkDerivation {
-  pname = "libsysprof-capture";
-
-  inherit (sysprof) src version;
-
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
-
-  mesonFlags = [
-    "-Dsysprofd=none"
-    "-Dgtk=false"
-    "-Dlibsysprof=false"
-    "-Dhelp=false"
-    "-Dtools=false"
-    "-Dtests=false"
-    "-Dexamples=false"
-    "-Dpolkit-agent=disabled" # only useful for sysprof-cli
-    "-Ddebuginfod=disabled"
-  ];
-
-  meta = sysprof.meta // {
-    description = "Static library for Sysprof capture data generation";
-    license = lib.licenses.bsd2Patent;
-    platforms = lib.platforms.all;
-    pkgConfigModules = [ "sysprof-capture-4" ];
-  };
-}
diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
deleted file mode 100644
index 113fe13becdf..000000000000
--- a/pkgs/development/tools/profiling/sysprof/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  stdenv,
-  lib,
-  desktop-file-utils,
-  fetchurl,
-  elfutils,
-  gettext,
-  glib,
-  gtk4,
-  json-glib,
-  itstool,
-  libadwaita,
-  libdex,
-  libpanel,
-  libunwind,
-  libxml2,
-  meson,
-  ninja,
-  pkg-config,
-  polkit,
-  shared-mime-info,
-  systemd,
-  wrapGAppsHook4,
-  gnome,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sysprof";
-  version = "50.0";
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/sysprof/${lib.versions.major finalAttrs.version}/sysprof-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qs5E6Q6Q9sNLsvvsjMtHuPgRAwgJeNZXWSh4Q8Mp1To=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    gettext
-    itstool
-    libxml2
-    meson
-    ninja
-    pkg-config
-    shared-mime-info
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    elfutils
-    glib
-    gtk4
-    json-glib
-    polkit
-    systemd
-    libadwaita
-    libdex
-    libpanel
-    libunwind
-  ];
-
-  strictDeps = true;
-
-  mesonFlags = [
-    "-Dsystemdunitdir=lib/systemd/system"
-    # In a separate libsysprof-capture package
-    "-Dinstall-static=false"
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "sysprof";
-    };
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "System-wide profiler for Linux";
-    homepage = "https://gitlab.gnome.org/GNOME/sysprof";
-    longDescription = ''
-      Sysprof is a sampling CPU profiler for Linux that uses the perf_event_open
-      system call to profile the entire system, not just a single
-      application.  Sysprof handles shared libraries and applications
-      do not need to be recompiled.  In fact they don't even have to
-      be restarted.
-    '';
-    license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/os-specific/linux/systemd/README.md b/pkgs/os-specific/linux/systemd/README.md
index 41e4f12e9400..70f7e1de4e64 100644
--- a/pkgs/os-specific/linux/systemd/README.md
+++ b/pkgs/os-specific/linux/systemd/README.md
@@ -58,7 +58,7 @@ index 0e2defb6566c..c60c1f201828 100644
 +++ w/pkgs/top-level/all-packages.nix
 @@ -8538,6 +8538,10 @@ with pkgs;
 
-   libsysprof-capture = callPackage ../development/tools/profiling/sysprof/capture.nix { };
+   libsysprof-capture = callPackage ../by-name/sy/sysprof/capture.nix { };
 
 +  systemdTest = callPackage ../../../systemd-changes/pkgs/os-specific/linux/systemd {
 +    # break some cyclic dependencies
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32bb27d6d9b1..0eb84dadaf18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7911,9 +7911,7 @@ with pkgs;
     kernel = null;
   }; # sysdig is a client, for a driver look at linuxPackagesFor
 
-  sysprof = callPackage ../development/tools/profiling/sysprof { };
-
-  libsysprof-capture = callPackage ../development/tools/profiling/sysprof/capture.nix { };
+  libsysprof-capture = callPackage ../by-name/sy/sysprof/capture.nix { };
 
   systemd = callPackage ../os-specific/linux/systemd {
     # break some cyclic dependencies
