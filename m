From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] gnome-extensions-app: init at 51.alpha
Date: Thu, 03 Sep 2026 11:48:37 +0000
Message-ID: <559510.patch.85f01da4f932@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/85f01da4f93279a932853bf0ac48f281fadde77a
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-extensions-app

The "Extensions" app was removed from GNOME Shell and moved to its own repository.
---
 .../services/desktop-managers/gnome.nix       |  1 +
 .../gn/gnome-extensions-app/package.nix       | 70 +++++++++++++++++++
 .../gnome-extensions-app/shew-gir-path.patch  | 11 +++
 3 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-extensions-app/package.nix
 create mode 100644 pkgs/by-name/gn/gnome-extensions-app/shew-gir-path.patch

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index d6537622102f..97fff5959e97 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -461,6 +461,7 @@ in
             pkgs.gtk3.out # for gtk-launch program
             pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
             pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
+            pkgs.gnome-extensions-app
           ];
         in
         mandatoryPackages ++ removeExcluded optionalPackages;
diff --git a/pkgs/by-name/gn/gnome-extensions-app/package.nix b/pkgs/by-name/gn/gnome-extensions-app/package.nix
new file mode 100644
index 000000000000..18be66d3ea27
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-extensions-app/package.nix
@@ -0,0 +1,70 @@
+{
+  desktop-file-utils,
+  fetchurl,
+  gjs,
+  glib,
+  gnome,
+  gobject-introspection,
+  gtk4,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  stdenv,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-extensions-app";
+  version = "51.alpha";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-extensions-app/${lib.versions.major finalAttrs.version}/gnome-extensions-app-${finalAttrs.version}.tar.xz";
+    hash = "sha256-xgmY+rH2fnP86+qkDFgG3B6//W4esW47dHLcQmkcheY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patches = [
+    # Use absolute path for libshew installation to make our patched gobject-introspection
+    # aware of the location to hardcode in the generated GIR file.
+    ./shew-gir-path.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "gjs = find_program('gjs')" "gjs = find_program('${lib.getExe gjs}')"
+  '';
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    glib
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gjs
+    gtk4
+    libadwaita
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-extensions-app"; };
+  };
+
+  meta = {
+    description = "Small app for managing GNOME Shell extensions";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-extensions-app";
+    changelog = "https://gitlab.gnome.org/GNOME/gnome-extensions-app/-/blob/${finalAttrs.version}/NEWS";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.linux;
+    mainProgram = "gnome-extensions-app";
+  };
+})
diff --git a/pkgs/by-name/gn/gnome-extensions-app/shew-gir-path.patch b/pkgs/by-name/gn/gnome-extensions-app/shew-gir-path.patch
new file mode 100644
index 000000000000..6efdff420d04
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-extensions-app/shew-gir-path.patch
@@ -0,0 +1,11 @@
+--- a/subprojects/libshew/src/meson.build
++++ b/subprojects/libshew/src/meson.build
+@@ -15,7 +15,7 @@ shew_sources = [
+ libshew = library(full_name,
+   sources: shew_sources,
+   dependencies: [gtk_dep],
+-  install_dir: pkglibdir,
++  install_dir: get_option('prefix') / pkglibdir,
+   install: true,
+ )
+ 
