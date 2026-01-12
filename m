From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] gcr{,_4}: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:42 +0000
Message-ID: <479415.patch.10faacd9e53d@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/10faacd9e53d5cfb7800acf0bcd80fdb240d7421
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gc/gcr/package.nix            | 132 ++++++++++++++++++++
 pkgs/by-name/gc/gcr_4/package.nix          | 138 +++++++++++++++++++++
 pkgs/development/libraries/gcr/4.nix       | 138 ---------------------
 pkgs/development/libraries/gcr/default.nix | 132 --------------------
 pkgs/top-level/all-packages.nix            |   4 -
 5 files changed, 270 insertions(+), 274 deletions(-)
 create mode 100644 pkgs/by-name/gc/gcr/package.nix
 create mode 100644 pkgs/by-name/gc/gcr_4/package.nix
 delete mode 100644 pkgs/development/libraries/gcr/4.nix
 delete mode 100644 pkgs/development/libraries/gcr/default.nix

diff --git a/pkgs/by-name/gc/gcr/package.nix b/pkgs/by-name/gc/gcr/package.nix
new file mode 100644
index 000000000000..49f11feb1e48
--- /dev/null
+++ b/pkgs/by-name/gc/gcr/package.nix
@@ -0,0 +1,132 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  meson,
+  ninja,
+  gettext,
+  gnupg,
+  p11-kit,
+  glib,
+  libgcrypt,
+  libtasn1,
+  gtk3,
+  pango,
+  libsecret,
+  openssh,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
+  gobject-introspection,
+  wrapGAppsHook3,
+  gi-docgen,
+  vala,
+  gnome,
+  python3,
+  shared-mime-info,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gcr";
+  version = "3.41.2";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gcr/${lib.versions.majorMinor version}/gcr-${version}.tar.xz";
+    sha256 = "utEPPFU6DhhUZJq1nFskNNoiyhpUrmE48fU5YVZ+Grc=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    python3
+    ninja
+    gettext
+    gobject-introspection
+    gi-docgen
+    wrapGAppsHook3
+    vala
+    shared-mime-info
+    openssh
+  ];
+
+  buildInputs = [
+    libgcrypt
+    libtasn1
+    pango
+    libsecret
+    openssh
+  ]
+  ++ lib.optionals systemdSupport [
+    systemd
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gtk3
+    p11-kit
+  ];
+
+  nativeCheckInputs = [
+    python3
+  ];
+
+  mesonFlags = [
+    # We are still using ssh-agent from gnome-keyring.
+    # https://github.com/NixOS/nixpkgs/issues/140824
+    "-Dssh_agent=false"
+    "-Dgpg_path=${lib.getBin gnupg}/bin/gpg"
+  ]
+  ++ lib.optionals (!systemdSupport) [
+    "-Dsystemd=disabled"
+  ];
+
+  doCheck = false; # fails 21 out of 603 tests, needs dbus daemon
+
+  env.PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
+
+  postPatch = ''
+    patchShebangs gcr/fixtures/
+
+    chmod +x meson_post_install.py
+    patchShebangs meson_post_install.py
+    substituteInPlace meson_post_install.py --replace ".so" "${stdenv.hostPlatform.extensions.sharedLibrary}"
+  '';
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gcr";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.gnome ];
+    description = "GNOME crypto services (daemon and tools)";
+    mainProgram = "gcr-viewer";
+    homepage = "https://gitlab.gnome.org/GNOME/gcr";
+    license = lib.licenses.lgpl2Plus;
+
+    longDescription = ''
+      GCR is a library for displaying certificates, and crypto UI, accessing
+      key stores. It also provides the viewer for crypto files on the GNOME
+      desktop.
+
+      GCK is a library for accessing PKCS#11 modules like smart cards, in a
+      (G)object oriented way.
+    '';
+  };
+}
diff --git a/pkgs/by-name/gc/gcr_4/package.nix b/pkgs/by-name/gc/gcr_4/package.nix
new file mode 100644
index 000000000000..9527d9837cb0
--- /dev/null
+++ b/pkgs/by-name/gc/gcr_4/package.nix
@@ -0,0 +1,138 @@
+{
+  pkgs,
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  meson,
+  ninja,
+  gettext,
+  gnupg,
+  p11-kit,
+  glib,
+  libgcrypt,
+  libtasn1,
+  gtk4,
+  pango,
+  libsecret,
+  openssh,
+  systemd,
+  gobject-introspection,
+  wrapGAppsHook4,
+  vala,
+  gi-docgen,
+  gnome,
+  python3,
+  shared-mime-info,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+}:
+let
+  ini = pkgs.formats.ini { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gcr";
+  version = "4.4.0.1";
+
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+    "devdoc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gcr/${lib.versions.majorMinor finalAttrs.version}/gcr-${finalAttrs.version}.tar.xz";
+    hash = "sha256-DDw0Hkn59PJTKkiEUJgEGQoMJmPmEgNguymMXRdKgJg=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    gettext
+    gobject-introspection
+    gi-docgen
+    wrapGAppsHook4
+    vala
+    gi-docgen
+    shared-mime-info
+  ];
+
+  buildInputs = [
+    libgcrypt
+    libtasn1
+    pango
+    libsecret
+    openssh
+    gtk4
+  ]
+  ++ lib.optionals systemdSupport [
+    systemd
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    p11-kit
+  ];
+
+  nativeCheckInputs = [
+    python3
+  ];
+
+  mesonFlags = [
+    "-Dgpg_path=${lib.getBin gnupg}/bin/gpg"
+    (lib.mesonEnable "systemd" systemdSupport)
+    "--cross-file=${
+      ini.generate "cross-file.conf" {
+        binaries = {
+          ssh-add = "'${lib.getExe' openssh "ssh-add"}'";
+          ssh-agent = "'${lib.getExe' openssh "ssh-agent"}'";
+        }
+        // lib.optionalAttrs systemdSupport {
+          systemctl = "'${lib.getExe' systemd "systemctl"}'";
+        };
+      }
+    }"
+  ];
+
+  doCheck = false; # fails 21 out of 603 tests, needs dbus daemon
+
+  env.PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
+
+  postPatch = ''
+    patchShebangs gcr/fixtures/
+  '';
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "gcr_4";
+      packageName = "gcr";
+      versionPolicy = "ninety-micro-unstable";
+    };
+  };
+
+  meta = {
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.gnome ];
+    description = "GNOME crypto services (daemon and tools)";
+    mainProgram = "gcr-viewer-gtk4";
+    homepage = "https://gitlab.gnome.org/GNOME/gcr";
+    license = lib.licenses.lgpl2Plus;
+
+    longDescription = ''
+      GCR is a library for displaying certificates, and crypto UI, accessing
+      key stores. It also provides the viewer for crypto files on the GNOME
+      desktop.
+
+      GCK is a library for accessing PKCS#11 modules like smart cards, in a
+      (G)object oriented way.
+    '';
+  };
+})
diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
deleted file mode 100644
index 9527d9837cb0..000000000000
--- a/pkgs/development/libraries/gcr/4.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  pkgs,
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  gettext,
-  gnupg,
-  p11-kit,
-  glib,
-  libgcrypt,
-  libtasn1,
-  gtk4,
-  pango,
-  libsecret,
-  openssh,
-  systemd,
-  gobject-introspection,
-  wrapGAppsHook4,
-  vala,
-  gi-docgen,
-  gnome,
-  python3,
-  shared-mime-info,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-}:
-let
-  ini = pkgs.formats.ini { };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gcr";
-  version = "4.4.0.1";
-
-  outputs = [
-    "out"
-    "bin"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gcr/${lib.versions.majorMinor finalAttrs.version}/gcr-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DDw0Hkn59PJTKkiEUJgEGQoMJmPmEgNguymMXRdKgJg=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    gettext
-    gobject-introspection
-    gi-docgen
-    wrapGAppsHook4
-    vala
-    gi-docgen
-    shared-mime-info
-  ];
-
-  buildInputs = [
-    libgcrypt
-    libtasn1
-    pango
-    libsecret
-    openssh
-    gtk4
-  ]
-  ++ lib.optionals systemdSupport [
-    systemd
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    p11-kit
-  ];
-
-  nativeCheckInputs = [
-    python3
-  ];
-
-  mesonFlags = [
-    "-Dgpg_path=${lib.getBin gnupg}/bin/gpg"
-    (lib.mesonEnable "systemd" systemdSupport)
-    "--cross-file=${
-      ini.generate "cross-file.conf" {
-        binaries = {
-          ssh-add = "'${lib.getExe' openssh "ssh-add"}'";
-          ssh-agent = "'${lib.getExe' openssh "ssh-agent"}'";
-        }
-        // lib.optionalAttrs systemdSupport {
-          systemctl = "'${lib.getExe' systemd "systemctl"}'";
-        };
-      }
-    }"
-  ];
-
-  doCheck = false; # fails 21 out of 603 tests, needs dbus daemon
-
-  env.PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
-
-  postPatch = ''
-    patchShebangs gcr/fixtures/
-  '';
-
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "gcr_4";
-      packageName = "gcr";
-      versionPolicy = "ninety-micro-unstable";
-    };
-  };
-
-  meta = {
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.gnome ];
-    description = "GNOME crypto services (daemon and tools)";
-    mainProgram = "gcr-viewer-gtk4";
-    homepage = "https://gitlab.gnome.org/GNOME/gcr";
-    license = lib.licenses.lgpl2Plus;
-
-    longDescription = ''
-      GCR is a library for displaying certificates, and crypto UI, accessing
-      key stores. It also provides the viewer for crypto files on the GNOME
-      desktop.
-
-      GCK is a library for accessing PKCS#11 modules like smart cards, in a
-      (G)object oriented way.
-    '';
-  };
-})
diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
deleted file mode 100644
index 49f11feb1e48..000000000000
--- a/pkgs/development/libraries/gcr/default.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  gettext,
-  gnupg,
-  p11-kit,
-  glib,
-  libgcrypt,
-  libtasn1,
-  gtk3,
-  pango,
-  libsecret,
-  openssh,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
-  gobject-introspection,
-  wrapGAppsHook3,
-  gi-docgen,
-  vala,
-  gnome,
-  python3,
-  shared-mime-info,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gcr";
-  version = "3.41.2";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gcr/${lib.versions.majorMinor version}/gcr-${version}.tar.xz";
-    sha256 = "utEPPFU6DhhUZJq1nFskNNoiyhpUrmE48fU5YVZ+Grc=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    python3
-    ninja
-    gettext
-    gobject-introspection
-    gi-docgen
-    wrapGAppsHook3
-    vala
-    shared-mime-info
-    openssh
-  ];
-
-  buildInputs = [
-    libgcrypt
-    libtasn1
-    pango
-    libsecret
-    openssh
-  ]
-  ++ lib.optionals systemdSupport [
-    systemd
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    gtk3
-    p11-kit
-  ];
-
-  nativeCheckInputs = [
-    python3
-  ];
-
-  mesonFlags = [
-    # We are still using ssh-agent from gnome-keyring.
-    # https://github.com/NixOS/nixpkgs/issues/140824
-    "-Dssh_agent=false"
-    "-Dgpg_path=${lib.getBin gnupg}/bin/gpg"
-  ]
-  ++ lib.optionals (!systemdSupport) [
-    "-Dsystemd=disabled"
-  ];
-
-  doCheck = false; # fails 21 out of 603 tests, needs dbus daemon
-
-  env.PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
-
-  postPatch = ''
-    patchShebangs gcr/fixtures/
-
-    chmod +x meson_post_install.py
-    patchShebangs meson_post_install.py
-    substituteInPlace meson_post_install.py --replace ".so" "${stdenv.hostPlatform.extensions.sharedLibrary}"
-  '';
-
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gcr";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.gnome ];
-    description = "GNOME crypto services (daemon and tools)";
-    mainProgram = "gcr-viewer";
-    homepage = "https://gitlab.gnome.org/GNOME/gcr";
-    license = lib.licenses.lgpl2Plus;
-
-    longDescription = ''
-      GCR is a library for displaying certificates, and crypto UI, accessing
-      key stores. It also provides the viewer for crypto files on the GNOME
-      desktop.
-
-      GCK is a library for accessing PKCS#11 modules like smart cards, in a
-      (G)object oriented way.
-    '';
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 695a0f013f1d..426738d42c11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6787,10 +6787,6 @@ with pkgs;
 
   gamt = callPackage ../by-name/am/amtterm/package.nix { withGamt = true; };
 
-  gcr = callPackage ../development/libraries/gcr { };
-
-  gcr_4 = callPackage ../development/libraries/gcr/4.nix { };
-
   gecode_3 = callPackage ../development/libraries/gecode/3.nix { };
   gecode_6 = qt5.callPackage ../development/libraries/gecode { };
   gecode = gecode_6;
