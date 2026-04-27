From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] phosh-mobile-settings: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:13 +0000
Message-ID: <514031.patch.8149a3cb5820@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/8149a3cb582063a78764be5a2e75144e9f2c3402
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phosh/phosh-mobile-settings.nix           | 145 ------------------
 .../ph/phosh-mobile-settings/package.nix      | 145 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 145 insertions(+), 149 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
 create mode 100644 pkgs/by-name/ph/phosh-mobile-settings/package.nix

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
deleted file mode 100644
index fe228d20af6c..000000000000
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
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
-  desktop-file-utils,
-  feedbackd,
-  gtk4,
-  libadwaita,
-  lm_sensors,
-  phoc,
-  phosh,
-  wayland-protocols,
-  json-glib,
-  gsound,
-  gmobile,
-  gnome-desktop,
-  libpulseaudio,
-  libportal,
-  libportal-gtk4,
-  glib,
-  libyaml,
-  mobile-broadband-provider-info,
-  modemmanager,
-  gobject-introspection,
-  appstream,
-  gst_all_1,
-}:
-
-let
-  # Derived from subprojects/gvc.wrap
-  gvc = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "guidog";
-    repo = "libgnome-volume-control";
-    rev = "d2442f455844e5292cb4a74ffc66ecc8d7595a9f";
-    hash = "sha256-10n441b7m/mvQRdrmEsxGxqjKUWzjGvnzJy256NZN5s=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
-  };
-  # Derived from subprojects/glibcellbroadcast.wrap
-  libcellbroadcast = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "devrtz";
-    repo = "cellbroadcastd";
-    tag = "v0.0.2";
-    hash = "sha256-rs9MoC54sVrs3HK0cbX4msYWA63y+DlDOZ5LboVtW9Y=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
-  };
-  # Derived from subprojects/libcellbroadcast/subprojects/gvdb.wrap
-  gvdb = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "gvdb";
-    rev = "4758f6fb7f889e074e13df3f914328f3eecb1fd3";
-    hash = "sha256-4mqoHPlrMPenoGPwDqbtv4/rJ/uq9Skcm82pRvOxNIk=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "phosh-mobile-settings";
-  version = "0.54.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    group = "World";
-    owner = "Phosh";
-    repo = "phosh-mobile-settings";
-    rev = "v${version}";
-    hash = "sha256-TuwxzzalNhNJwPmmPJmxsHebzksPYv8jV6K0vYntQIw=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    phosh
-    pkg-config
-    wayland-scanner
-    wrapGAppsHook4
-    glib.dev
-    gobject-introspection
-    appstream
-  ];
-
-  buildInputs = [
-    desktop-file-utils
-    feedbackd
-    gtk4
-    libadwaita
-    lm_sensors
-    phoc
-    wayland-protocols
-    json-glib
-    gsound
-    gmobile
-    gnome-desktop
-    libpulseaudio
-    libportal
-    libportal-gtk4
-    libyaml
-    mobile-broadband-provider-info
-    modemmanager
-    gst_all_1.gst-plugins-base
-  ];
-
-  postPatch = ''
-    ln -s ${gvc} subprojects/gvc
-    ln -s ${libcellbroadcast} subprojects/libcellbroadcast
-    ln -s ${gvdb} subprojects/gvdb
-  '';
-
-  postInstall = ''
-    # this is optional, but without it phosh-mobile-settings won't know about lock screen plugins
-    ln -s '${phosh}/lib/phosh' "$out/lib/phosh"
-    glib-compile-schemas "$out/share/glib-2.0/schemas"
-  '';
-
-  passthru = {
-    tests.phosh = nixosTests.phosh;
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Settings app for mobile specific things";
-    mainProgram = "phosh-mobile-settings";
-    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings";
-    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/blob/v${version}/debian/changelog";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      rvl
-      armelclo
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/ph/phosh-mobile-settings/package.nix b/pkgs/by-name/ph/phosh-mobile-settings/package.nix
new file mode 100644
index 000000000000..fe228d20af6c
--- /dev/null
+++ b/pkgs/by-name/ph/phosh-mobile-settings/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  nixosTests,
+  nix-update-script,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  feedbackd,
+  gtk4,
+  libadwaita,
+  lm_sensors,
+  phoc,
+  phosh,
+  wayland-protocols,
+  json-glib,
+  gsound,
+  gmobile,
+  gnome-desktop,
+  libpulseaudio,
+  libportal,
+  libportal-gtk4,
+  glib,
+  libyaml,
+  mobile-broadband-provider-info,
+  modemmanager,
+  gobject-introspection,
+  appstream,
+  gst_all_1,
+}:
+
+let
+  # Derived from subprojects/gvc.wrap
+  gvc = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "guidog";
+    repo = "libgnome-volume-control";
+    rev = "d2442f455844e5292cb4a74ffc66ecc8d7595a9f";
+    hash = "sha256-10n441b7m/mvQRdrmEsxGxqjKUWzjGvnzJy256NZN5s=";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
+    forceFetchGit = true;
+  };
+  # Derived from subprojects/glibcellbroadcast.wrap
+  libcellbroadcast = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "devrtz";
+    repo = "cellbroadcastd";
+    tag = "v0.0.2";
+    hash = "sha256-rs9MoC54sVrs3HK0cbX4msYWA63y+DlDOZ5LboVtW9Y=";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
+    forceFetchGit = true;
+  };
+  # Derived from subprojects/libcellbroadcast/subprojects/gvdb.wrap
+  gvdb = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "gvdb";
+    rev = "4758f6fb7f889e074e13df3f914328f3eecb1fd3";
+    hash = "sha256-4mqoHPlrMPenoGPwDqbtv4/rJ/uq9Skcm82pRvOxNIk=";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
+    forceFetchGit = true;
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "phosh-mobile-settings";
+  version = "0.54.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "Phosh";
+    repo = "phosh-mobile-settings";
+    rev = "v${version}";
+    hash = "sha256-TuwxzzalNhNJwPmmPJmxsHebzksPYv8jV6K0vYntQIw=";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
+    forceFetchGit = true;
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    phosh
+    pkg-config
+    wayland-scanner
+    wrapGAppsHook4
+    glib.dev
+    gobject-introspection
+    appstream
+  ];
+
+  buildInputs = [
+    desktop-file-utils
+    feedbackd
+    gtk4
+    libadwaita
+    lm_sensors
+    phoc
+    wayland-protocols
+    json-glib
+    gsound
+    gmobile
+    gnome-desktop
+    libpulseaudio
+    libportal
+    libportal-gtk4
+    libyaml
+    mobile-broadband-provider-info
+    modemmanager
+    gst_all_1.gst-plugins-base
+  ];
+
+  postPatch = ''
+    ln -s ${gvc} subprojects/gvc
+    ln -s ${libcellbroadcast} subprojects/libcellbroadcast
+    ln -s ${gvdb} subprojects/gvdb
+  '';
+
+  postInstall = ''
+    # this is optional, but without it phosh-mobile-settings won't know about lock screen plugins
+    ln -s '${phosh}/lib/phosh' "$out/lib/phosh"
+    glib-compile-schemas "$out/share/glib-2.0/schemas"
+  '';
+
+  passthru = {
+    tests.phosh = nixosTests.phosh;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Settings app for mobile specific things";
+    mainProgram = "phosh-mobile-settings";
+    homepage = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings";
+    changelog = "https://gitlab.gnome.org/World/Phosh/phosh-mobile-settings/-/blob/v${version}/debian/changelog";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      rvl
+      armelclo
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7179cf8dd4f..df5e2882b700 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2954,10 +2954,6 @@ with pkgs;
 
   phosh = callPackage ../applications/window-managers/phosh { };
 
-  phosh-mobile-settings =
-    callPackage ../applications/window-managers/phosh/phosh-mobile-settings.nix
-      { };
-
   inherit (callPackages ../tools/security/pinentry { })
     pinentry-curses
     pinentry-emacs
