From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] indicator-application-gtk{2,3}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:22 +0000
Message-ID: <480855.patch.1fa3464e1082@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/1fa3464e1082ff2d7180048b83aa90e09f2eb609
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../in/indicator-application-gtk2/package.nix | 73 +++++++++++++++++
 .../in/indicator-application-gtk3/package.nix | 80 +++++++++++++++++++
 .../libraries/indicator-application/gtk2.nix  | 73 -----------------
 .../libraries/indicator-application/gtk3.nix  | 80 -------------------
 pkgs/top-level/all-packages.nix               |  7 --
 5 files changed, 153 insertions(+), 160 deletions(-)
 create mode 100644 pkgs/by-name/in/indicator-application-gtk2/package.nix
 create mode 100644 pkgs/by-name/in/indicator-application-gtk3/package.nix
 delete mode 100644 pkgs/development/libraries/indicator-application/gtk2.nix
 delete mode 100644 pkgs/development/libraries/indicator-application/gtk3.nix

diff --git a/pkgs/by-name/in/indicator-application-gtk2/package.nix b/pkgs/by-name/in/indicator-application-gtk2/package.nix
new file mode 100644
index 000000000000..226b1e830fd1
--- /dev/null
+++ b/pkgs/by-name/in/indicator-application-gtk2/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  file,
+  pkg-config,
+  autoconf,
+  glib,
+  dbus-glib,
+  json-glib,
+  gtk2,
+  libindicator-gtk2,
+  libdbusmenu-gtk2,
+  libappindicator-gtk2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "indicator-application-gtk2";
+  version = "12.10.0.1";
+
+  src = fetchurl {
+    url = "${meta.homepage}/indicator-application-gtk2/i-a-${version}/+download/indicator-application-${version}.tar.gz";
+    sha256 = "1xqsb6c1pwawabw854f7aybjrgyhc2r1316i9lyjspci51zk5m7v";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    dbus-glib # dbus-binding-tool
+  ];
+
+  buildInputs = [
+    glib
+    dbus-glib
+    json-glib
+    gtk2
+    libindicator-gtk2
+    libdbusmenu-gtk2
+    libappindicator-gtk2
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace 'DBUSSERVICEDIR=`$PKG_CONFIG --variable=session_bus_services_dir dbus-1`' \
+                "DBUSSERVICEDIR=$out/share/dbus-1/services"
+    autoconf
+    for f in {configure,ltmain.sh,m4/libtool.m4}; do
+      substituteInPlace $f \
+        --replace /usr/bin/file ${file}/bin/file
+    done
+    substituteInPlace src/Makefile.in \
+      --replace 'applicationlibdir = $(INDICATORDIR)' "applicationlibdir = $out/lib"
+  '';
+
+  configureFlags = [
+    "CFLAGS=-Wno-error"
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+  ];
+
+  installFlags = [
+    "sysconfdir=\${out}/etc"
+    "localstatedir=\${TMPDIR}"
+  ];
+
+  meta = {
+    description = "Indicator to take menus from applications and place them in the panel (GTK 2 library for Xfce/LXDE)";
+    homepage = "https://launchpad.net/indicators-gtk2";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.msteen ];
+  };
+}
diff --git a/pkgs/by-name/in/indicator-application-gtk3/package.nix b/pkgs/by-name/in/indicator-application-gtk3/package.nix
new file mode 100644
index 000000000000..447d01713dda
--- /dev/null
+++ b/pkgs/by-name/in/indicator-application-gtk3/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchbzr,
+  pkg-config,
+  systemd,
+  autoreconfHook,
+  glib,
+  dbus-glib,
+  json-glib,
+  gtk3,
+  libindicator-gtk3,
+  libdbusmenu-gtk3,
+  libappindicator-gtk3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "indicator-application";
+  version = "12.10.1";
+
+  name = "${pname}-gtk3-${version}";
+
+  src = fetchbzr {
+    url = "https://code.launchpad.net/~indicator-applet-developers/${pname}/trunk.17.04";
+    rev = "260";
+    sha256 = "1f0jdyqqb5g86zdpbcyn16x94yjigsfiv2kf73dvni5rp1vafbq1";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    dbus-glib # dbus-binding-tool
+  ];
+
+  buildInputs = [
+    glib
+    dbus-glib
+    json-glib
+    systemd
+    gtk3
+    libindicator-gtk3
+    libdbusmenu-gtk3
+    libappindicator-gtk3
+  ];
+
+  postPatch = ''
+    substituteInPlace data/Makefile.am \
+      --replace "/etc/xdg/autostart" "$out/etc/xdg/autostart"
+  '';
+
+  configureFlags = [
+    "CFLAGS=-Wno-error"
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+  ];
+
+  installFlags = [
+    "sysconfdir=\${out}/etc"
+    "localstatedir=\${TMPDIR}"
+  ];
+
+  env = {
+    PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "$(out)/lib/systemd/user";
+    PKG_CONFIG_INDICATOR3_0_4_INDICATORDIR = "$(out)/lib/indicators3/7/";
+  };
+
+  # Upstart is not used in NixOS
+  postFixup = ''
+    rm -rf $out/share/indicator-application/upstart
+    rm -rf $out/share/upstart
+  '';
+
+  meta = {
+    description = "Indicator to take menus from applications and place them in the panel";
+    homepage = "https://launchpad.net/indicator-application";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.msteen ];
+  };
+}
diff --git a/pkgs/development/libraries/indicator-application/gtk2.nix b/pkgs/development/libraries/indicator-application/gtk2.nix
deleted file mode 100644
index 226b1e830fd1..000000000000
--- a/pkgs/development/libraries/indicator-application/gtk2.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  file,
-  pkg-config,
-  autoconf,
-  glib,
-  dbus-glib,
-  json-glib,
-  gtk2,
-  libindicator-gtk2,
-  libdbusmenu-gtk2,
-  libappindicator-gtk2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "indicator-application-gtk2";
-  version = "12.10.0.1";
-
-  src = fetchurl {
-    url = "${meta.homepage}/indicator-application-gtk2/i-a-${version}/+download/indicator-application-${version}.tar.gz";
-    sha256 = "1xqsb6c1pwawabw854f7aybjrgyhc2r1316i9lyjspci51zk5m7v";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    dbus-glib # dbus-binding-tool
-  ];
-
-  buildInputs = [
-    glib
-    dbus-glib
-    json-glib
-    gtk2
-    libindicator-gtk2
-    libdbusmenu-gtk2
-    libappindicator-gtk2
-  ];
-
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace 'DBUSSERVICEDIR=`$PKG_CONFIG --variable=session_bus_services_dir dbus-1`' \
-                "DBUSSERVICEDIR=$out/share/dbus-1/services"
-    autoconf
-    for f in {configure,ltmain.sh,m4/libtool.m4}; do
-      substituteInPlace $f \
-        --replace /usr/bin/file ${file}/bin/file
-    done
-    substituteInPlace src/Makefile.in \
-      --replace 'applicationlibdir = $(INDICATORDIR)' "applicationlibdir = $out/lib"
-  '';
-
-  configureFlags = [
-    "CFLAGS=-Wno-error"
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-  ];
-
-  installFlags = [
-    "sysconfdir=\${out}/etc"
-    "localstatedir=\${TMPDIR}"
-  ];
-
-  meta = {
-    description = "Indicator to take menus from applications and place them in the panel (GTK 2 library for Xfce/LXDE)";
-    homepage = "https://launchpad.net/indicators-gtk2";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.msteen ];
-  };
-}
diff --git a/pkgs/development/libraries/indicator-application/gtk3.nix b/pkgs/development/libraries/indicator-application/gtk3.nix
deleted file mode 100644
index 447d01713dda..000000000000
--- a/pkgs/development/libraries/indicator-application/gtk3.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchbzr,
-  pkg-config,
-  systemd,
-  autoreconfHook,
-  glib,
-  dbus-glib,
-  json-glib,
-  gtk3,
-  libindicator-gtk3,
-  libdbusmenu-gtk3,
-  libappindicator-gtk3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "indicator-application";
-  version = "12.10.1";
-
-  name = "${pname}-gtk3-${version}";
-
-  src = fetchbzr {
-    url = "https://code.launchpad.net/~indicator-applet-developers/${pname}/trunk.17.04";
-    rev = "260";
-    sha256 = "1f0jdyqqb5g86zdpbcyn16x94yjigsfiv2kf73dvni5rp1vafbq1";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    dbus-glib # dbus-binding-tool
-  ];
-
-  buildInputs = [
-    glib
-    dbus-glib
-    json-glib
-    systemd
-    gtk3
-    libindicator-gtk3
-    libdbusmenu-gtk3
-    libappindicator-gtk3
-  ];
-
-  postPatch = ''
-    substituteInPlace data/Makefile.am \
-      --replace "/etc/xdg/autostart" "$out/etc/xdg/autostart"
-  '';
-
-  configureFlags = [
-    "CFLAGS=-Wno-error"
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-  ];
-
-  installFlags = [
-    "sysconfdir=\${out}/etc"
-    "localstatedir=\${TMPDIR}"
-  ];
-
-  env = {
-    PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "$(out)/lib/systemd/user";
-    PKG_CONFIG_INDICATOR3_0_4_INDICATORDIR = "$(out)/lib/indicators3/7/";
-  };
-
-  # Upstart is not used in NixOS
-  postFixup = ''
-    rm -rf $out/share/indicator-application/upstart
-    rm -rf $out/share/upstart
-  '';
-
-  meta = {
-    description = "Indicator to take menus from applications and place them in the panel";
-    homepage = "https://launchpad.net/indicator-application";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.msteen ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8f51059df05..01b338f2d263 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7081,13 +7081,6 @@ with pkgs;
     libXinerama = xorg.libXinerama;
   };
 
-  indicator-application-gtk2 =
-    callPackage ../development/libraries/indicator-application/gtk2.nix
-      { };
-  indicator-application-gtk3 =
-    callPackage ../development/libraries/indicator-application/gtk3.nix
-      { };
-
   indilib = callPackage ../development/libraries/science/astronomy/indilib { };
   indi-3rdparty = recurseIntoAttrs (
     callPackages ../development/libraries/science/astronomy/indilib/indi-3rdparty.nix { }
