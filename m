From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lxpanel: move from lxde.lxpanel
Date: Sat, 30 Aug 2025 22:36:00 +0000
Message-ID: <438741.patch.126a57d77a72@nixpkgs.nixlore.dev>
In-Reply-To: <438741@nixpkgs.nixlore.dev>
References: <438741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438741/commits/126a57d77a72c78e5b225fe698714b0379ee7d40
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxpanel/package.nix         | 84 +++++++++++++++++++++
 pkgs/desktops/lxde/core/lxpanel/default.nix | 84 ---------------------
 pkgs/desktops/lxde/default.nix              |  4 +-
 pkgs/top-level/all-packages.nix             |  1 -
 4 files changed, 85 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/lx/lxpanel/package.nix
 delete mode 100644 pkgs/desktops/lxde/core/lxpanel/default.nix

diff --git a/pkgs/by-name/lx/lxpanel/package.nix b/pkgs/by-name/lx/lxpanel/package.nix
new file mode 100644
index 000000000000..dd55e41bb898
--- /dev/null
+++ b/pkgs/by-name/lx/lxpanel/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  m4,
+  intltool,
+  libxmlxx,
+  keybinder,
+  keybinder3,
+  gtk2-x11,
+  gtk3,
+  libX11,
+  libfm,
+  libwnck,
+  libwnck2,
+  libXmu,
+  libXpm,
+  cairo,
+  gdk-pixbuf,
+  gdk-pixbuf-xlib,
+  menu-cache,
+  lxmenu-data,
+  wirelesstools,
+  curl,
+  supportAlsa ? false,
+  alsa-lib,
+  withGtk3 ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lxpanel";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxpanel";
+    tag = finalAttrs.version;
+    hash = "sha256-jpe5AfRkyTVKQ9biOJiWKv0OVqP8gRCzfhSLDjnrEPc=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gettext
+    m4
+    intltool
+    libxmlxx
+  ];
+
+  buildInputs = [
+    (if withGtk3 then keybinder3 else keybinder)
+    (if withGtk3 then gtk3 else gtk2-x11)
+    libX11
+    (libfm.override { inherit withGtk3; })
+    (if withGtk3 then libwnck else libwnck2)
+    libXmu
+    libXpm
+    cairo
+    gdk-pixbuf
+    gdk-pixbuf-xlib.dev
+    menu-cache
+    lxmenu-data
+    m4
+    wirelesstools
+    curl
+  ]
+  ++ lib.optional supportAlsa alsa-lib;
+
+  configureFlags = lib.optional withGtk3 "--enable-gtk3";
+
+  meta = {
+    description = "Lightweight X11 desktop panel for LXDE";
+    homepage = "https://lxde.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.ryneeverett ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lxpanel";
+  };
+})
diff --git a/pkgs/desktops/lxde/core/lxpanel/default.nix b/pkgs/desktops/lxde/core/lxpanel/default.nix
deleted file mode 100644
index c970ea9e4ac3..000000000000
--- a/pkgs/desktops/lxde/core/lxpanel/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  gettext,
-  m4,
-  intltool,
-  libxmlxx,
-  keybinder,
-  keybinder3,
-  gtk2,
-  gtk3,
-  libX11,
-  libfm,
-  libwnck,
-  libwnck2,
-  libXmu,
-  libXpm,
-  cairo,
-  gdk-pixbuf,
-  gdk-pixbuf-xlib,
-  menu-cache,
-  lxmenu-data,
-  wirelesstools,
-  curl,
-  supportAlsa ? false,
-  alsa-lib,
-  withGtk3 ? true,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lxpanel";
-  version = "0.11.1";
-
-  src = fetchFromGitHub {
-    owner = "lxde";
-    repo = "lxpanel";
-    tag = finalAttrs.version;
-    hash = "sha256-jpe5AfRkyTVKQ9biOJiWKv0OVqP8gRCzfhSLDjnrEPc=";
-  };
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    gettext
-    m4
-    intltool
-    libxmlxx
-  ];
-
-  buildInputs = [
-    (if withGtk3 then keybinder3 else keybinder)
-    (if withGtk3 then gtk3 else gtk2)
-    libX11
-    (libfm.override { inherit withGtk3; })
-    (if withGtk3 then libwnck else libwnck2)
-    libXmu
-    libXpm
-    cairo
-    gdk-pixbuf
-    gdk-pixbuf-xlib.dev
-    menu-cache
-    lxmenu-data
-    m4
-    wirelesstools
-    curl
-  ]
-  ++ lib.optional supportAlsa alsa-lib;
-
-  configureFlags = lib.optional withGtk3 "--enable-gtk3";
-
-  meta = {
-    description = "Lightweight X11 desktop panel for LXDE";
-    homepage = "https://lxde.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.ryneeverett ];
-    platforms = lib.platforms.linux;
-    mainProgram = "lxpanel";
-  };
-})
diff --git a/pkgs/desktops/lxde/default.nix b/pkgs/desktops/lxde/default.nix
index 2c8a62e959ab..75d78e3e3d73 100644
--- a/pkgs/desktops/lxde/default.nix
+++ b/pkgs/desktops/lxde/default.nix
@@ -18,9 +18,7 @@ lib.makeScope pkgs.newScope (
 
     lxmenu-data = callPackage ./core/lxmenu-data { };
 
-    lxpanel = callPackage ./core/lxpanel {
-      gtk2 = gtk2-x11;
-    };
+    lxpanel = throw "'lxpanel' has been moved to top-level."; # added 2025-08-31
 
     lxrandr = throw "'lxrandr' has been moved to top-level."; # added 2025-08-31
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bced3ec81eb4..bef4b128e4c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14427,7 +14427,6 @@ with pkgs;
     lxappearance
     lxappearance-gtk2
     lxmenu-data
-    lxpanel
     lxsession
     lxtask
     ;
