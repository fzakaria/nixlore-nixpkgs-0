From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libwnck: move to by-name
Date: Tue, 11 Aug 2026 03:41:24 +0000
Message-ID: <551336.patch.8302bf0ed585@nixpkgs.nixlore.dev>
In-Reply-To: <551336@nixpkgs.nixlore.dev>
References: <551336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551336/commits/8302bf0ed585b558522785bd876621a27572cb5d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwnck/package.nix           | 85 +++++++++++++++++++
 .../development/libraries/libwnck/default.nix | 85 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 85 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/li/libwnck/package.nix
 delete mode 100644 pkgs/development/libraries/libwnck/default.nix

diff --git a/pkgs/by-name/li/libwnck/package.nix b/pkgs/by-name/li/libwnck/package.nix
new file mode 100644
index 000000000000..3494600187cb
--- /dev/null
+++ b/pkgs/by-name/li/libwnck/package.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  pkg-config,
+  gtk-doc,
+  docbook_xsl,
+  docbook_xml_dtd_412,
+  libx11,
+  glib,
+  gtk3,
+  pango,
+  cairo,
+  libxres,
+  libxi,
+  libstartup_notification,
+  gettext,
+  gobject-introspection,
+  gnome,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libwnck";
+  version = "43.3";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+  outputBin = "dev";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/libwnck/${lib.versions.major finalAttrs.version}/libwnck-${finalAttrs.version}.tar.xz";
+    hash = "sha256-avisQajwZ63h08qu0lSoNCO19hrT96Rg/Ky6wuGSvfc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    gobject-introspection
+    gtk-doc
+    docbook_xsl
+    docbook_xml_dtd_412
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ];
+
+  buildInputs = [
+    libx11
+    libstartup_notification
+    pango
+    cairo
+    libxres
+    libxi
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gtk3
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libwnck";
+    };
+  };
+
+  meta = {
+    description = "Library to manage X windows and workspaces (via pagers, tasklists, etc.)";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ liff ];
+  };
+})
diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
deleted file mode 100644
index dbb478e62aba..000000000000
--- a/pkgs/development/libraries/libwnck/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  pkg-config,
-  gtk-doc,
-  docbook_xsl,
-  docbook_xml_dtd_412,
-  libx11,
-  glib,
-  gtk3,
-  pango,
-  cairo,
-  libxres,
-  libxi,
-  libstartup_notification,
-  gettext,
-  gobject-introspection,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libwnck";
-  version = "43.3";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-  outputBin = "dev";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libwnck/${lib.versions.major version}/libwnck-${version}.tar.xz";
-    sha256 = "avisQajwZ63h08qu0lSoNCO19hrT96Rg/Ky6wuGSvfc=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    gobject-introspection
-    gtk-doc
-    docbook_xsl
-    docbook_xml_dtd_412
-  ]
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ];
-
-  buildInputs = [
-    libx11
-    libstartup_notification
-    pango
-    cairo
-    libxres
-    libxi
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    gtk3
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=true"
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libwnck";
-    };
-  };
-
-  meta = {
-    description = "Library to manage X windows and workspaces (via pagers, tasklists, etc.)";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ liff ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b6424296ebf..08435f876070 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6105,8 +6105,6 @@ with pkgs;
   libva = libva-minimal.override { minimal = false; };
   libva-utils = callPackage ../development/libraries/libva/utils.nix { };
 
-  libwnck = callPackage ../development/libraries/libwnck { };
-
   libwpd = callPackage ../development/libraries/libwpd { };
 
   libwpd_08 = callPackage ../development/libraries/libwpd/0.8.nix { };
