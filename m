From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: move to by-name
Date: Wed, 02 Sep 2026 04:04:08 +0000
Message-ID: <558992.patch.50407268e0df@nixpkgs.nixlore.dev>
In-Reply-To: <558992@nixpkgs.nixlore.dev>
References: <558992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558992/commits/50407268e0df5abd229f64b0dbdc648cf1289333
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsoup_3/package.nix      | 118 +++++++++++++++++++++
 pkgs/development/libraries/libsoup/3.x.nix | 118 ---------------------
 pkgs/top-level/all-packages.nix            |   2 -
 3 files changed, 118 insertions(+), 120 deletions(-)
 create mode 100644 pkgs/by-name/li/libsoup_3/package.nix
 delete mode 100644 pkgs/development/libraries/libsoup/3.x.nix

diff --git a/pkgs/by-name/li/libsoup_3/package.nix b/pkgs/by-name/li/libsoup_3/package.nix
new file mode 100644
index 000000000000..81a11f4cc0da
--- /dev/null
+++ b/pkgs/by-name/li/libsoup_3/package.nix
@@ -0,0 +1,118 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  glib,
+  meson,
+  ninja,
+  pkg-config,
+  gnome,
+  libsysprof-capture,
+  sqlite,
+  buildPackages,
+  gobject-introspection,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  vala,
+  libpsl,
+  python3,
+  gi-docgen,
+  brotli,
+  libnghttp2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libsoup";
+  version = "3.6.6";
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optional withIntrospection "devdoc";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    hash = "sha256-Ue0K4G+dWkD0Af9Fni5fZS+aUQt3MOE1nuZtFNSHJ0A=";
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
+    glib
+    python3
+  ]
+  ++ lib.optionals withIntrospection [
+    gi-docgen
+    gobject-introspection
+    vala
+  ];
+
+  buildInputs = [
+    sqlite
+    libpsl
+    glib.out
+    brotli
+    libnghttp2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libsysprof-capture
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  mesonFlags = [
+    "-Dtls_check=false" # glib-networking is a runtime dependency, not a compile-time dependency
+    "-Dgssapi=disabled"
+    "-Dntlm=disabled"
+    # Requires wstest from autobahn-testsuite.
+    "-Dautobahn=disabled"
+    # Requires gnutls, not added for closure size.
+    "-Dpkcs11_tests=disabled"
+
+    (lib.mesonEnable "docs" withIntrospection)
+    (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonEnable "sysprof" stdenv.hostPlatform.isLinux)
+    (lib.mesonEnable "vapi" withIntrospection)
+  ];
+
+  # TODO: For some reason the pkg-config setup hook does not pick this up.
+  env.PKG_CONFIG_PATH = "${libnghttp2.dev}/lib/pkgconfig";
+
+  # HSTS tests fail.
+  doCheck = false;
+  separateDebugInfo = true;
+
+  postPatch = ''
+    patchShebangs libsoup/
+  '';
+
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "libsoup_3";
+      packageName = "libsoup";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = {
+    description = "HTTP client/server library for GNOME";
+    homepage = "https://gitlab.gnome.org/GNOME/libsoup";
+    license = lib.licenses.lgpl2Plus;
+    changelog = "https://gitlab.gnome.org/GNOME/libsoup/-/blob/${version}/NEWS";
+    inherit (glib.meta) maintainers platforms teams;
+  };
+}
diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
deleted file mode 100644
index 81a11f4cc0da..000000000000
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  glib,
-  meson,
-  ninja,
-  pkg-config,
-  gnome,
-  libsysprof-capture,
-  sqlite,
-  buildPackages,
-  gobject-introspection,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  vala,
-  libpsl,
-  python3,
-  gi-docgen,
-  brotli,
-  libnghttp2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libsoup";
-  version = "3.6.6";
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optional withIntrospection "devdoc";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-Ue0K4G+dWkD0Af9Fni5fZS+aUQt3MOE1nuZtFNSHJ0A=";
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
-    glib
-    python3
-  ]
-  ++ lib.optionals withIntrospection [
-    gi-docgen
-    gobject-introspection
-    vala
-  ];
-
-  buildInputs = [
-    sqlite
-    libpsl
-    glib.out
-    brotli
-    libnghttp2
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libsysprof-capture
-  ];
-
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  mesonFlags = [
-    "-Dtls_check=false" # glib-networking is a runtime dependency, not a compile-time dependency
-    "-Dgssapi=disabled"
-    "-Dntlm=disabled"
-    # Requires wstest from autobahn-testsuite.
-    "-Dautobahn=disabled"
-    # Requires gnutls, not added for closure size.
-    "-Dpkcs11_tests=disabled"
-
-    (lib.mesonEnable "docs" withIntrospection)
-    (lib.mesonEnable "introspection" withIntrospection)
-    (lib.mesonEnable "sysprof" stdenv.hostPlatform.isLinux)
-    (lib.mesonEnable "vapi" withIntrospection)
-  ];
-
-  # TODO: For some reason the pkg-config setup hook does not pick this up.
-  env.PKG_CONFIG_PATH = "${libnghttp2.dev}/lib/pkgconfig";
-
-  # HSTS tests fail.
-  doCheck = false;
-  separateDebugInfo = true;
-
-  postPatch = ''
-    patchShebangs libsoup/
-  '';
-
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "libsoup_3";
-      packageName = "libsoup";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "HTTP client/server library for GNOME";
-    homepage = "https://gitlab.gnome.org/GNOME/libsoup";
-    license = lib.licenses.lgpl2Plus;
-    changelog = "https://gitlab.gnome.org/GNOME/libsoup/-/blob/${version}/NEWS";
-    inherit (glib.meta) maintainers platforms teams;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b3c7c74cdff..7a1549c03480 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6050,8 +6050,6 @@ with pkgs;
 
   libsigcxx30 = callPackage ../development/libraries/libsigcxx/3.0.nix { };
 
-  libsoup_3 = callPackage ../development/libraries/libsoup/3.x.nix { };
-
   libtorrent-rasterbar = libtorrent-rasterbar-2_0_x;
 
   libubox-nossl = libubox.override { with_ustream_ssl = false; };
