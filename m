From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] xfce4-cpufreq-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:55:53 +0000
Message-ID: <447235.patch.dfb47f5501bf@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/dfb47f5501bfac25591fcaf0c5b0504d0aeba51d
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-cpufreq-plugin/package.nix       | 57 +++++++++++++++++++
 .../xfce4-cpufreq-plugin/default.nix          | 57 -------------------
 2 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix b/pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix
new file mode 100644
index 000000000000..e7d31cffa48e
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix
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
+  pname = "xfce4-cpufreq-plugin";
+  version = "1.3.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-cpufreq-plugin";
+    tag = "xfce4-cpufreq-plugin-${finalAttrs.version}";
+    hash = "sha256-IJ0gOzMs2JBS8KIlD5NHyUOf53PtTytm8J/j+5AEh5E=";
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
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-cpufreq-plugin-"; };
+
+  meta = {
+    description = "CPU Freq load plugin for Xfce panel";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-cpufreq-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix
deleted file mode 100644
index e7d31cffa48e..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-cpufreq-plugin/default.nix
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
-  pname = "xfce4-cpufreq-plugin";
-  version = "1.3.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-cpufreq-plugin";
-    tag = "xfce4-cpufreq-plugin-${finalAttrs.version}";
-    hash = "sha256-IJ0gOzMs2JBS8KIlD5NHyUOf53PtTytm8J/j+5AEh5E=";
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
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-cpufreq-plugin-"; };
-
-  meta = {
-    description = "CPU Freq load plugin for Xfce panel";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-cpufreq-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
