From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] xfce4-battery-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:13 +0000
Message-ID: <447235.patch.2c126c3a73d4@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/2c126c3a73d44fc4e2c69984830975be67064872
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-battery-plugin/package.nix       | 57 +++++++++++++++++++
 .../xfce4-battery-plugin/default.nix          | 57 -------------------
 2 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-battery-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-battery-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-battery-plugin/package.nix b/pkgs/by-name/xf/xfce4-battery-plugin/package.nix
new file mode 100644
index 000000000000..9c07356f1fc9
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-battery-plugin/package.nix
@@ -0,0 +1,57 @@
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
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-battery-plugin";
+  version = "1.2.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-battery-plugin";
+    tag = "xfce4-battery-plugin-${finalAttrs.version}";
+    hash = "sha256-I4x2QRYp6H5mR4J7nQ+VZ/T3r/dj4r4M9JbgN+oZHWQ=";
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
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-battery-plugin-"; };
+
+  meta = {
+    description = "Battery plugin for Xfce panel";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-battery-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-battery-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-battery-plugin/default.nix
deleted file mode 100644
index 9c07356f1fc9..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-battery-plugin/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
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
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-battery-plugin";
-  version = "1.2.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-battery-plugin";
-    tag = "xfce4-battery-plugin-${finalAttrs.version}";
-    hash = "sha256-I4x2QRYp6H5mR4J7nQ+VZ/T3r/dj4r4M9JbgN+oZHWQ=";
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
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-battery-plugin-"; };
-
-  meta = {
-    description = "Battery plugin for Xfce panel";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-battery-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
