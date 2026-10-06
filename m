From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshy: init at 26.09
Date: Tue, 06 Oct 2026 08:42:20 +0000
Message-ID: <570811.patch.8c97387d80c3@nixpkgs.nixlore.dev>
In-Reply-To: <570811@nixpkgs.nixlore.dev>
References: <570811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570811/commits/8c97387d80c3b75227c86041e198f5fc9e971455
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK4/libadwaita client for MeshCore, built with Meson and wrapped
with wrapGAppsHook4 to fix up the Python module's PYTHONPATH and,
when the qrScanner option is enabled, zbar's LD_LIBRARY_PATH.

Assisted-by: GPT-6-Sol
---
 pkgs/by-name/me/meshy/package.nix | 108 ++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/me/meshy/package.nix

diff --git a/pkgs/by-name/me/meshy/package.nix b/pkgs/by-name/me/meshy/package.nix
new file mode 100644
index 000000000000..7aaeb993dd72
--- /dev/null
+++ b/pkgs/by-name/me/meshy/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  glib,
+  gtk4,
+  libadwaita,
+  libshumate,
+  geoclue2,
+  gobject-introspection,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  appstream,
+  gettext,
+  gst_all_1,
+  zbar,
+  qrScanner ? true,
+  shortcutsDialog ? lib.versionAtLeast libadwaita.version "1.8",
+}:
+let
+  python = python3.withPackages (
+    ps:
+    [
+      ps.pygobject3
+      ps.pycryptodome
+      ps.pyserial
+      ps.segno
+    ]
+    ++ lib.optionals qrScanner [
+      ps.pyzbar
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "meshy";
+  version = "26.09";
+
+  src = fetchFromCodeberg {
+    owner = "sesivany";
+    repo = "meshy";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-U23MuusLKePra/qe+J1Co7aeIwmVmKTegE8BM8j4md4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python
+    glib
+    gtk4
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+    appstream
+    gettext
+  ];
+
+  buildInputs = [
+    python
+    glib
+    gtk4
+    libadwaita
+    libshumate
+    geoclue2
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ]
+  ++ lib.optionals qrScanner [
+    zbar
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "qr_scanner" qrScanner)
+    (lib.mesonBool "shortcuts_dialog" shortcutsDialog)
+  ];
+
+  preFixup = ''
+    meshyInit="$(find "$out" -type f -path '*/meshy/__init__.py' -print -quit)"
+
+    if [ -z "$meshyInit" ]; then
+      echo "Meshy's Python module was not installed under $out" >&2
+      exit 1
+    fi
+
+    meshyPythonPath="$(dirname "$(dirname "$meshyInit")")"
+
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$meshyPythonPath:${python}/${python.sitePackages}"
+    )
+  ''
+  + lib.optionalString qrScanner ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ zbar ]}"
+    )
+  '';
+
+  meta = {
+    description = "GTK4/libadwaita client for MeshCore";
+    homepage = "https://codeberg.org/sesivany/meshy";
+    platforms = lib.platforms.linux;
+  };
+})
