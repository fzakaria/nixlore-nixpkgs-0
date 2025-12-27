From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/40] xfce.catfish: move to top-level
Date: Sat, 27 Dec 2025 02:31:22 +0000
Message-ID: <474484.patch.daea30199892@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/daea301998923f4456f627c6b44ac9ce7f4f939f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catfish/package.nix           | 76 +++++++++++++++++++
 .../xfce/applications/catfish/default.nix     | 76 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 77 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/ca/catfish/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/catfish/default.nix

diff --git a/pkgs/by-name/ca/catfish/package.nix b/pkgs/by-name/ca/catfish/package.nix
new file mode 100644
index 000000000000..9a499fe47c3e
--- /dev/null
+++ b/pkgs/by-name/ca/catfish/package.nix
@@ -0,0 +1,76 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gobject-introspection,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  glib,
+  gtk3,
+  python3,
+  xfconf,
+  shared-mime-info,
+  xdg-utils,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "catfish";
+  version = "4.20.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "catfish";
+    rev = "catfish-${finalAttrs.version}";
+    hash = "sha256-mTAunc1GJLkSu+3oWD5+2sCQemWdVsUURlP09UkbVyw=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    (python3.withPackages (p: [
+      p.dbus-python
+      p.pygobject3
+      p.pexpect
+    ]))
+    xfconf
+  ];
+
+  postPatch = ''
+    substituteInPlace catfish/CatfishWindow.py \
+      --replace-fail "/usr/share/mime" "${shared-mime-info}/share/mime"
+  '';
+
+  preFixup = ''
+    # For xdg-mime and xdg-open.
+    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ xdg-utils ]}")
+  '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "catfish-"; };
+
+  meta = {
+    homepage = "https://docs.xfce.org/apps/catfish/start";
+    description = "Handy file search tool";
+    mainProgram = "catfish";
+    longDescription = ''
+      Catfish is a handy file searching tool. The interface is
+      intentionally lightweight and simple, using only GTK 3.
+      You can configure it to your needs by using several command line
+      options.
+    '';
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/catfish/default.nix b/pkgs/desktops/xfce/applications/catfish/default.nix
deleted file mode 100644
index 9a499fe47c3e..000000000000
--- a/pkgs/desktops/xfce/applications/catfish/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gobject-introspection,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  glib,
-  gtk3,
-  python3,
-  xfconf,
-  shared-mime-info,
-  xdg-utils,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "catfish";
-  version = "4.20.1";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "catfish";
-    rev = "catfish-${finalAttrs.version}";
-    hash = "sha256-mTAunc1GJLkSu+3oWD5+2sCQemWdVsUURlP09UkbVyw=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    (python3.withPackages (p: [
-      p.dbus-python
-      p.pygobject3
-      p.pexpect
-    ]))
-    xfconf
-  ];
-
-  postPatch = ''
-    substituteInPlace catfish/CatfishWindow.py \
-      --replace-fail "/usr/share/mime" "${shared-mime-info}/share/mime"
-  '';
-
-  preFixup = ''
-    # For xdg-mime and xdg-open.
-    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ xdg-utils ]}")
-  '';
-
-  passthru.updateScript = gitUpdater { rev-prefix = "catfish-"; };
-
-  meta = {
-    homepage = "https://docs.xfce.org/apps/catfish/start";
-    description = "Handy file search tool";
-    mainProgram = "catfish";
-    longDescription = ''
-      Catfish is a handy file searching tool. The interface is
-      intentionally lightweight and simple, using only GTK 3.
-      You can configure it to your needs by using several command line
-      options.
-    '';
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 22f66917baf4..cd9f94d1db51 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -18,8 +18,6 @@ makeScopeWithSplicing' {
 
       #### APPLICATIONS
 
-      catfish = callPackage ./applications/catfish { };
-
       gigolo = callPackage ./applications/gigolo { };
 
       mousepad = callPackage ./applications/mousepad { };
@@ -97,6 +95,7 @@ makeScopeWithSplicing' {
   xfdesktop = lib.warnOnInstantiate "‘xfce.xfdesktop’ was moved to top-level. Please use ‘pkgs.xfdesktop’ directly" pkgs.xfdesktop; # Added on 2025-12-26
   xfwm4 = lib.warnOnInstantiate "‘xfce.xfwm4’ was moved to top-level. Please use ‘pkgs.xfwm4’ directly" pkgs.xfwm4; # Added on 2025-12-26
   xfce4-appfinder = lib.warnOnInstantiate "‘xfce.xfce4-appfinder’ was moved to top-level. Please use ‘pkgs.xfce4-appfinder’ directly" pkgs.xfce4-appfinder; # Added on 2025-12-26
+  catfish = lib.warnOnInstantiate "‘xfce.catfish’ was moved to top-level. Please use ‘pkgs.catfish’ directly" pkgs.catfish; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
