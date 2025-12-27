From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] xfce.orage: move to top-level
Date: Sat, 27 Dec 2025 02:31:25 +0000
Message-ID: <474484.patch.c3d13b69a0f5@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/c3d13b69a0f50c81cab85dbb6054972321ac3d53
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orage/package.nix             | 68 +++++++++++++++++++
 .../xfce/applications/orage/default.nix       | 68 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 69 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/or/orage/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/orage/default.nix

diff --git a/pkgs/by-name/or/orage/package.nix b/pkgs/by-name/or/orage/package.nix
new file mode 100644
index 000000000000..1088da9c4116
--- /dev/null
+++ b/pkgs/by-name/or/orage/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  pkg-config,
+  xfce4-dev-tools,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  libical,
+  libnotify,
+  libxfce4ui,
+  libxfce4util,
+  tzdata,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "orage";
+  version = "4.20.2";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "orage";
+    tag = "orage-${finalAttrs.version}";
+    hash = "sha256-iV4eVYmOXfEpq5cnHeCXRvx0Ms0Dis3EIwbcSakGLXs=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    xfce4-dev-tools
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libical
+    libnotify
+    libxfce4ui
+    libxfce4util
+  ];
+
+  postPatch = ''
+    substituteInPlace src/parameters.c        --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
+    substituteInPlace src/tz_zoneinfo_read.c  --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
+  '';
+
+  configureFlags = [ "--enable-maintainer-mode" ];
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "orage-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    description = "Simple calendar application for Xfce";
+    homepage = "https://gitlab.xfce.org/apps/orage";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "orage";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/orage/default.nix b/pkgs/desktops/xfce/applications/orage/default.nix
deleted file mode 100644
index 1088da9c4116..000000000000
--- a/pkgs/desktops/xfce/applications/orage/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  pkg-config,
-  xfce4-dev-tools,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  libical,
-  libnotify,
-  libxfce4ui,
-  libxfce4util,
-  tzdata,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "orage";
-  version = "4.20.2";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "orage";
-    tag = "orage-${finalAttrs.version}";
-    hash = "sha256-iV4eVYmOXfEpq5cnHeCXRvx0Ms0Dis3EIwbcSakGLXs=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    xfce4-dev-tools
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libical
-    libnotify
-    libxfce4ui
-    libxfce4util
-  ];
-
-  postPatch = ''
-    substituteInPlace src/parameters.c        --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
-    substituteInPlace src/tz_zoneinfo_read.c  --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
-  '';
-
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "orage-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    description = "Simple calendar application for Xfce";
-    homepage = "https://gitlab.xfce.org/apps/orage";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "orage";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 5db890fe4cd9..81f1b239a112 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -18,8 +18,6 @@ makeScopeWithSplicing' {
 
       #### APPLICATIONS
 
-      orage = callPackage ./applications/orage { };
-
       parole = callPackage ./applications/parole { };
 
       ristretto = callPackage ./applications/ristretto { };
@@ -94,6 +92,7 @@ makeScopeWithSplicing' {
   catfish = lib.warnOnInstantiate "‘xfce.catfish’ was moved to top-level. Please use ‘pkgs.catfish’ directly" pkgs.catfish; # Added on 2025-12-26
   gigolo = lib.warnOnInstantiate "‘xfce.gigolo’ was moved to top-level. Please use ‘pkgs.gigolo’ directly" pkgs.gigolo; # Added on 2025-12-26
   mousepad = lib.warnOnInstantiate "‘xfce.mousepad’ was moved to top-level. Please use ‘pkgs.mousepad’ directly" pkgs.mousepad; # Added on 2025-12-26
+  orage = lib.warnOnInstantiate "‘xfce.orage’ was moved to top-level. Please use ‘pkgs.orage’ directly" pkgs.orage; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
