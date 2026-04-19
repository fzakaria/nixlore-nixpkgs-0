From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] fcitx5-gtk: migrate to by-name
Date: Sun, 19 Apr 2026 14:21:39 +0000
Message-ID: <511403.patch.a79a58501e8e@nixpkgs.nixlore.dev>
In-Reply-To: <511403@nixpkgs.nixlore.dev>
References: <511403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511403/commits/a79a58501e8ecfabe8b234ae2ea4df1f60f8cb2d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-gtk/package.nix        | 85 +++++++++++++++++++
 pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix | 85 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 85 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-gtk/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix

diff --git a/pkgs/by-name/fc/fcitx5-gtk/package.nix b/pkgs/by-name/fc/fcitx5-gtk/package.nix
new file mode 100644
index 000000000000..57a44919d525
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-gtk/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  fcitx5,
+  gobject-introspection,
+  glib,
+  gtk2,
+  gtk3,
+  gtk4,
+  fmt,
+  pcre,
+  libuuid,
+  libselinux,
+  libsepol,
+  libthai,
+  libdatrie,
+  libxdmcp,
+  libxkbcommon,
+  libepoxy,
+  dbus,
+  at-spi2-core,
+  libxtst,
+  withGTK2 ? false,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-gtk";
+  version = "5.1.6";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-4v3XWXXlTYOO2/SKnEBTr5WsGxqFLjsPgCE7goVrFGY=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  cmakeFlags = [
+    "-DGOBJECT_INTROSPECTION_GIRDIR=share/gir-1.0"
+    "-DGOBJECT_INTROSPECTION_TYPELIBDIR=lib/girepository-1.0"
+  ]
+  ++ lib.optional (!withGTK2) "-DENABLE_GTK2_IM_MODULE=off";
+
+  buildInputs = [
+    glib
+    gtk3
+    gtk4
+    fmt
+    fcitx5
+    pcre
+    libuuid
+    libselinux
+    libsepol
+    libthai
+    libdatrie
+    libxdmcp
+    libxkbcommon
+    libepoxy
+    dbus
+    at-spi2-core
+    libxtst
+  ]
+  ++ lib.optional withGTK2 gtk2;
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    gobject-introspection
+  ];
+
+  meta = {
+    description = "Fcitx5 gtk im module and glib based dbus client library";
+    homepage = "https://github.com/fcitx/fcitx5-gtk";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ poscat ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
deleted file mode 100644
index 57a44919d525..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  fcitx5,
-  gobject-introspection,
-  glib,
-  gtk2,
-  gtk3,
-  gtk4,
-  fmt,
-  pcre,
-  libuuid,
-  libselinux,
-  libsepol,
-  libthai,
-  libdatrie,
-  libxdmcp,
-  libxkbcommon,
-  libepoxy,
-  dbus,
-  at-spi2-core,
-  libxtst,
-  withGTK2 ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-gtk";
-  version = "5.1.6";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-4v3XWXXlTYOO2/SKnEBTr5WsGxqFLjsPgCE7goVrFGY=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  cmakeFlags = [
-    "-DGOBJECT_INTROSPECTION_GIRDIR=share/gir-1.0"
-    "-DGOBJECT_INTROSPECTION_TYPELIBDIR=lib/girepository-1.0"
-  ]
-  ++ lib.optional (!withGTK2) "-DENABLE_GTK2_IM_MODULE=off";
-
-  buildInputs = [
-    glib
-    gtk3
-    gtk4
-    fmt
-    fcitx5
-    pcre
-    libuuid
-    libselinux
-    libsepol
-    libthai
-    libdatrie
-    libxdmcp
-    libxkbcommon
-    libepoxy
-    dbus
-    at-spi2-core
-    libxtst
-  ]
-  ++ lib.optional withGTK2 gtk2;
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    gobject-introspection
-  ];
-
-  meta = {
-    description = "Fcitx5 gtk im module and glib based dbus client library";
-    homepage = "https://github.com/fcitx/fcitx5-gtk";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ poscat ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49ec6609cdcc..adb6d26b80a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2258,8 +2258,6 @@ with pkgs;
 
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
-  fcitx5-gtk = callPackage ../tools/inputmethods/fcitx5/fcitx5-gtk.nix { };
-
   fcitx5-hangul = callPackage ../tools/inputmethods/fcitx5/fcitx5-hangul.nix { };
 
   fcitx5-rime = callPackage ../tools/inputmethods/fcitx5/fcitx5-rime.nix { };
