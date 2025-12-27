From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/40] xfce.xfce4-terminal: move to top-level
Date: Sat, 27 Dec 2025 02:31:35 +0000
Message-ID: <474484.patch.dc3f1c0e96e6@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/dc3f1c0e96e6971204c3ccc0b9cadebf548a42ab
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-terminal/package.nix    | 75 +++++++++++++++++++
 .../applications/xfce4-terminal/default.nix   | 75 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 76 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-terminal/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfce4-terminal/default.nix

diff --git a/pkgs/by-name/xf/xfce4-terminal/package.nix b/pkgs/by-name/xf/xfce4-terminal/package.nix
new file mode 100644
index 000000000000..7eaf3d0cefc4
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-terminal/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  glib,
+  libxslt, # xsltproc
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  gtk-layer-shell,
+  libutempter,
+  libX11,
+  libxfce4ui,
+  pcre2,
+  vte,
+  xfconf,
+  nixosTests,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-terminal";
+  version = "1.1.5";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-terminal";
+    tag = "xfce4-terminal-${finalAttrs.version}";
+    hash = "sha256-qNXrxUjmuY6+k95/zcOu1/CUfhb1u0Ca91aFD3c4uoc=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    docbook_xml_dtd_45
+    docbook_xsl
+    glib # glib-mkenums
+    libxslt # xsltproc
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    gtk-layer-shell
+    libutempter
+    libX11
+    libxfce4ui
+    pcre2
+    vte
+    xfconf
+  ];
+
+  passthru = {
+    tests.test = nixosTests.terminal-emulators.xfce4-terminal;
+    updateScript = gitUpdater { rev-prefix = "xfce4-terminal-"; };
+  };
+
+  meta = {
+    description = "Modern terminal emulator";
+    homepage = "https://gitlab.xfce.org/apps/xfce4-terminal";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfce4-terminal";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix b/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix
deleted file mode 100644
index 7eaf3d0cefc4..000000000000
--- a/pkgs/desktops/xfce/applications/xfce4-terminal/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  glib,
-  libxslt, # xsltproc
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  gtk3,
-  gtk-layer-shell,
-  libutempter,
-  libX11,
-  libxfce4ui,
-  pcre2,
-  vte,
-  xfconf,
-  nixosTests,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-terminal";
-  version = "1.1.5";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfce4-terminal";
-    tag = "xfce4-terminal-${finalAttrs.version}";
-    hash = "sha256-qNXrxUjmuY6+k95/zcOu1/CUfhb1u0Ca91aFD3c4uoc=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    docbook_xml_dtd_45
-    docbook_xsl
-    glib # glib-mkenums
-    libxslt # xsltproc
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    gtk-layer-shell
-    libutempter
-    libX11
-    libxfce4ui
-    pcre2
-    vte
-    xfconf
-  ];
-
-  passthru = {
-    tests.test = nixosTests.terminal-emulators.xfce4-terminal;
-    updateScript = gitUpdater { rev-prefix = "xfce4-terminal-"; };
-  };
-
-  meta = {
-    description = "Modern terminal emulator";
-    homepage = "https://gitlab.xfce.org/apps/xfce4-terminal";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfce4-terminal";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index f70987dca4f7..206d060003d0 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -20,8 +20,6 @@ makeScopeWithSplicing' {
 
       xfmpc = callPackage ./applications/xfmpc { };
 
-      xfce4-terminal = callPackage ./applications/xfce4-terminal { };
-
       xfdashboard = callPackage ./applications/xfdashboard { };
 
       xfce4-volumed-pulse = callPackage ./applications/xfce4-volumed-pulse { };
@@ -84,6 +82,7 @@ makeScopeWithSplicing' {
   xfce4-screensaver = lib.warnOnInstantiate "‘xfce.xfce4-screensaver’ was moved to top-level. Please use ‘pkgs.xfce4-screensaver’ directly" pkgs.xfce4-screensaver; # Added on 2025-12-26
   xfce4-screenshooter = lib.warnOnInstantiate "‘xfce.xfce4-screenshooter’ was moved to top-level. Please use ‘pkgs.xfce4-screenshooter’ directly" pkgs.xfce4-screenshooter; # Added on 2025-12-26
   xfce4-taskmanager = lib.warnOnInstantiate "‘xfce.xfce4-taskmanager’ was moved to top-level. Please use ‘pkgs.xfce4-taskmanager’ directly" pkgs.xfce4-taskmanager; # Added on 2025-12-26
+  xfce4-terminal = lib.warnOnInstantiate "‘xfce.xfce4-terminal’ was moved to top-level. Please use ‘pkgs.xfce4-terminal’ directly" pkgs.xfce4-terminal; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
