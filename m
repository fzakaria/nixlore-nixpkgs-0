From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] libgnome-games-support{,_2_0}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:35 +0000
Message-ID: <480855.patch.4951ad929c7d@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/4951ad929c7d5300965a2dabbda6fd8760bd3687
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../li/libgnome-games-support/package.nix     | 60 ++++++++++++++++++
 .../li/libgnome-games-support_2_0/package.nix | 62 +++++++++++++++++++
 .../libraries/libgnome-games-support/2.0.nix  | 62 -------------------
 .../libgnome-games-support/default.nix        | 60 ------------------
 pkgs/top-level/all-packages.nix               |  5 --
 5 files changed, 122 insertions(+), 127 deletions(-)
 create mode 100644 pkgs/by-name/li/libgnome-games-support/package.nix
 create mode 100644 pkgs/by-name/li/libgnome-games-support_2_0/package.nix
 delete mode 100644 pkgs/development/libraries/libgnome-games-support/2.0.nix
 delete mode 100644 pkgs/development/libraries/libgnome-games-support/default.nix

diff --git a/pkgs/by-name/li/libgnome-games-support/package.nix b/pkgs/by-name/li/libgnome-games-support/package.nix
new file mode 100644
index 000000000000..72e1bb3e4513
--- /dev/null
+++ b/pkgs/by-name/li/libgnome-games-support/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  glib,
+  gtk3,
+  libgee,
+  gettext,
+  vala,
+  gnome,
+  libintl,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libgnome-games-support";
+  version = "1.8.2";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/libgnome-games-support/${lib.versions.majorMinor version}/libgnome-games-support-${version}.tar.xz";
+    sha256 = "KENGBKewOHMawCMXMTiP8QT1ZbsjMMwk54zaBM/T730=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    libintl
+  ];
+
+  propagatedBuildInputs = [
+    # Required by libgnome-games-support-1.pc
+    glib
+    gtk3
+    libgee
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libgnome-games-support";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "Small library intended for internal use by GNOME Games, but it may be used by others";
+    homepage = "https://gitlab.gnome.org/GNOME/libgnome-games-support";
+    license = lib.licenses.lgpl3;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/li/libgnome-games-support_2_0/package.nix b/pkgs/by-name/li/libgnome-games-support_2_0/package.nix
new file mode 100644
index 000000000000..d2d1dc4b509a
--- /dev/null
+++ b/pkgs/by-name/li/libgnome-games-support_2_0/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  glib,
+  gobject-introspection,
+  gtk4,
+  libgee,
+  gettext,
+  vala,
+  gnome,
+  libintl,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libgnome-games-support";
+  version = "2.0.2";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "grvHTwj5i4M6m2REuEeeG9hN7QoHQl0Fe0XzjoeD5b0=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    libintl
+  ];
+
+  propagatedBuildInputs = [
+    # Required by libgnome-games-support-2.pc
+    glib
+    gtk4
+    libgee
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libgnome-games-support";
+      attrPath = "${pname}_2_0";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    description = "Small library intended for internal use by GNOME Games, but it may be used by others";
+    homepage = "https://gitlab.gnome.org/GNOME/libgnome-games-support";
+    license = lib.licenses.lgpl3Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libgnome-games-support/2.0.nix b/pkgs/development/libraries/libgnome-games-support/2.0.nix
deleted file mode 100644
index d2d1dc4b509a..000000000000
--- a/pkgs/development/libraries/libgnome-games-support/2.0.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  glib,
-  gobject-introspection,
-  gtk4,
-  libgee,
-  gettext,
-  vala,
-  gnome,
-  libintl,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libgnome-games-support";
-  version = "2.0.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "grvHTwj5i4M6m2REuEeeG9hN7QoHQl0Fe0XzjoeD5b0=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    libintl
-  ];
-
-  propagatedBuildInputs = [
-    # Required by libgnome-games-support-2.pc
-    glib
-    gtk4
-    libgee
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libgnome-games-support";
-      attrPath = "${pname}_2_0";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "Small library intended for internal use by GNOME Games, but it may be used by others";
-    homepage = "https://gitlab.gnome.org/GNOME/libgnome-games-support";
-    license = lib.licenses.lgpl3Plus;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/libgnome-games-support/default.nix b/pkgs/development/libraries/libgnome-games-support/default.nix
deleted file mode 100644
index 72e1bb3e4513..000000000000
--- a/pkgs/development/libraries/libgnome-games-support/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  glib,
-  gtk3,
-  libgee,
-  gettext,
-  vala,
-  gnome,
-  libintl,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libgnome-games-support";
-  version = "1.8.2";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libgnome-games-support/${lib.versions.majorMinor version}/libgnome-games-support-${version}.tar.xz";
-    sha256 = "KENGBKewOHMawCMXMTiP8QT1ZbsjMMwk54zaBM/T730=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    libintl
-  ];
-
-  propagatedBuildInputs = [
-    # Required by libgnome-games-support-1.pc
-    glib
-    gtk3
-    libgee
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libgnome-games-support";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "Small library intended for internal use by GNOME Games, but it may be used by others";
-    homepage = "https://gitlab.gnome.org/GNOME/libgnome-games-support";
-    license = lib.licenses.lgpl3;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd59b422e96a..760f2395b7f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7173,11 +7173,6 @@ with pkgs;
     extraOnly = true;
   };
 
-  libgnome-games-support = callPackage ../development/libraries/libgnome-games-support { };
-  libgnome-games-support_2_0 =
-    callPackage ../development/libraries/libgnome-games-support/2.0.nix
-      { };
-
   libextractor = callPackage ../development/libraries/libextractor {
     libmpeg2 = mpeg2dec;
   };
