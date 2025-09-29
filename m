From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] xfce4-cpugraph-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:11 +0000
Message-ID: <447235.patch.0653d152664d@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/0653d152664d1b32993038f3d7f1ee67b48ab460
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-cpugraph-plugin/package.nix      | 57 +++++++++++++++++++
 .../xfce4-cpugraph-plugin/default.nix         | 57 -------------------
 2 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix b/pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix
new file mode 100644
index 000000000000..e390d014568b
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix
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
+  pname = "xfce4-cpugraph-plugin";
+  version = "1.3.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-cpugraph-plugin";
+    tag = "xfce4-cpugraph-plugin-${finalAttrs.version}";
+    hash = "sha256-IXAoxMzKZhABiiZYhL4UGkzqFNGMJicGQqSIfy2DEfc=";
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
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-cpugraph-plugin-"; };
+
+  meta = {
+    description = "CPU graph show for Xfce panel";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-cpugraph-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix
deleted file mode 100644
index e390d014568b..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix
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
-  pname = "xfce4-cpugraph-plugin";
-  version = "1.3.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-cpugraph-plugin";
-    tag = "xfce4-cpugraph-plugin-${finalAttrs.version}";
-    hash = "sha256-IXAoxMzKZhABiiZYhL4UGkzqFNGMJicGQqSIfy2DEfc=";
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
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-cpugraph-plugin-"; };
-
-  meta = {
-    description = "CPU graph show for Xfce panel";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-cpugraph-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
