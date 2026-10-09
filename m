From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] {phosh,phosh-mobile-settings}: sort inputs, use finalAttrs
Date: Fri, 09 Oct 2026 23:12:10 +0000
Message-ID: <572284.patch.7353c01e6b86@nixpkgs.nixlore.dev>
In-Reply-To: <572284@nixpkgs.nixlore.dev>
References: <572284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572284/commits/7353c01e6b86fc2c849d3cc01f0a0810b5ee0fe5
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phosh/phosh-mobile-settings.nix           | 78 +++++++--------
 pkgs/by-name/ph/phosh/package.nix             | 96 +++++++++----------
 2 files changed, 87 insertions(+), 87 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index fe228d20af6c..37701af95bcc 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -1,36 +1,36 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  nixosTests,
-  nix-update-script,
-  meson,
-  ninja,
-  pkg-config,
-  wayland-scanner,
-  wrapGAppsHook4,
+  appstream,
   desktop-file-utils,
   feedbackd,
-  gtk4,
-  libadwaita,
-  lm_sensors,
-  phoc,
-  phosh,
-  wayland-protocols,
-  json-glib,
-  gsound,
+  fetchFromGitLab,
+  glib,
   gmobile,
   gnome-desktop,
-  libpulseaudio,
+  gobject-introspection,
+  gsound,
+  gst_all_1,
+  gtk4,
+  json-glib,
+  lib,
+  libadwaita,
   libportal,
   libportal-gtk4,
-  glib,
+  libpulseaudio,
   libyaml,
+  lm_sensors,
+  meson,
   mobile-broadband-provider-info,
   modemmanager,
-  gobject-introspection,
-  appstream,
-  gst_all_1,
+  ninja,
+  nix-update-script,
+  nixosTests,
+  phoc,
+  phosh,
+  pkg-config,
+  stdenv,
+  wayland-protocols,
+  wayland-scanner,
+  wrapGAppsHook4,
 }:
 
 let
@@ -65,7 +65,7 @@ let
     forceFetchGit = true;
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "phosh-mobile-settings";
   version = "0.54.0";
 
@@ -74,43 +74,43 @@ stdenv.mkDerivation rec {
     group = "World";
     owner = "Phosh";
     repo = "phosh-mobile-settings";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-TuwxzzalNhNJwPmmPJmxsHebzksPYv8jV6K0vYntQIw=";
     # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
     forceFetchGit = true;
   };
 
   nativeBuildInputs = [
+    appstream
+    glib.dev
+    gobject-introspection
     meson
     ninja
     phosh
     pkg-config
     wayland-scanner
     wrapGAppsHook4
-    glib.dev
-    gobject-introspection
-    appstream
   ];
 
   buildInputs = [
     desktop-file-utils
     feedbackd
-    gtk4
-    libadwaita
-    lm_sensors
-    phoc
-    wayland-protocols
-    json-glib
-    gsound
     gmobile
     gnome-desktop
-    libpulseaudio
+    gsound
+    gst_all_1.gst-plugins-base
+    gtk4
+    json-glib
+    libadwaita
     libportal
     libportal-gtk4
+    libpulseaudio
     libyaml
+    lm_sensors
     mobile-broadband-provider-info
     modemmanager
-    gst_all_1.gst-plugins-base
+    phoc
+    wayland-protocols
   ];
 
   postPatch = ''
@@ -134,7 +134,7 @@ stdenv.mkDerivation rec {
     description = "Settings app for mobile specific things";
     mainProgram = "phosh-mobile-settings";
     homepage = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings";
-    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/blob/v${version}/debian/changelog";
+    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/blob/v${finalAttrs.version}/debian/changelog";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       rvl
@@ -142,4 +142,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index 490ba74c9ae2..bf87aff70d8f 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -1,49 +1,49 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  nix-update-script,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  wayland-scanner,
-  wrapGAppsHook4,
-  libadwaita,
-  libhandy,
-  libxkbcommon,
-  libgudev,
+  appstream,
   callaudiod,
-  pulseaudio,
+  dbus,
+  docutils,
   evince,
+  evolution-data-server,
+  feedbackd,
+  fetchFromGitLab,
+  gcr_3,
+  gi-docgen,
   glib,
-  modemmanager,
-  gtk4,
+  gmobile,
   gnome-bluetooth,
   gnome-control-center,
   gnome-desktop,
   gnome-session,
   gnome-shell,
-  gcr_3,
+  gobject-introspection,
+  gtk4,
+  lib,
+  libadwaita,
+  libgudev,
+  libhandy,
+  libsecret,
+  libxkbcommon,
+  meson,
+  modemmanager,
+  networkmanager,
+  ninja,
+  nix-update-script,
+  nixosTests,
   pam,
+  phoc,
+  pkg-config,
+  polkit,
+  pulseaudio,
+  python3,
+  qrcodegen,
+  stdenv,
   systemdLibs,
   upower,
   wayland,
-  dbus,
+  wayland-scanner,
+  wrapGAppsHook4,
   xvfb-run,
-  phoc,
-  feedbackd,
-  networkmanager,
-  polkit,
-  libsecret,
-  evolution-data-server,
-  nixosTests,
-  gmobile,
-  appstream,
-  qrcodegen,
-  gobject-introspection,
-  docutils,
-  gi-docgen,
 }:
 
 let
@@ -86,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    docutils
+    gi-docgen
     libadwaita
     meson
     ninja
@@ -93,38 +95,36 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     wayland-scanner
     wrapGAppsHook4
-    docutils
-    gi-docgen
   ];
 
   buildInputs = [
-    evince
-    phoc
-    libhandy
-    libsecret
-    libxkbcommon
-    libgudev
+    appstream
     callaudiod
+    evince
     evolution-data-server
-    pulseaudio
-    modemmanager
+    feedbackd
     gcr_3
-    networkmanager
-    polkit
     gmobile
     gnome-bluetooth
     gnome-control-center
     gnome-desktop
     gnome-session
+    gobject-introspection
     gtk4
+    libgudev
+    libhandy
+    libsecret
+    libxkbcommon
+    modemmanager
+    networkmanager
     pam
+    phoc
+    polkit
+    pulseaudio
+    qrcodegen
     systemdLibs
     upower
     wayland
-    feedbackd
-    appstream
-    qrcodegen
-    gobject-introspection
   ];
 
   nativeCheckInputs = [
