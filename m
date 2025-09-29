From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] xfce4-time-out-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:15 +0000
Message-ID: <447235.patch.281d0281bf18@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/281d0281bf18fe76a04fe80bebcf751d3a1edd85
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-time-out-plugin/package.nix      | 57 +++++++++++++++++++
 .../xfce4-time-out-plugin/default.nix         | 57 -------------------
 2 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix b/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
new file mode 100644
index 000000000000..317edc3bb139
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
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
+  libX11,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-time-out-plugin";
+  version = "1.2.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-time-out-plugin";
+    tag = "xfce4-time-out-plugin-${finalAttrs.version}";
+    hash = "sha256-hyeqSnynsjAeD67oPjQs0ZeLKreXFMZXmvu38zweqrE=";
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
+    libX11
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-time-out-plugin-"; };
+
+  meta = {
+    description = "Panel plug-in to take periodical breaks from the computer";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-time-out-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
deleted file mode 100644
index 317edc3bb139..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-time-out-plugin/default.nix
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
-  libX11,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-time-out-plugin";
-  version = "1.2.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-time-out-plugin";
-    tag = "xfce4-time-out-plugin-${finalAttrs.version}";
-    hash = "sha256-hyeqSnynsjAeD67oPjQs0ZeLKreXFMZXmvu38zweqrE=";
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
-    libX11
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-time-out-plugin-"; };
-
-  meta = {
-    description = "Panel plug-in to take periodical breaks from the computer";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-time-out-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
