From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-manuals: init at 49.0
Date: Sun, 08 Mar 2026 01:40:26 +0000
Message-ID: <497761.patch.4cac8c43f19e@nixpkgs.nixlore.dev>
In-Reply-To: <497761@nixpkgs.nixlore.dev>
References: <497761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497761/commits/4cac8c43f19ea39e7a922e8792e8b1fbf21b4af3
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-manuals/package.nix | 70 +++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-manuals/package.nix

diff --git a/pkgs/by-name/gn/gnome-manuals/package.nix b/pkgs/by-name/gn/gnome-manuals/package.nix
new file mode 100644
index 000000000000..16d40c101425
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-manuals/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  desktop-file-utils,
+  fetchurl,
+  flatpak,
+  glib,
+  gnome,
+  gom,
+  gtk4,
+  libadwaita,
+  libdex,
+  libfoundry,
+  libpanel,
+  meson,
+  ninja,
+  pkg-config,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-manuals";
+  version = "49.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/manuals/${lib.versions.major finalAttrs.version}/manuals-${finalAttrs.version}.tar.xz";
+    hash = "sha256-7WRGxMLSnCuQYrKoynJxzbrPx4z9tP3NDzvEjYyefwg=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    flatpak
+    glib
+    gom
+    gtk4
+    libadwaita
+    libdex
+    libfoundry
+    libpanel
+    webkitgtk_6_0
+  ];
+
+  strictDeps = true;
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${libpanel}/share")
+  '';
+
+  passthru.updateScript = gnome.updateScript {
+    packageName = "manuals";
+  };
+
+  meta = {
+    description = "Tool for browsing documentation";
+    mainProgram = "manuals";
+    homepage = "https://apps.gnome.org/Manuals/";
+    changelog = "https://gitlab.gnome.org/GNOME/manuals/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.gnome ];
+    platforms = lib.platforms.linux;
+  };
+})
