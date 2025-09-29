From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] media-tags: move to by-name
Date: Mon, 29 Sep 2025 16:56:18 +0000
Message-ID: <447235.patch.357372f34ef2@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/357372f34ef2df5bed500abef8c7deb6cc02dfd1
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/media-tags/package.nix        | 66 +++++++++++++++++++
 .../thunar-plugins/media-tags/default.nix     | 66 -------------------
 2 files changed, 66 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/me/media-tags/package.nix
 delete mode 100644 pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix

diff --git a/pkgs/by-name/me/media-tags/package.nix b/pkgs/by-name/me/media-tags/package.nix
new file mode 100644
index 000000000000..7f6eb45d72f4
--- /dev/null
+++ b/pkgs/by-name/me/media-tags/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  fetchpatch,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk3,
+  thunar,
+  libxfce4util,
+  gettext,
+  taglib,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "thunar-media-tags-plugin";
+  version = "0.6.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "thunar-plugins";
+    repo = "thunar-media-tags-plugin";
+    tag = "thunar-media-tags-plugin-${finalAttrs.version}";
+    hash = "sha256-qEoBga+JSxpByOjqhOspjYknF0p74oXZnpoDz2MSBOA=";
+  };
+
+  patches = [
+    # meson-build: Fix typo libxfce4ui -> libxfce4util
+    # https://gitlab.xfce.org/thunar-plugins/thunar-media-tags-plugin/-/merge_requests/14
+    (fetchpatch {
+      url = "https://gitlab.xfce.org/thunar-plugins/thunar-media-tags-plugin/-/commit/4e19a56deeeefa6d913f7b15a12b30a5d99119d4.patch";
+      hash = "sha256-ASVknxEiGOWbE82hVlgEAOqE+8TknAh/ULQg55mfs9o=";
+    })
+  ];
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
+    thunar
+    glib
+    gtk3
+    libxfce4util
+    taglib
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "thunar-media-tags-plugin-"; };
+
+  meta = {
+    description = "Thunar plugin providing tagging and renaming features for media files";
+    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-media-tags-plugin";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ncfavier ];
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix b/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix
deleted file mode 100644
index 7f6eb45d72f4..000000000000
--- a/pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  fetchpatch,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk3,
-  thunar,
-  libxfce4util,
-  gettext,
-  taglib,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "thunar-media-tags-plugin";
-  version = "0.6.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "thunar-plugins";
-    repo = "thunar-media-tags-plugin";
-    tag = "thunar-media-tags-plugin-${finalAttrs.version}";
-    hash = "sha256-qEoBga+JSxpByOjqhOspjYknF0p74oXZnpoDz2MSBOA=";
-  };
-
-  patches = [
-    # meson-build: Fix typo libxfce4ui -> libxfce4util
-    # https://gitlab.xfce.org/thunar-plugins/thunar-media-tags-plugin/-/merge_requests/14
-    (fetchpatch {
-      url = "https://gitlab.xfce.org/thunar-plugins/thunar-media-tags-plugin/-/commit/4e19a56deeeefa6d913f7b15a12b30a5d99119d4.patch";
-      hash = "sha256-ASVknxEiGOWbE82hVlgEAOqE+8TknAh/ULQg55mfs9o=";
-    })
-  ];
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
-    thunar
-    glib
-    gtk3
-    libxfce4util
-    taglib
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "thunar-media-tags-plugin-"; };
-
-  meta = {
-    description = "Thunar plugin providing tagging and renaming features for media files";
-    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-media-tags-plugin";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ncfavier ];
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
