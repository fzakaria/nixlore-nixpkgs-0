From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/29] xfce4-netload-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:02 +0000
Message-ID: <447235.patch.30f74819a839@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/30f74819a839514e3c06ecbadc1e9a372faef19d
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-netload-plugin/package.nix       | 55 +++++++++++++++++++
 .../xfce4-netload-plugin/default.nix          | 55 -------------------
 2 files changed, 55 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-netload-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-netload-plugin/package.nix b/pkgs/by-name/xf/xfce4-netload-plugin/package.nix
new file mode 100644
index 000000000000..43d64ea5672a
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-netload-plugin/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-netload-plugin";
+  version = "1.5.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-netload-plugin";
+    tag = "xfce4-netload-plugin-${finalAttrs.version}";
+    hash = "sha256-iZnfPCOHg0+eo8ubfIsweH2T/DSLeL2Q+giWK/Vkpko=";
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
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-netload-plugin-"; };
+
+  meta = {
+    description = "Internet load speed plugin for Xfce4 panel";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-netload-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix
deleted file mode 100644
index 43d64ea5672a..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-netload-plugin";
-  version = "1.5.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-netload-plugin";
-    tag = "xfce4-netload-plugin-${finalAttrs.version}";
-    hash = "sha256-iZnfPCOHg0+eo8ubfIsweH2T/DSLeL2Q+giWK/Vkpko=";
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
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-netload-plugin-"; };
-
-  meta = {
-    description = "Internet load speed plugin for Xfce4 panel";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-netload-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
