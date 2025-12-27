From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/40] xfce.thunar-{archive,dropbox,media-tags,vcs}-plugin: move to top-level
Date: Sat, 27 Dec 2025 02:31:14 +0000
Message-ID: <474484.patch.e39664137de7@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/e39664137de7e9a490b7674e4b8d6622bfb19a8a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../th/thunar-archive-plugin/package.nix      | 53 ++++++++++++++
 .../th/thunar-dropbox-plugin/package.nix      | 45 ++++++++++++
 .../th/thunar-media-tags-plugin/package.nix   | 66 +++++++++++++++++
 pkgs/by-name/th/thunar-vcs-plugin/package.nix | 73 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                | 13 ++--
 .../xfce/thunar-plugins/archive/default.nix   | 53 --------------
 .../xfce/thunar-plugins/dropbox/default.nix   | 45 ------------
 .../thunar-plugins/media-tags/default.nix     | 66 -----------------
 .../xfce/thunar-plugins/vcs/default.nix       | 73 -------------------
 9 files changed, 242 insertions(+), 245 deletions(-)
 create mode 100644 pkgs/by-name/th/thunar-archive-plugin/package.nix
 create mode 100644 pkgs/by-name/th/thunar-dropbox-plugin/package.nix
 create mode 100644 pkgs/by-name/th/thunar-media-tags-plugin/package.nix
 create mode 100644 pkgs/by-name/th/thunar-vcs-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/thunar-plugins/archive/default.nix
 delete mode 100644 pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix
 delete mode 100644 pkgs/desktops/xfce/thunar-plugins/media-tags/default.nix
 delete mode 100644 pkgs/desktops/xfce/thunar-plugins/vcs/default.nix

diff --git a/pkgs/by-name/th/thunar-archive-plugin/package.nix b/pkgs/by-name/th/thunar-archive-plugin/package.nix
new file mode 100644
index 000000000000..0a544de1728c
--- /dev/null
+++ b/pkgs/by-name/th/thunar-archive-plugin/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  gtk3,
+  thunar,
+  libxfce4util,
+  gettext,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "thunar-archive-plugin";
+  version = "0.6.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "thunar-plugins";
+    repo = "thunar-archive-plugin";
+    tag = "thunar-archive-plugin-${finalAttrs.version}";
+    hash = "sha256-/WLkEqzFAKpB7z8mWSgufo4Qbj6KP3Ax8MWVZxIwDs0=";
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
+    thunar
+    glib
+    gtk3
+    libxfce4util
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "thunar-archive-plugin-"; };
+
+  meta = {
+    description = "Thunar plugin providing file context menus for archives";
+    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-archive-plugin";
+    license = lib.licenses.lgpl2Only;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/th/thunar-dropbox-plugin/package.nix b/pkgs/by-name/th/thunar-dropbox-plugin/package.nix
new file mode 100644
index 000000000000..f4020c7e0f4a
--- /dev/null
+++ b/pkgs/by-name/th/thunar-dropbox-plugin/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+  thunar,
+  cmake,
+  ninja,
+  xfce,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "thunar-dropbox";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "Jeinzi";
+    repo = "thunar-dropbox";
+    rev = version;
+    sha256 = "sha256-uYqO87ftEtnSRn/yMSF1jVGleYXR3hVj2Jb1/kAd64Y=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    thunar
+    gtk3
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/Jeinzi/thunar-dropbox";
+    description = "Plugin that adds context-menu items for Dropbox to Thunar";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+}
diff --git a/pkgs/by-name/th/thunar-media-tags-plugin/package.nix b/pkgs/by-name/th/thunar-media-tags-plugin/package.nix
new file mode 100644
index 000000000000..7f6eb45d72f4
--- /dev/null
+++ b/pkgs/by-name/th/thunar-media-tags-plugin/package.nix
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
diff --git a/pkgs/by-name/th/thunar-vcs-plugin/package.nix b/pkgs/by-name/th/thunar-vcs-plugin/package.nix
new file mode 100644
index 000000000000..e7ecbbd05a72
--- /dev/null
+++ b/pkgs/by-name/th/thunar-vcs-plugin/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  thunar,
+  xfce4-exo,
+  libxfce4ui,
+  libxfce4util,
+  gtk3,
+  glib,
+  subversion,
+  apr,
+  aprutil,
+  withSubversion ? false,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "thunar-vcs-plugin";
+  version = "0.4.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "thunar-plugins";
+    repo = "thunar-vcs-plugin";
+    tag = "thunar-vcs-plugin-${finalAttrs.version}";
+    hash = "sha256-VuTTao46/3JNzCHv7phCC8DCy9rjlEcMuGmGiIOSsMM=";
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
+    thunar
+    xfce4-exo
+    libxfce4ui
+    libxfce4util
+    gtk3
+    glib
+  ]
+  ++ lib.optionals withSubversion [
+    apr
+    aprutil
+    subversion
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "svn" withSubversion)
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "thunar-vcs-plugin-"; };
+
+  meta = {
+    description = "Thunar plugin providing support for Subversion and Git";
+    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-vcs-plugin";
+    license = lib.licenses.lgpl2Only;
+    maintainers = with lib.maintainers; [ lordmzte ];
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 604ffaefa66b..b4b5b9ee720c 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -17,14 +17,6 @@ makeScopeWithSplicing' {
     {
       #### CORE
 
-      thunar-archive-plugin = callPackage ./thunar-plugins/archive { };
-
-      thunar-dropbox-plugin = callPackage ./thunar-plugins/dropbox { };
-
-      thunar-media-tags-plugin = callPackage ./thunar-plugins/media-tags { };
-
-      thunar-vcs-plugin = callPackage ./thunar-plugins/vcs { };
-
       tumbler = callPackage ./core/tumbler { };
 
       xfce4-session = callPackage ./core/xfce4-session { };
@@ -114,6 +106,11 @@ makeScopeWithSplicing' {
   thunar-unwrapped = lib.warnOnInstantiate "‘xfce.thunar-unwrapped’ was moved to top-level. Please use ‘pkgs.thunar-unwrapped’ directly" pkgs.thunar-unwrapped; # Added on 2025-12-26
   thunar-volman = lib.warnOnInstantiate "‘xfce.thunar-volman’ was moved to top-level. Please use ‘pkgs.thunar-volman’ directly" pkgs.thunar-volman; # Added on 2025-12-26
 
+  thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
+  thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
+  thunar-media-tags-plugin = lib.warnOnInstantiate "‘xfce.thunar-media-tags-plugin’ was moved to top-level. Please use ‘pkgs.thunar-media-tags-plugin’ directly" pkgs.thunar-media-tags-plugin; # Added on 2025-12-26
+  thunar-vcs-plugin = lib.warnOnInstantiate "‘xfce.thunar-vcs-plugin’ was moved to top-level. Please use ‘pkgs.thunar-vcs-plugin’ directly" pkgs.thunar-vcs-plugin; # Added on 2025-12-26
+
   xfce4-alsa-plugin = lib.warnOnInstantiate "‘xfce.xfce4-alsa-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-alsa-plugin’ directly" pkgs.xfce4-alsa-plugin; # Added on 2025-12-19
   xfce4-battery-plugin = lib.warnOnInstantiate "‘xfce.xfce4-battery-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-battery-plugin’ directly" pkgs.xfce4-battery-plugin; # Added on 2025-12-19
   xfce4-clipman-plugin = lib.warnOnInstantiate "‘xfce.xfce4-clipman-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-clipman-plugin’ directly" pkgs.xfce4-clipman-plugin; # Added on 2025-12-19
diff --git a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix b/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
deleted file mode 100644
index 0a544de1728c..000000000000
--- a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  gtk3,
-  thunar,
-  libxfce4util,
-  gettext,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "thunar-archive-plugin";
-  version = "0.6.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "thunar-plugins";
-    repo = "thunar-archive-plugin";
-    tag = "thunar-archive-plugin-${finalAttrs.version}";
-    hash = "sha256-/WLkEqzFAKpB7z8mWSgufo4Qbj6KP3Ax8MWVZxIwDs0=";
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
-    thunar
-    glib
-    gtk3
-    libxfce4util
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "thunar-archive-plugin-"; };
-
-  meta = {
-    description = "Thunar plugin providing file context menus for archives";
-    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-archive-plugin";
-    license = lib.licenses.lgpl2Only;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix b/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix
deleted file mode 100644
index f4020c7e0f4a..000000000000
--- a/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  gtk3,
-  thunar,
-  cmake,
-  ninja,
-  xfce,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "thunar-dropbox";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "Jeinzi";
-    repo = "thunar-dropbox";
-    rev = version;
-    sha256 = "sha256-uYqO87ftEtnSRn/yMSF1jVGleYXR3hVj2Jb1/kAd64Y=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    thunar
-    gtk3
-  ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/Jeinzi/thunar-dropbox";
-    description = "Plugin that adds context-menu items for Dropbox to Thunar";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-}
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
diff --git a/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix b/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix
deleted file mode 100644
index e7ecbbd05a72..000000000000
--- a/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  thunar,
-  xfce4-exo,
-  libxfce4ui,
-  libxfce4util,
-  gtk3,
-  glib,
-  subversion,
-  apr,
-  aprutil,
-  withSubversion ? false,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "thunar-vcs-plugin";
-  version = "0.4.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "thunar-plugins";
-    repo = "thunar-vcs-plugin";
-    tag = "thunar-vcs-plugin-${finalAttrs.version}";
-    hash = "sha256-VuTTao46/3JNzCHv7phCC8DCy9rjlEcMuGmGiIOSsMM=";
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
-    thunar
-    xfce4-exo
-    libxfce4ui
-    libxfce4util
-    gtk3
-    glib
-  ]
-  ++ lib.optionals withSubversion [
-    apr
-    aprutil
-    subversion
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "svn" withSubversion)
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "thunar-vcs-plugin-"; };
-
-  meta = {
-    description = "Thunar plugin providing support for Subversion and Git";
-    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-vcs-plugin";
-    license = lib.licenses.lgpl2Only;
-    maintainers = with lib.maintainers; [ lordmzte ];
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
