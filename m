From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/52] mate.caja{,-with-extensions}: move to top-level
Date: Sun, 08 Feb 2026 21:25:29 +0000
Message-ID: <488488.patch.4a2cbd772b9e@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/4a2cbd772b9e55522bf742989640d10834cfc0f8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/caja-with-extensions/package.nix       | 69 ++++++++++++++++
 pkgs/by-name/ca/caja/package.nix              | 81 +++++++++++++++++++
 pkgs/desktops/mate/caja/default.nix           | 81 -------------------
 pkgs/desktops/mate/caja/with-extensions.nix   | 69 ----------------
 pkgs/desktops/mate/default.nix                |  4 +-
 5 files changed, 152 insertions(+), 152 deletions(-)
 create mode 100644 pkgs/by-name/ca/caja-with-extensions/package.nix
 create mode 100644 pkgs/by-name/ca/caja/package.nix
 delete mode 100644 pkgs/desktops/mate/caja/default.nix
 delete mode 100644 pkgs/desktops/mate/caja/with-extensions.nix

diff --git a/pkgs/by-name/ca/caja-with-extensions/package.nix b/pkgs/by-name/ca/caja-with-extensions/package.nix
new file mode 100644
index 000000000000..30724613c9d3
--- /dev/null
+++ b/pkgs/by-name/ca/caja-with-extensions/package.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  lib,
+  glib,
+  wrapGAppsHook3,
+  lndir,
+  caja,
+  cajaExtensions,
+  extensions ? [ ],
+  useDefaultExtensions ? true,
+}:
+
+let
+  selectedExtensions = extensions ++ (lib.optionals useDefaultExtensions cajaExtensions);
+in
+stdenv.mkDerivation {
+  pname = "${caja.pname}-with-extensions";
+  inherit (caja) version outputs;
+
+  src = null;
+
+  nativeBuildInputs = [
+    glib
+    wrapGAppsHook3
+    lndir
+  ];
+
+  buildInputs =
+    lib.forEach selectedExtensions (x: x.buildInputs)
+    ++ selectedExtensions
+    ++ [ caja ]
+    ++ caja.buildInputs;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    lndir -silent ${caja.out} $out
+    lndir -silent ${caja.man} $out
+
+    dbus_service_path="share/dbus-1/services/org.mate.freedesktop.FileManager1.service"
+    rm -f $out/share/applications/* "$out/$dbus_service_path"
+    for file in ${caja}/share/applications/*; do
+      substitute "$file" "$out/share/applications/$(basename $file)" \
+        --replace-fail "${caja}" "$out"
+    done
+    substitute "${caja}/$dbus_service_path" "$out/$dbus_service_path" \
+      --replace-fail "${caja}" "$out"
+
+    runHook postInstall
+  '';
+
+  preFixup = lib.optionalString (selectedExtensions != [ ]) ''
+    gappsWrapperArgs+=(
+      --set CAJA_EXTENSION_DIRS ${
+        lib.concatMapStringsSep ":" (x: "${x.outPath}/lib/caja/extensions-2.0") selectedExtensions
+      }
+    )
+  '';
+
+  inherit (caja) meta;
+}
diff --git a/pkgs/by-name/ca/caja/package.nix b/pkgs/by-name/ca/caja/package.nix
new file mode 100644
index 000000000000..463677b7a9ed
--- /dev/null
+++ b/pkgs/by-name/ca/caja/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  gettext,
+  gtk-layer-shell,
+  gtk3,
+  libnotify,
+  libxml2,
+  libexif,
+  exempi,
+  mate-desktop,
+  hicolor-icon-theme,
+  wayland,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "caja";
+  version = "1.28.0";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/caja-${finalAttrs.version}.tar.xz";
+    sha256 = "HjAUzhRVgX7C73TQnv37aDXYo3LtmhbvtZGe97ghlXo=";
+  };
+
+  patches = [
+    # wayland: ensure windows can be moved if compositor is using CSD
+    # https://github.com/mate-desktop/caja/pull/1787
+    (fetchpatch {
+      url = "https://github.com/mate-desktop/caja/commit/b0fb727c62ef9f45865d5d7974df7b79bcf0d133.patch";
+      hash = "sha256-2QAXveJnrPPyFSBST6wQcXz9PRsJVdt4iSYy0gubDAs=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk-layer-shell
+    gtk3
+    libnotify
+    libxml2
+    libexif
+    exempi
+    mate-desktop
+    hicolor-icon-theme
+    wayland
+  ];
+
+  configureFlags = [ "--disable-update-mimedb" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/caja";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "File manager for the MATE desktop";
+    homepage = "https://mate-desktop.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/caja/default.nix b/pkgs/desktops/mate/caja/default.nix
deleted file mode 100644
index 463677b7a9ed..000000000000
--- a/pkgs/desktops/mate/caja/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  gettext,
-  gtk-layer-shell,
-  gtk3,
-  libnotify,
-  libxml2,
-  libexif,
-  exempi,
-  mate-desktop,
-  hicolor-icon-theme,
-  wayland,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "caja";
-  version = "1.28.0";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/caja-${finalAttrs.version}.tar.xz";
-    sha256 = "HjAUzhRVgX7C73TQnv37aDXYo3LtmhbvtZGe97ghlXo=";
-  };
-
-  patches = [
-    # wayland: ensure windows can be moved if compositor is using CSD
-    # https://github.com/mate-desktop/caja/pull/1787
-    (fetchpatch {
-      url = "https://github.com/mate-desktop/caja/commit/b0fb727c62ef9f45865d5d7974df7b79bcf0d133.patch";
-      hash = "sha256-2QAXveJnrPPyFSBST6wQcXz9PRsJVdt4iSYy0gubDAs=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk-layer-shell
-    gtk3
-    libnotify
-    libxml2
-    libexif
-    exempi
-    mate-desktop
-    hicolor-icon-theme
-    wayland
-  ];
-
-  configureFlags = [ "--disable-update-mimedb" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/caja";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "File manager for the MATE desktop";
-    homepage = "https://mate-desktop.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
diff --git a/pkgs/desktops/mate/caja/with-extensions.nix b/pkgs/desktops/mate/caja/with-extensions.nix
deleted file mode 100644
index 30724613c9d3..000000000000
--- a/pkgs/desktops/mate/caja/with-extensions.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  stdenv,
-  lib,
-  glib,
-  wrapGAppsHook3,
-  lndir,
-  caja,
-  cajaExtensions,
-  extensions ? [ ],
-  useDefaultExtensions ? true,
-}:
-
-let
-  selectedExtensions = extensions ++ (lib.optionals useDefaultExtensions cajaExtensions);
-in
-stdenv.mkDerivation {
-  pname = "${caja.pname}-with-extensions";
-  inherit (caja) version outputs;
-
-  src = null;
-
-  nativeBuildInputs = [
-    glib
-    wrapGAppsHook3
-    lndir
-  ];
-
-  buildInputs =
-    lib.forEach selectedExtensions (x: x.buildInputs)
-    ++ selectedExtensions
-    ++ [ caja ]
-    ++ caja.buildInputs;
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    lndir -silent ${caja.out} $out
-    lndir -silent ${caja.man} $out
-
-    dbus_service_path="share/dbus-1/services/org.mate.freedesktop.FileManager1.service"
-    rm -f $out/share/applications/* "$out/$dbus_service_path"
-    for file in ${caja}/share/applications/*; do
-      substitute "$file" "$out/share/applications/$(basename $file)" \
-        --replace-fail "${caja}" "$out"
-    done
-    substitute "${caja}/$dbus_service_path" "$out/$dbus_service_path" \
-      --replace-fail "${caja}" "$out"
-
-    runHook postInstall
-  '';
-
-  preFixup = lib.optionalString (selectedExtensions != [ ]) ''
-    gappsWrapperArgs+=(
-      --set CAJA_EXTENSION_DIRS ${
-        lib.concatMapStringsSep ":" (x: "${x.outPath}/lib/caja/extensions-2.0") selectedExtensions
-      }
-    )
-  '';
-
-  inherit (caja) meta;
-}
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 0aeb0cd23f70..88a9375640fb 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -21,8 +21,6 @@ let
           url = if url == null then "https://git.mate-desktop.org/${pname}" else url;
         };
 
-      caja = callPackage ./caja { };
-      caja-with-extensions = callPackage ./caja/with-extensions.nix { };
       mate-panel = callPackage ./mate-panel { };
       mate-panel-with-applets = callPackage ./mate-panel/with-applets.nix { };
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
@@ -127,4 +125,6 @@ lib.makeScope pkgs.newScope packages
   python-caja = lib.warnOnInstantiate "‘mate.python-caja’ was moved to top-level. Please use ‘pkgs.python-caja’ directly" pkgs.python-caja; # Added on 2026-02-08
   caja-dropbox = lib.warnOnInstantiate "‘mate.caja-dropbox’ was moved to top-level. Please use ‘pkgs.caja-dropbox’ directly" pkgs.caja-dropbox; # Added on 2026-02-08
   caja-extensions = lib.warnOnInstantiate "‘mate.caja-extensions’ was moved to top-level. Please use ‘pkgs.caja-extensions’ directly" pkgs.caja-extensions; # Added on 2026-02-08
+  caja = lib.warnOnInstantiate "‘mate.caja’ was moved to top-level. Please use ‘pkgs.caja’ directly" pkgs.caja; # Added on 2026-02-08
+  caja-with-extensions = lib.warnOnInstantiate "‘mate.caja-with-extensions’ was moved to top-level. Please use ‘pkgs.caja-with-extensions’ directly" pkgs.caja-with-extensions; # Added on 2026-02-08
 }
