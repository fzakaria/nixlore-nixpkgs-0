From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/29] xfce4-verve-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:55:55 +0000
Message-ID: <447235.patch.83288f592374@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/83288f5923744a3dc1ff676b690d6605a3eb8466
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/xf/xfce4-verve-plugin/package.nix | 57 +++++++++++++++++++
 .../xfce4-verve-plugin/default.nix            | 57 -------------------
 2 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-verve-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-verve-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-verve-plugin/package.nix b/pkgs/by-name/xf/xfce4-verve-plugin/package.nix
new file mode 100644
index 000000000000..eb046b9fd660
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-verve-plugin/package.nix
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
+  pcre2,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-verve-plugin";
+  version = "2.1.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-verve-plugin";
+    tag = "xfce4-verve-plugin-${finalAttrs.version}";
+    hash = "sha256-mxSjYBeBc2HjdTFVdZSVdspAQTEyS+uQA6K17lJoLlc=";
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
+    pcre2
+    xfce4-panel
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-verve-plugin-"; };
+
+  meta = {
+    description = "Command-line plugin";
+    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-verve-plugin";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-verve-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-verve-plugin/default.nix
deleted file mode 100644
index eb046b9fd660..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-verve-plugin/default.nix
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
-  pcre2,
-  xfce4-panel,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-verve-plugin";
-  version = "2.1.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-verve-plugin";
-    tag = "xfce4-verve-plugin-${finalAttrs.version}";
-    hash = "sha256-mxSjYBeBc2HjdTFVdZSVdspAQTEyS+uQA6K17lJoLlc=";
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
-    pcre2
-    xfce4-panel
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-verve-plugin-"; };
-
-  meta = {
-    description = "Command-line plugin";
-    homepage = "https://gitlab.xfce.org/panel-plugins/xfce4-verve-plugin";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
