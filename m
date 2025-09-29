From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] xfce4-whiskermenu-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:17 +0000
Message-ID: <447235.patch.8c8d638f3b5c@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/8c8d638f3b5c237380a77b3b3818676eb9b03d53
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-whiskermenu-plugin/package.nix   | 68 +++++++++++++++++++
 .../xfce4-whiskermenu-plugin/default.nix      | 68 -------------------
 2 files changed, 68 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-whiskermenu-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix b/pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix
new file mode 100644
index 000000000000..ca30bb25da43
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-whiskermenu-plugin/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  accountsservice,
+  exo,
+  garcon,
+  glib,
+  gtk-layer-shell,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-whiskermenu-plugin";
+  version = "2.10.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-whiskermenu-plugin";
+    tag = "xfce4-whiskermenu-plugin-${finalAttrs.version}";
+    hash = "sha256-2FACsP6mKx0k91xG3DaVS6hdvdLrjLu9Y9rVOW6PZ3M=";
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
+    accountsservice
+    exo
+    garcon
+    glib
+    gtk-layer-shell
+    gtk3
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-whiskermenu-plugin-"; };
+
+  meta = {
+    description = "Alternate application launcher for Xfce";
+    mainProgram = "xfce4-popup-whiskermenu";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-whiskermenu-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-whiskermenu-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-whiskermenu-plugin/default.nix
deleted file mode 100644
index ca30bb25da43..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-whiskermenu-plugin/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  accountsservice,
-  exo,
-  garcon,
-  glib,
-  gtk-layer-shell,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-whiskermenu-plugin";
-  version = "2.10.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-whiskermenu-plugin";
-    tag = "xfce4-whiskermenu-plugin-${finalAttrs.version}";
-    hash = "sha256-2FACsP6mKx0k91xG3DaVS6hdvdLrjLu9Y9rVOW6PZ3M=";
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
-    accountsservice
-    exo
-    garcon
-    glib
-    gtk-layer-shell
-    gtk3
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-whiskermenu-plugin-"; };
-
-  meta = {
-    description = "Alternate application launcher for Xfce";
-    mainProgram = "xfce4-popup-whiskermenu";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-whiskermenu-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
