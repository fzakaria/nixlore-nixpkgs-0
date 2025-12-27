From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/40] xfce.xfburn: move to top-level
Date: Sat, 27 Dec 2025 02:31:28 +0000
Message-ID: <474484.patch.4370c328f2bf@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/4370c328f2bfe9a13fdddce8944e498f20cc66c3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfburn/package.nix            | 70 +++++++++++++++++++
 .../xfce/applications/xfburn/default.nix      | 70 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 71 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfburn/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/xfburn/default.nix

diff --git a/pkgs/by-name/xf/xfburn/package.nix b/pkgs/by-name/xf/xfburn/package.nix
new file mode 100644
index 000000000000..75e0fb873755
--- /dev/null
+++ b/pkgs/by-name/xf/xfburn/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  docbook_xsl,
+  glib,
+  libxslt,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  xfce4-exo,
+  gst_all_1,
+  gtk3,
+  libburn,
+  libgudev,
+  libisofs,
+  libxfce4ui,
+  libxfce4util,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfburn";
+  version = "0.8.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfburn";
+    tag = "xfburn-${finalAttrs.version}";
+    hash = "sha256-10MjUxy1Ul6CVLdEWFnjppgsI4fAUWqkT2azJBzp0/Q=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    docbook_xsl
+    glib # glib-genmarshal
+    libxslt # xsltproc
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    xfce4-exo
+    glib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gtk3
+    libburn
+    libgudev
+    libisofs
+    libxfce4ui
+    libxfce4util
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfburn-"; };
+
+  meta = {
+    description = "Disc burner and project creator for Xfce";
+    homepage = "https://gitlab.xfce.org/apps/xfburn";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "xfburn";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/xfburn/default.nix b/pkgs/desktops/xfce/applications/xfburn/default.nix
deleted file mode 100644
index 75e0fb873755..000000000000
--- a/pkgs/desktops/xfce/applications/xfburn/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  docbook_xsl,
-  glib,
-  libxslt,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  xfce4-exo,
-  gst_all_1,
-  gtk3,
-  libburn,
-  libgudev,
-  libisofs,
-  libxfce4ui,
-  libxfce4util,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfburn";
-  version = "0.8.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "xfburn";
-    tag = "xfburn-${finalAttrs.version}";
-    hash = "sha256-10MjUxy1Ul6CVLdEWFnjppgsI4fAUWqkT2azJBzp0/Q=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    docbook_xsl
-    glib # glib-genmarshal
-    libxslt # xsltproc
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    xfce4-exo
-    glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gtk3
-    libburn
-    libgudev
-    libisofs
-    libxfce4ui
-    libxfce4util
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfburn-"; };
-
-  meta = {
-    description = "Disc burner and project creator for Xfce";
-    homepage = "https://gitlab.xfce.org/apps/xfburn";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "xfburn";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 1697929ce34c..ce0e34f8c214 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -36,8 +36,6 @@ makeScopeWithSplicing' {
 
       xfce4-notifyd = callPackage ./applications/xfce4-notifyd { };
 
-      xfburn = callPackage ./applications/xfburn { };
-
       xfce4-panel-profiles = callPackage ./applications/xfce4-panel-profiles { };
 
       #### ART
@@ -91,6 +89,7 @@ makeScopeWithSplicing' {
   orage = lib.warnOnInstantiate "‘xfce.orage’ was moved to top-level. Please use ‘pkgs.orage’ directly" pkgs.orage; # Added on 2025-12-26
   parole = lib.warnOnInstantiate "‘xfce.parole’ was moved to top-level. Please use ‘pkgs.parole’ directly" pkgs.parole; # Added on 2025-12-26
   ristretto = lib.warnOnInstantiate "‘xfce.ristretto’ was moved to top-level. Please use ‘pkgs.ristretto’ directly" pkgs.ristretto; # Added on 2025-12-26
+  xfburn = lib.warnOnInstantiate "‘xfce.xfburn’ was moved to top-level. Please use ‘pkgs.xfburn’ directly" pkgs.xfburn; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
