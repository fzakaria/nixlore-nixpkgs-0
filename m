From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] xfce4-systemload-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:03 +0000
Message-ID: <447235.patch.da2319f54ecd@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/da2319f54ecde2d11c84eb29e08799c2f1db8d5b
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-systemload-plugin/package.nix    | 61 +++++++++++++++++++
 .../xfce4-systemload-plugin/default.nix       | 61 -------------------
 2 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-systemload-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-systemload-plugin/package.nix b/pkgs/by-name/xf/xfce4-systemload-plugin/package.nix
new file mode 100644
index 000000000000..c3a0f7668dc8
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-systemload-plugin/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  xfce4-panel,
+  glib,
+  gtk3,
+  libgtop,
+  libxfce4ui,
+  libxfce4util,
+  upower,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-systemload-plugin";
+  version = "1.4.0";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/panel-plugins/xfce4-systemload-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-systemload-plugin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-bjY7z4RbuIMptShY1loexuANtRIa6SRuRusDE12VacY=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libgtop
+    libxfce4ui
+    libxfce4util
+    upower
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/xfce4-systemload-plugin";
+    rev-prefix = "xfce4-systemload-plugin-";
+  };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-systemload-plugin";
+    description = "System load plugin for Xfce panel";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix
deleted file mode 100644
index c3a0f7668dc8..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  xfce4-panel,
-  glib,
-  gtk3,
-  libgtop,
-  libxfce4ui,
-  libxfce4util,
-  upower,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-systemload-plugin";
-  version = "1.4.0";
-
-  src = fetchurl {
-    url = "mirror://xfce/src/panel-plugins/xfce4-systemload-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-systemload-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-bjY7z4RbuIMptShY1loexuANtRIa6SRuRusDE12VacY=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libgtop
-    libxfce4ui
-    libxfce4util
-    upower
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://gitlab.xfce.org/panel-plugins/xfce4-systemload-plugin";
-    rev-prefix = "xfce4-systemload-plugin-";
-  };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-systemload-plugin";
-    description = "System load plugin for Xfce panel";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
