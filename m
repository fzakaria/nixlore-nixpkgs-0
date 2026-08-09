From: =?utf-8?q?Marco_K=C3=B6pcke?= <marco.koepcke@tudock.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] spice-gtk, spice-glib: split into two packages
Date: Sun, 09 Aug 2026 15:12:29 +0000
Message-ID: <550821.patch.01d482b74fd3@nixpkgs.nixlore.dev>
In-Reply-To: <550821@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821/commits/01d482b74fd3833a5b0b7237f89464aefbde1c45
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/field-monitor/package.nix |   4 +-
 pkgs/by-name/sp/spice-glib/package.nix    | 224 ++++++++++++++++++++++
 pkgs/by-name/sp/spice-gtk/package.nix     | 201 -------------------
 pkgs/top-level/all-packages.nix           |   2 +
 4 files changed, 228 insertions(+), 203 deletions(-)
 create mode 100644 pkgs/by-name/sp/spice-glib/package.nix
 delete mode 100644 pkgs/by-name/sp/spice-gtk/package.nix

diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
index 2a5b27c1583c..64dd5c53b7b9 100644
--- a/pkgs/by-name/fi/field-monitor/package.nix
+++ b/pkgs/by-name/fi/field-monitor/package.nix
@@ -23,7 +23,7 @@
   libxml2,
   nix-update-script,
   spice-protocol,
-  spice-gtk,
+  spice-glib,
   vte-gtk4,
   gcr_4,
   gtk-vnc,
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libvirt
     openssl
-    spice-gtk
+    spice-glib
     spice-protocol
     usbredir
     vte-gtk4
diff --git a/pkgs/by-name/sp/spice-glib/package.nix b/pkgs/by-name/sp/spice-glib/package.nix
new file mode 100644
index 000000000000..d8898558717f
--- /dev/null
+++ b/pkgs/by-name/sp/spice-glib/package.nix
@@ -0,0 +1,224 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  acl,
+  buildPackages,
+  cyrus_sasl,
+  libepoxy,
+  gettext,
+  gi-docgen,
+  gobject-introspection,
+  gst_all_1,
+  gtk3,
+  hwdata,
+  json-glib,
+  libcacard,
+  libcap_ng,
+  libjpeg_turbo,
+  libopus,
+  libsoup_3,
+  libusb1,
+  lz4,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  openssl,
+  perl,
+  phodav,
+  pixman,
+  pkg-config,
+  polkit,
+  python3,
+  spice-protocol,
+  usbredir,
+  vala,
+  wayland-protocols,
+  wayland-scanner,
+  zlib,
+  wrapGAppsHook3,
+  wrapGAppsNoGuiHook,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  withGtk ? false,
+  withPolkit ? stdenv.hostPlatform.isLinux,
+}:
+
+# If this package is built with polkit support (withPolkit=true),
+# usb redirection requires spice-client-glib-usb-acl-helper to run setuid root.
+# The helper confirms via polkit that the user has an active session,
+# then adds a device acl entry for that user.
+# Example NixOS config to create a setuid wrapper for the helper:
+# security.wrappers.spice-client-glib-usb-acl-helper.source =
+#   "${pkgs.spice-glib}/bin/spice-client-glib-usb-acl-helper";
+# On non-NixOS installations, make a setuid copy of the helper
+# outside the store and adjust PATH to find the setuid version.
+
+# If this package is built without polkit support (withPolkit=false),
+# usb redirection requires read-write access to usb devices.
+# This can be granted by adding users to a custom group like "usb"
+# and using a udev rule to put all usb devices in that group.
+# Example NixOS config:
+#  users.groups.usb = {};
+#  users.users.dummy.extraGroups = [ "usb" ];
+#  services.udev.extraRules = ''
+#    KERNEL=="*", SUBSYSTEMS=="usb", MODE="0664", GROUP="usb"
+#  '';
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = if withGtk then "spice-gtk" else "spice-glib";
+  version = "0.43";
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "spice";
+    repo = "spice-gtk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e0B3shnXDwKMPvy1nyz/iNPPRGJbnygh0bqIufq/93g=";
+    fetchSubmodules = true;
+  };
+  # Required since we strip .git
+  postUnpack = ''
+    echo "${finalAttrs.version}" > source/.tarball-version
+  '';
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    perl
+    pkg-config
+    python3
+    python3.pkgs.pyparsing
+  ]
+  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ]
+  ++ lib.optionals withIntrospection [
+    gi-docgen
+    gobject-introspection
+    vala
+  ]
+  ++ (
+    if withGtk then
+      [
+        wrapGAppsHook3
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        wayland-scanner
+      ]
+    else
+      [
+        wrapGAppsNoGuiHook
+      ]
+  );
+
+  buildInputs = [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    cyrus_sasl
+    json-glib
+    libcacard
+    libjpeg_turbo
+    libopus
+    libsoup_3
+    libusb1
+    lz4
+    openssl
+    phodav
+    pixman
+    spice-protocol
+    usbredir
+    zlib
+  ]
+  ++ lib.optionals withPolkit [
+    polkit
+    acl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap_ng
+    libepoxy
+  ]
+  ++ lib.optionals withGtk [
+    gtk3
+  ]
+  ++ lib.optionals (withGtk && stdenv.hostPlatform.isLinux) [
+    wayland-protocols
+  ];
+
+  env.PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
+
+  mesonFlags = [
+    "-Dusb-acl-helper-dir=${placeholder "out"}/bin"
+    "-Dusb-ids-path=${hwdata}/share/hwdata/usb.ids"
+    (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonEnable "vapi" withIntrospection)
+    (lib.mesonEnable "polkit" withPolkit)
+    (lib.mesonEnable "libcap-ng" stdenv.hostPlatform.isLinux)
+    (lib.mesonEnable "egl" stdenv.hostPlatform.isLinux)
+    (lib.mesonEnable "gtk" withGtk)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMusl [
+    "-Dcoroutine=gthread" # Fixes "Function missing:makecontext"
+  ];
+
+  postPatch = ''
+    # get rid of absolute path to helper in store so we can use a setuid wrapper
+    substituteInPlace src/usb-acl-helper.c \
+      --replace-fail 'ACL_HELPER_PATH"/' '"'
+    # don't try to setcap/suid in a nix builder
+    substituteInPlace src/meson.build \
+      --replace-fail "meson.add_install_script('../build-aux/setcap-or-suid'," \
+      "# meson.add_install_script('../build-aux/setcap-or-suid',"
+
+    patchShebangs subprojects/keycodemapdb/tools/keymap-gen
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # don't use version script and don't export symbols
+    substituteInPlace src/meson.build \
+      --replace-fail "spice_gtk_version_script = [" "# spice_gtk_version_script = [" \
+      --replace-fail ",--version-script=@0@'.format(spice_client_glib_syms_path)" "'"
+  '';
+
+  meta = {
+    description = "SPICE Glib client library" + lib.optionalString withGtk " with GTK+3 widget";
+    longDescription =
+      if withGtk then
+        ''
+          spice-glib provides support for Glib apps to interact with the SPICE
+          protocol and spice-gtk itself provides a GTK 3 SPICE widget.
+          The package features glib-based objects for SPICE protocol parsing and a GTK widget
+          for embedding the SPICE display into other applications such as virt-manager.
+          Python bindings are available too.
+          This package is also available without the GTK+3 widget, use 'spice-glib' for this.
+        ''
+      else
+        ''
+          spice-glib provides support for Glib apps to interact with the SPICE
+          protocol. It features glib-based objects for SPICE protocol parsing.
+          Python bindings are available too.
+          This package is also available with a GTK+3 widget, use 'spice-gtk' for this.
+        '';
+    homepage = "https://www.spice-space.org/";
+    license = lib.licenses.lgpl21;
+    maintainers = [
+      lib.maintainers.xeji
+      lib.maintainers.theCapypara
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/sp/spice-gtk/package.nix b/pkgs/by-name/sp/spice-gtk/package.nix
deleted file mode 100644
index 65de68adcc6a..000000000000
--- a/pkgs/by-name/sp/spice-gtk/package.nix
+++ /dev/null
@@ -1,201 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  acl,
-  buildPackages,
-  cyrus_sasl,
-  libepoxy,
-  gettext,
-  gi-docgen,
-  gobject-introspection,
-  gst_all_1,
-  gtk3,
-  hwdata,
-  json-glib,
-  libcacard,
-  libcap_ng,
-  libdrm,
-  libjpeg_turbo,
-  libopus,
-  libsoup_3,
-  libusb1,
-  lz4,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  openssl,
-  perl,
-  phodav,
-  pixman,
-  pkg-config,
-  polkit,
-  python3,
-  spice-protocol,
-  usbredir,
-  vala,
-  wayland-protocols,
-  wayland-scanner,
-  zlib,
-  wrapGAppsHook3,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  withPolkit ? stdenv.hostPlatform.isLinux,
-}:
-
-# If this package is built with polkit support (withPolkit=true),
-# usb redirection requires spice-client-glib-usb-acl-helper to run setuid root.
-# The helper confirms via polkit that the user has an active session,
-# then adds a device acl entry for that user.
-# Example NixOS config to create a setuid wrapper for the helper:
-# security.wrappers.spice-client-glib-usb-acl-helper.source =
-#   "${pkgs.spice-gtk}/bin/spice-client-glib-usb-acl-helper";
-# On non-NixOS installations, make a setuid copy of the helper
-# outside the store and adjust PATH to find the setuid version.
-
-# If this package is built without polkit support (withPolkit=false),
-# usb redirection requires read-write access to usb devices.
-# This can be granted by adding users to a custom group like "usb"
-# and using a udev rule to put all usb devices in that group.
-# Example NixOS config:
-#  users.groups.usb = {};
-#  users.users.dummy.extraGroups = [ "usb" ];
-#  services.udev.extraRules = ''
-#    KERNEL=="*", SUBSYSTEMS=="usb", MODE="0664", GROUP="usb"
-#  '';
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "spice-gtk";
-  version = "0.43";
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "spice";
-    repo = "spice-gtk";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-e0B3shnXDwKMPvy1nyz/iNPPRGJbnygh0bqIufq/93g=";
-    fetchSubmodules = true;
-  };
-  # Required since we strip .git
-  postUnpack = ''
-    echo "${finalAttrs.version}" > source/.tarball-version
-  '';
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    perl
-    pkg-config
-    python3
-    python3.pkgs.pyparsing
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    wayland-scanner
-  ]
-  ++ lib.optionals withIntrospection [
-    gi-docgen
-    gobject-introspection
-    vala
-  ];
-
-  buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    cyrus_sasl
-    libepoxy
-    gtk3
-    json-glib
-    libcacard
-    libjpeg_turbo
-    libopus
-    libsoup_3
-    libusb1
-    lz4
-    openssl
-    phodav
-    pixman
-    spice-protocol
-    usbredir
-    zlib
-  ]
-  ++ lib.optionals withPolkit [
-    polkit
-    acl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libcap_ng
-    libdrm
-    wayland-protocols
-  ];
-
-  env.PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
-
-  mesonFlags = [
-    "-Dusb-acl-helper-dir=${placeholder "out"}/bin"
-    "-Dusb-ids-path=${hwdata}/share/hwdata/usb.ids"
-    (lib.mesonEnable "introspection" withIntrospection)
-    (lib.mesonEnable "vapi" withIntrospection)
-  ]
-  ++ lib.optionals (!withPolkit) [
-    "-Dpolkit=disabled"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    "-Dlibcap-ng=disabled"
-    "-Degl=disabled"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isMusl [
-    "-Dcoroutine=gthread" # Fixes "Function missing:makecontext"
-  ];
-
-  postPatch = ''
-    # get rid of absolute path to helper in store so we can use a setuid wrapper
-    substituteInPlace src/usb-acl-helper.c \
-      --replace-fail 'ACL_HELPER_PATH"/' '"'
-    # don't try to setcap/suid in a nix builder
-    substituteInPlace src/meson.build \
-      --replace-fail "meson.add_install_script('../build-aux/setcap-or-suid'," \
-      "# meson.add_install_script('../build-aux/setcap-or-suid',"
-
-    patchShebangs subprojects/keycodemapdb/tools/keymap-gen
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # don't use version script and don't export symbols
-    substituteInPlace src/meson.build \
-      --replace-fail "spice_gtk_version_script = [" "# spice_gtk_version_script = [" \
-      --replace-fail ",--version-script=@0@'.format(spice_client_glib_syms_path)" "'"
-  '';
-
-  meta = {
-    description = "GTK 3 SPICE widget";
-    longDescription = ''
-      spice-gtk is a GTK 3 SPICE widget. It features glib-based
-      objects for SPICE protocol parsing and a gtk widget for embedding
-      the SPICE display into other applications such as virt-manager.
-      Python bindings are available too.
-    '';
-
-    homepage = "https://www.spice-space.org/";
-    license = lib.licenses.lgpl21;
-    maintainers = [
-      lib.maintainers.xeji
-      lib.maintainers.theCapypara
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee88cde4d479..ebcde2cd995b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2861,6 +2861,8 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
+  spice-gtk = callPackage ../by-name/sp/spice-glib/package.nix { withGtk = true; };
+
   # to match naming of other package repositories
   spire-agent = spire.agent;
   spire-server = spire.server;
