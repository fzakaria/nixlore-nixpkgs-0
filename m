From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] indicator-application-gtk2: drop
Date: Mon, 10 Aug 2026 20:34:27 +0000
Message-ID: <551259.patch.54f5835f434e@nixpkgs.nixlore.dev>
In-Reply-To: <551259@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259/commits/54f5835f434ee218cdc4f0fe18724d358aca6773
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indicator-application-gtk2 depends on the long deprecated GTK 2 which is
being remove from Nixpkgs, and also does not appear to have been touched
upstream since 2013.
---
 .../in/indicator-application-gtk2/package.nix | 73 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 73 deletions(-)
 delete mode 100644 pkgs/by-name/in/indicator-application-gtk2/package.nix

diff --git a/pkgs/by-name/in/indicator-application-gtk2/package.nix b/pkgs/by-name/in/indicator-application-gtk2/package.nix
deleted file mode 100644
index 8a02a2bc18ec..000000000000
--- a/pkgs/by-name/in/indicator-application-gtk2/package.nix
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
-stdenv.mkDerivation (finalAttrs: {
-  pname = "indicator-application-gtk2";
-  version = "12.10.0.1";
-
-  src = fetchurl {
-    url = "${finalAttrs.meta.homepage}/indicator-application-gtk2/i-a-${finalAttrs.version}/+download/indicator-application-${finalAttrs.version}.tar.gz";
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
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c84428e185f9..2d22cd05348d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1120,6 +1120,7 @@ mapAliases {
   immersed-vr = throw "'immersed-vr' has been renamed to/replaced by 'immersed'"; # Converted to throw 2025-10-27
   inconsolata-nerdfont = throw "'inconsolata-nerdfont' has been renamed to/replaced by 'nerd-fonts.inconsolata'"; # Converted to throw 2025-10-27
   incrtcl = throw "'incrtcl' has been renamed to/replaced by 'tclPackages.incrtcl'"; # Converted to throw 2025-10-27
+  indicator-application-gtk2 = throw "'indicator-application-gtk2' has been removed as it depended on the deprecated GTK 2 engine. Consider using 'indicator-application-gtk3' instead."; # Added 2026-08-10
   infamousPlugins = infamousplugins; # Added 2026-02-08
   inotifyTools = throw "'inotifyTools' has been renamed to/replaced by 'inotify-tools'"; # Converted to throw 2025-10-27
   insync-emblem-icons = throw "'insync-emblem-icons' has been removed, use 'insync-nautilus' instead"; # Added 2025-05-14
