From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/29] xfce4-docklike-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:04 +0000
Message-ID: <447235.patch.23de8d5e4a00@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/23de8d5e4a00783d550a62e134fbd31885807df9
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-docklike-plugin/package.nix      | 70 +++++++++++++++++++
 .../xfce4-docklike-plugin/default.nix         | 70 -------------------
 2 files changed, 70 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
new file mode 100644
index 000000000000..3253513edaa9
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  cairo,
+  glib,
+  gtk3,
+  gtk-layer-shell,
+  libX11,
+  libXi,
+  libxfce4ui,
+  libxfce4util,
+  libxfce4windowing,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-docklike-plugin";
+  version = "0.5.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-docklike-plugin";
+    tag = "xfce4-docklike-plugin-${finalAttrs.version}";
+    hash = "sha256-1R9qQKqn/CIV36GYmyg54t3xiY23qUs5EMLxvAIavK8=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    glib
+    gtk3
+    gtk-layer-shell
+    libX11
+    libXi
+    libxfce4ui
+    libxfce4util
+    libxfce4windowing
+    xfce4-panel
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-docklike-plugin-"; };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-docklike-plugin/start";
+    description = "Modern, minimalist taskbar for Xfce";
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
deleted file mode 100644
index 3253513edaa9..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  cairo,
-  glib,
-  gtk3,
-  gtk-layer-shell,
-  libX11,
-  libXi,
-  libxfce4ui,
-  libxfce4util,
-  libxfce4windowing,
-  xfce4-panel,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-docklike-plugin";
-  version = "0.5.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-docklike-plugin";
-    tag = "xfce4-docklike-plugin-${finalAttrs.version}";
-    hash = "sha256-1R9qQKqn/CIV36GYmyg54t3xiY23qUs5EMLxvAIavK8=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    gettext
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-    glib
-    gtk3
-    gtk-layer-shell
-    libX11
-    libXi
-    libxfce4ui
-    libxfce4util
-    libxfce4windowing
-    xfce4-panel
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-docklike-plugin-"; };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-docklike-plugin/start";
-    description = "Modern, minimalist taskbar for Xfce";
-    license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
