From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] xfce4-notes-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:56:01 +0000
Message-ID: <447235.patch.7362be5d397c@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/7362be5d397c7d06a259ea3c8c680aff34b576d9
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/xf/xfce4-notes-plugin/package.nix | 63 +++++++++++++++++++
 .../xfce4-notes-plugin/default.nix            | 63 -------------------
 2 files changed, 63 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-notes-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-notes-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-notes-plugin/package.nix b/pkgs/by-name/xf/xfce4-notes-plugin/package.nix
new file mode 100644
index 000000000000..61dedff5b9a1
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-notes-plugin/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  gtksourceview4,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-panel,
+  xfconf,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-notes-plugin";
+  version = "1.12.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-notes-plugin";
+    tag = "xfce4-notes-plugin-${finalAttrs.version}";
+    hash = "sha256-q8XQSLhnD7rnRfmNEunc4rKpFSWg9Ja4W7fs5lrnhZ0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    gtksourceview4
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-notes-plugin-"; };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-notes-plugin";
+    description = "Sticky notes plugin for Xfce panel";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-notes-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-notes-plugin/default.nix
deleted file mode 100644
index 61dedff5b9a1..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-notes-plugin/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  gtksourceview4,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-panel,
-  xfconf,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-notes-plugin";
-  version = "1.12.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-notes-plugin";
-    tag = "xfce4-notes-plugin-${finalAttrs.version}";
-    hash = "sha256-q8XQSLhnD7rnRfmNEunc4rKpFSWg9Ja4W7fs5lrnhZ0=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    gtksourceview4
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    xfconf
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-notes-plugin-"; };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-notes-plugin";
-    description = "Sticky notes plugin for Xfce panel";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
