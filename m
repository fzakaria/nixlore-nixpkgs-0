From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] xfce4-sensors-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:14 +0000
Message-ID: <447235.patch.7f02df6c6137@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/7f02df6c6137f05ef5e178ccfcd4f03b36e5775f
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-sensors-plugin/package.nix       | 73 +++++++++++++++++++
 .../xfce4-sensors-plugin/default.nix          | 73 -------------------
 2 files changed, 73 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
new file mode 100644
index 000000000000..a0d57d814510
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libX11,
+  libXext,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  libnotify,
+  lm_sensors,
+  libXNVCtrl,
+  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform libXNVCtrl,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-sensors-plugin";
+  version = "1.5.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-sensors-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-sensors-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-hARCuH/d3NhZW9n4Pqi4H3cf4pa7nSq/Dhl54ghyeuk=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libX11
+    libXext
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    libnotify
+    lm_sensors
+  ]
+  ++ lib.optionals nvidiaSupport [ libXNVCtrl ];
+
+  mesonFlags = [
+    (lib.mesonEnable "xnvctrl" nvidiaSupport)
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-sensors-plugin";
+    rev-prefix = "xfce4-sensors-plugin-";
+  };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-sensors-plugin";
+    description = "Panel plug-in for different sensors using acpi, lm_sensors and hddtemp";
+    mainProgram = "xfce4-sensors";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix
deleted file mode 100644
index a0d57d814510..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libX11,
-  libXext,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  libnotify,
-  lm_sensors,
-  libXNVCtrl,
-  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform libXNVCtrl,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-sensors-plugin";
-  version = "1.5.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-sensors-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-sensors-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hARCuH/d3NhZW9n4Pqi4H3cf4pa7nSq/Dhl54ghyeuk=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libX11
-    libXext
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    libnotify
-    lm_sensors
-  ]
-  ++ lib.optionals nvidiaSupport [ libXNVCtrl ];
-
-  mesonFlags = [
-    (lib.mesonEnable "xnvctrl" nvidiaSupport)
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-sensors-plugin";
-    rev-prefix = "xfce4-sensors-plugin-";
-  };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-sensors-plugin";
-    description = "Panel plug-in for different sensors using acpi, lm_sensors and hddtemp";
-    mainProgram = "xfce4-sensors";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.xfce ];
-  };
-})
