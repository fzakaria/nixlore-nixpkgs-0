From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] gssdp{,_1_6,-tools}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:13 +0000
Message-ID: <480855.patch.bd690400cac1@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/bd690400cac114db7c096d61c216d9d40793e868
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gs/gssdp-tools/package.nix       |  51 ++++++++
 .../gs/gssdp-tools/standalone-tools.patch     |  42 +++++++
 pkgs/by-name/gs/gssdp/package.nix             | 109 ++++++++++++++++++
 pkgs/by-name/gs/gssdp_1_6/package.nix         |  92 +++++++++++++++
 pkgs/development/libraries/gssdp/1.6.nix      |  92 ---------------
 pkgs/development/libraries/gssdp/default.nix  | 109 ------------------
 .../libraries/gssdp/standalone-tools.patch    |  42 -------
 pkgs/development/libraries/gssdp/tools.nix    |  51 --------
 pkgs/top-level/all-packages.nix               |   6 -
 9 files changed, 294 insertions(+), 300 deletions(-)
 create mode 100644 pkgs/by-name/gs/gssdp-tools/package.nix
 create mode 100644 pkgs/by-name/gs/gssdp-tools/standalone-tools.patch
 create mode 100644 pkgs/by-name/gs/gssdp/package.nix
 create mode 100644 pkgs/by-name/gs/gssdp_1_6/package.nix
 delete mode 100644 pkgs/development/libraries/gssdp/1.6.nix
 delete mode 100644 pkgs/development/libraries/gssdp/default.nix
 delete mode 100644 pkgs/development/libraries/gssdp/standalone-tools.patch
 delete mode 100644 pkgs/development/libraries/gssdp/tools.nix

diff --git a/pkgs/by-name/gs/gssdp-tools/package.nix b/pkgs/by-name/gs/gssdp-tools/package.nix
new file mode 100644
index 000000000000..75cc06a7d1ec
--- /dev/null
+++ b/pkgs/by-name/gs/gssdp-tools/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  replaceVars,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  gssdp_1_6,
+  gtk4,
+  libsoup_3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gssdp-tools";
+  inherit (gssdp_1_6) version src;
+
+  patches = [
+    # Allow building tools separately from the library.
+    # This is needed to break the dependency cycle.
+    (replaceVars ./standalone-tools.patch {
+      inherit version;
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gssdp_1_6
+    gtk4
+    libsoup_3
+  ];
+
+  preConfigure = ''
+    cd tools
+  '';
+
+  meta = {
+    description = "Device Sniffer tool based on GSSDP framework";
+    mainProgram = "gssdp-device-sniffer";
+    homepage = "http://www.gupnp.org/";
+    license = lib.licenses.lgpl2Plus;
+    teams = gssdp_1_6.meta.teams;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/gs/gssdp-tools/standalone-tools.patch b/pkgs/by-name/gs/gssdp-tools/standalone-tools.patch
new file mode 100644
index 000000000000..6491afbe8678
--- /dev/null
+++ b/pkgs/by-name/gs/gssdp-tools/standalone-tools.patch
@@ -0,0 +1,42 @@
+diff --git a/libgssdp/gssdp-client-private.h b/libgssdp/gssdp-client-private.h
+index ac31247..241c054 100644
+--- a/libgssdp/gssdp-client-private.h
++++ b/libgssdp/gssdp-client-private.h
+@@ -10,7 +10,11 @@
+ #ifndef GSSDP_CLIENT_PRIVATE_H
+ #define GSSDP_CLIENT_PRIVATE_H
+ 
++#ifdef GSSDP_TOOLS
++#include <libgssdp/gssdp-client.h>
++#else
+ #include "gssdp-client.h"
++#endif
+ 
+ G_BEGIN_DECLS
+ 
+diff --git a/tools/meson.build b/tools/meson.build
+index 40eb8e3..5db545b 100644
+--- a/tools/meson.build
++++ b/tools/meson.build
+@@ -1,3 +1,10 @@
++project('gssdp-tools', 'c', version: '@version@')
++gnome = import('gnome')
++
++gssdp = dependency('gssdp-1.6')
++gtk = dependency('gtk4', version : '>= 4')
++libsoup = dependency('libsoup-3.0', version : '>= 2.99.0')
++
+ resource = gnome.compile_resources(
+     'org.gupnp.GSSDP.DeviceSniffer',
+     'gssdp-device-sniffer.gresource.xml',
+@@ -12,7 +19,9 @@ sniffer = executable(
+         'main-window.h',
+         resource
+     ],
+-    dependencies : [gssdp, gtk],
++    dependencies : [gssdp, gtk, libsoup],
++    c_args: ['-DGSSDP_TOOLS'],
++    include_directories : [include_directories('..')],
+     install: true,
+     export_dynamic : true,
+     gui_app : true
diff --git a/pkgs/by-name/gs/gssdp/package.nix b/pkgs/by-name/gs/gssdp/package.nix
new file mode 100644
index 000000000000..41ef85ad7d16
--- /dev/null
+++ b/pkgs/by-name/gs/gssdp/package.nix
@@ -0,0 +1,109 @@
+{
+  stdenv,
+  lib,
+  fetchpatch2,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  vala,
+  gi-docgen,
+  python3,
+  libsoup_2_4,
+  glib,
+  gnome,
+  gssdp-tools,
+  buildPackages,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gssdp";
+  version = "1.4.1";
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals withIntrospection [ "devdoc" ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gssdp/${lib.versions.majorMinor version}/gssdp-${version}.tar.xz";
+    sha256 = "VySWVDV9PVGxQDFRaaJMBnHeeqUsb3XIxcmr1Ao1JSk=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # https://gitlab.gnome.org/GNOME/gssdp/-/merge_requests/11
+      url = "https://gitlab.gnome.org/GNOME/gssdp/-/commit/db9d02c22005be7e5e81b43a3ab777250bd7b27b.diff";
+      hash = "sha256-DJQrg6MhzpX8R0QaNnqdwA1+v8xncDU8jcX+I3scW1M=";
+    })
+  ];
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    glib
+    python3
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+    vala
+    gi-docgen
+  ];
+
+  buildInputs = [
+    libsoup_2_4
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  mesonFlags = [
+    "-Dsniffer=false"
+    (lib.mesonBool "gtk_doc" withIntrospection)
+    (lib.mesonBool "introspection" withIntrospection)
+    (lib.mesonBool "vapi" withIntrospection)
+  ];
+
+  # Bail out! GLib-GIO-FATAL-CRITICAL: g_inet_address_to_string: assertion 'G_IS_INET_ADDRESS (address)' failed
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  postFixup = lib.optionalString withIntrospection ''
+    # Move developer documentation to devdoc output.
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
+      | while IFS= read -r -d ''' file; do
+        moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
+    done
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gssdp";
+      freeze = true;
+    };
+
+    tests = {
+      inherit gssdp-tools;
+    };
+  };
+
+  meta = {
+    description = "GObject-based API for handling resource discovery and announcement over SSDP";
+    homepage = "http://www.gupnp.org/";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/gs/gssdp_1_6/package.nix b/pkgs/by-name/gs/gssdp_1_6/package.nix
new file mode 100644
index 000000000000..b4d8daba12c1
--- /dev/null
+++ b/pkgs/by-name/gs/gssdp_1_6/package.nix
@@ -0,0 +1,92 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  vala,
+  gi-docgen,
+  python3,
+  libsoup_3,
+  glib,
+  gnome,
+  gssdp-tools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gssdp";
+  version = "1.6.4";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gssdp/${lib.versions.majorMinor finalAttrs.version}/gssdp-${finalAttrs.version}.tar.xz";
+    hash = "sha256-/5f9+39WHT5oE7T2ohRSWefC7/Q8wOY/P9Ax0LYmYDI=";
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    vala
+    gi-docgen
+    python3
+  ];
+
+  buildInputs = [
+    libsoup_3
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+    "-Dsniffer=false"
+    # This packages only has manpages for gssdp-device-sniffer, which we disabled above.
+    "-Dmanpages=false"
+  ];
+
+  # On Darwin: Failed to bind socket, Operation not permitted
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  postFixup = ''
+    # Move developer documentation to devdoc output.
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
+      | while IFS= read -r -d ''' file; do
+        moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
+    done
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "gssdp_1_6";
+      packageName = "gssdp";
+    };
+
+    tests = {
+      inherit gssdp-tools;
+    };
+  };
+
+  meta = {
+    description = "GObject-based API for handling resource discovery and announcement over SSDP";
+    homepage = "http://www.gupnp.org/";
+    license = lib.licenses.lgpl2Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/gssdp/1.6.nix b/pkgs/development/libraries/gssdp/1.6.nix
deleted file mode 100644
index b4d8daba12c1..000000000000
--- a/pkgs/development/libraries/gssdp/1.6.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  vala,
-  gi-docgen,
-  python3,
-  libsoup_3,
-  glib,
-  gnome,
-  gssdp-tools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gssdp";
-  version = "1.6.4";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gssdp/${lib.versions.majorMinor finalAttrs.version}/gssdp-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/5f9+39WHT5oE7T2ohRSWefC7/Q8wOY/P9Ax0LYmYDI=";
-  };
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-    vala
-    gi-docgen
-    python3
-  ];
-
-  buildInputs = [
-    libsoup_3
-  ];
-
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=true"
-    "-Dsniffer=false"
-    # This packages only has manpages for gssdp-device-sniffer, which we disabled above.
-    "-Dmanpages=false"
-  ];
-
-  # On Darwin: Failed to bind socket, Operation not permitted
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  postFixup = ''
-    # Move developer documentation to devdoc output.
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
-      | while IFS= read -r -d ''' file; do
-        moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
-    done
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "gssdp_1_6";
-      packageName = "gssdp";
-    };
-
-    tests = {
-      inherit gssdp-tools;
-    };
-  };
-
-  meta = {
-    description = "GObject-based API for handling resource discovery and announcement over SSDP";
-    homepage = "http://www.gupnp.org/";
-    license = lib.licenses.lgpl2Plus;
-    teams = [ lib.teams.gnome ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/libraries/gssdp/default.nix b/pkgs/development/libraries/gssdp/default.nix
deleted file mode 100644
index 41ef85ad7d16..000000000000
--- a/pkgs/development/libraries/gssdp/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchpatch2,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  vala,
-  gi-docgen,
-  python3,
-  libsoup_2_4,
-  glib,
-  gnome,
-  gssdp-tools,
-  buildPackages,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gssdp";
-  version = "1.4.1";
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals withIntrospection [ "devdoc" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gssdp/${lib.versions.majorMinor version}/gssdp-${version}.tar.xz";
-    sha256 = "VySWVDV9PVGxQDFRaaJMBnHeeqUsb3XIxcmr1Ao1JSk=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      # https://gitlab.gnome.org/GNOME/gssdp/-/merge_requests/11
-      url = "https://gitlab.gnome.org/GNOME/gssdp/-/commit/db9d02c22005be7e5e81b43a3ab777250bd7b27b.diff";
-      hash = "sha256-DJQrg6MhzpX8R0QaNnqdwA1+v8xncDU8jcX+I3scW1M=";
-    })
-  ];
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    glib
-    python3
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-    vala
-    gi-docgen
-  ];
-
-  buildInputs = [
-    libsoup_2_4
-  ];
-
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  mesonFlags = [
-    "-Dsniffer=false"
-    (lib.mesonBool "gtk_doc" withIntrospection)
-    (lib.mesonBool "introspection" withIntrospection)
-    (lib.mesonBool "vapi" withIntrospection)
-  ];
-
-  # Bail out! GLib-GIO-FATAL-CRITICAL: g_inet_address_to_string: assertion 'G_IS_INET_ADDRESS (address)' failed
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  postFixup = lib.optionalString withIntrospection ''
-    # Move developer documentation to devdoc output.
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
-      | while IFS= read -r -d ''' file; do
-        moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
-    done
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gssdp";
-      freeze = true;
-    };
-
-    tests = {
-      inherit gssdp-tools;
-    };
-  };
-
-  meta = {
-    description = "GObject-based API for handling resource discovery and announcement over SSDP";
-    homepage = "http://www.gupnp.org/";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/gssdp/standalone-tools.patch b/pkgs/development/libraries/gssdp/standalone-tools.patch
deleted file mode 100644
index 6491afbe8678..000000000000
--- a/pkgs/development/libraries/gssdp/standalone-tools.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/libgssdp/gssdp-client-private.h b/libgssdp/gssdp-client-private.h
-index ac31247..241c054 100644
---- a/libgssdp/gssdp-client-private.h
-+++ b/libgssdp/gssdp-client-private.h
-@@ -10,7 +10,11 @@
- #ifndef GSSDP_CLIENT_PRIVATE_H
- #define GSSDP_CLIENT_PRIVATE_H
- 
-+#ifdef GSSDP_TOOLS
-+#include <libgssdp/gssdp-client.h>
-+#else
- #include "gssdp-client.h"
-+#endif
- 
- G_BEGIN_DECLS
- 
-diff --git a/tools/meson.build b/tools/meson.build
-index 40eb8e3..5db545b 100644
---- a/tools/meson.build
-+++ b/tools/meson.build
-@@ -1,3 +1,10 @@
-+project('gssdp-tools', 'c', version: '@version@')
-+gnome = import('gnome')
-+
-+gssdp = dependency('gssdp-1.6')
-+gtk = dependency('gtk4', version : '>= 4')
-+libsoup = dependency('libsoup-3.0', version : '>= 2.99.0')
-+
- resource = gnome.compile_resources(
-     'org.gupnp.GSSDP.DeviceSniffer',
-     'gssdp-device-sniffer.gresource.xml',
-@@ -12,7 +19,9 @@ sniffer = executable(
-         'main-window.h',
-         resource
-     ],
--    dependencies : [gssdp, gtk],
-+    dependencies : [gssdp, gtk, libsoup],
-+    c_args: ['-DGSSDP_TOOLS'],
-+    include_directories : [include_directories('..')],
-     install: true,
-     export_dynamic : true,
-     gui_app : true
diff --git a/pkgs/development/libraries/gssdp/tools.nix b/pkgs/development/libraries/gssdp/tools.nix
deleted file mode 100644
index 75cc06a7d1ec..000000000000
--- a/pkgs/development/libraries/gssdp/tools.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  stdenv,
-  lib,
-  replaceVars,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook4,
-  gssdp_1_6,
-  gtk4,
-  libsoup_3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gssdp-tools";
-  inherit (gssdp_1_6) version src;
-
-  patches = [
-    # Allow building tools separately from the library.
-    # This is needed to break the dependency cycle.
-    (replaceVars ./standalone-tools.patch {
-      inherit version;
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gssdp_1_6
-    gtk4
-    libsoup_3
-  ];
-
-  preConfigure = ''
-    cd tools
-  '';
-
-  meta = {
-    description = "Device Sniffer tool based on GSSDP framework";
-    mainProgram = "gssdp-device-sniffer";
-    homepage = "http://www.gupnp.org/";
-    license = lib.licenses.lgpl2Plus;
-    teams = gssdp_1_6.meta.teams;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 393f16618ca8..76546fd788fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2756,12 +2756,6 @@ with pkgs;
 
   gruut-ipa = with python3.pkgs; toPythonApplication gruut-ipa;
 
-  gssdp = callPackage ../development/libraries/gssdp { };
-
-  gssdp_1_6 = callPackage ../development/libraries/gssdp/1.6.nix { };
-
-  gssdp-tools = callPackage ../development/libraries/gssdp/tools.nix { };
-
   gup = callPackage ../development/tools/build-managers/gup { };
 
   gupnp = callPackage ../development/libraries/gupnp { };
