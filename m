From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] xfce4-dock{barx,like}-plugin: move to top-level; xfce-dockbarx-plugin: fix build
Date: Sat, 20 Dec 2025 03:02:05 +0000
Message-ID: <472595.patch.fd8890765ae7@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/fd8890765ae77e300cd530c587ac66d8b6d95b73
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-dockbarx-plugin/package.nix      | 75 +++++++++++++++++++
 .../xf/xfce4-docklike-plugin/package.nix      | 70 +++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  7 +-
 .../xfce4-dockbarx-plugin/default.nix         | 73 ------------------
 .../xfce4-docklike-plugin/default.nix         | 70 -----------------
 5 files changed, 148 insertions(+), 147 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
 create mode 100644 pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix b/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
new file mode 100644
index 000000000000..5915158761a2
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  cmake,
+  dockbarx,
+  gobject-introspection,
+  keybinder3,
+  pkg-config,
+  python3Packages,
+  wrapGAppsHook3,
+  xfce4-panel,
+  xfconf,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xfce4-dockbarx-plugin";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "xuzhen";
+    repo = "xfce4-dockbarx-plugin";
+    rev = "v${version}";
+    sha256 = "sha256-ZxaWORqA8LiM4CzakxClg5C6AsyHrzCGydgboCrC45g=";
+  };
+
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];
+
+  pythonPath = [
+    dockbarx
+    python3Packages.pygobject3
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gobject-introspection
+    pkg-config
+    python3Packages.wrapPython
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    keybinder3
+    python3Packages.python
+    xfce4-panel
+    xfconf
+  ]
+  ++ pythonPath;
+
+  postPatch = ''
+    # We execute the wrapped xfce4-panel-plug directly.
+    # Since argv is used for g_free() we also need to shift the indexes.
+    substituteInPlace src/xfce_panel_plugin.c \
+      --replace '"python3",' "" \
+      --replace "g_free(argv[3]);" "g_free(argv[2]);" \
+      --replace "g_free(argv[5]);" "g_free(argv[4]);"
+
+    patchShebangs src/xfce4-dockbarx-plug.py
+  '';
+
+  postFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    chmod +x $out/share/dockbarx/xfce4-panel-plug
+    wrapPythonProgramsIn "$out/share/dockbarx" "$out $pythonPath"
+  '';
+
+  meta = {
+    homepage = "https://github.com/xuzhen/xfce4-dockbarx-plugin";
+    description = "Plugins to embed DockbarX into xfce4-panel";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+}
diff --git a/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
new file mode 100644
index 000000000000..3253513edaa9
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  cairo,
+  glib,
+  gtk3,
+  gtk-layer-shell,
+  libX11,
+  libXi,
+  libxfce4ui,
+  libxfce4util,
+  libxfce4windowing,
+  xfce4-panel,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-docklike-plugin";
+  version = "0.5.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "panel-plugins";
+    repo = "xfce4-docklike-plugin";
+    tag = "xfce4-docklike-plugin-${finalAttrs.version}";
+    hash = "sha256-1R9qQKqn/CIV36GYmyg54t3xiY23qUs5EMLxvAIavK8=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    glib
+    gtk3
+    gtk-layer-shell
+    libX11
+    libXi
+    libxfce4ui
+    libxfce4util
+    libxfce4windowing
+    xfce4-panel
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-docklike-plugin-"; };
+
+  meta = {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-docklike-plugin/start";
+    description = "Modern, minimalist taskbar for Xfce";
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 7eb418fd78a0..e3a689fc72df 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -89,10 +89,6 @@ makeScopeWithSplicing' {
 
       #### PANEL PLUGINS
 
-      xfce4-dockbarx-plugin = callPackage ./panel-plugins/xfce4-dockbarx-plugin { };
-
-      xfce4-docklike-plugin = callPackage ./panel-plugins/xfce4-docklike-plugin { };
-
       xfce4-eyes-plugin = callPackage ./panel-plugins/xfce4-eyes-plugin { };
 
       xfce4-fsguard-plugin = callPackage ./panel-plugins/xfce4-fsguard-plugin { };
@@ -166,4 +162,7 @@ makeScopeWithSplicing' {
   xfce4-clipman-plugin = lib.warnOnInstantiate "‘xfce.xfce4-clipman-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-clipman-plugin’ directly" pkgs.xfce4-clipman-plugin; # Added on 2025-12-19
   xfce4-cpufreq-plugin = lib.warnOnInstantiate "‘xfce.xfce4-cpufreq-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-cpufreq-plugin’ directly" pkgs.xfce4-cpufreq-plugin; # Added on 2025-12-19
   xfce4-cpugraph-plugin = lib.warnOnInstantiate "‘xfce.xfce4-cpugraph-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-cpugraph-plugin’ directly" pkgs.xfce4-cpugraph-plugin; # Added on 2025-12-19
+  xfce4-dockbarx-plugin = lib.warnOnInstantiate "‘xfce.xfce4-dockbarx-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-dockbarx-plugin’ directly" pkgs.xfce4-dockbarx-plugin; # Added on 2025-12-19
+  xfce4-docklike-plugin = lib.warnOnInstantiate "‘xfce.xfce4-docklike-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-docklike-plugin’ directly" pkgs.xfce4-docklike-plugin; # Added on 2025-12-19
+
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
deleted file mode 100644
index cdf9fad0adc6..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bash,
-  cmake,
-  dockbarx,
-  gobject-introspection,
-  keybinder3,
-  pkg-config,
-  python3Packages,
-  wrapGAppsHook3,
-  xfce4-panel,
-  xfconf,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xfce4-dockbarx-plugin";
-  version = "0.7.2";
-
-  src = fetchFromGitHub {
-    owner = "xuzhen";
-    repo = "xfce4-dockbarx-plugin";
-    rev = "v${version}";
-    sha256 = "sha256-ZxaWORqA8LiM4CzakxClg5C6AsyHrzCGydgboCrC45g=";
-  };
-
-  pythonPath = [
-    dockbarx
-    python3Packages.pygobject3
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    gobject-introspection
-    pkg-config
-    python3Packages.wrapPython
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    keybinder3
-    python3Packages.python
-    xfce4-panel
-    xfconf
-  ]
-  ++ pythonPath;
-
-  postPatch = ''
-    # We execute the wrapped xfce4-panel-plug directly.
-    # Since argv is used for g_free() we also need to shift the indexes.
-    substituteInPlace src/xfce_panel_plugin.c \
-      --replace '"python3",' "" \
-      --replace "g_free(argv[3]);" "g_free(argv[2]);" \
-      --replace "g_free(argv[5]);" "g_free(argv[4]);"
-
-    patchShebangs src/xfce4-dockbarx-plug.py
-  '';
-
-  postFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-    chmod +x $out/share/dockbarx/xfce4-panel-plug
-    wrapPythonProgramsIn "$out/share/dockbarx" "$out $pythonPath"
-  '';
-
-  meta = {
-    homepage = "https://github.com/xuzhen/xfce4-dockbarx-plugin";
-    description = "Plugins to embed DockbarX into xfce4-panel";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.xfce ];
-  };
-}
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
deleted file mode 100644
index 3253513edaa9..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gettext,
-  meson,
-  ninja,
-  pkg-config,
-  cairo,
-  glib,
-  gtk3,
-  gtk-layer-shell,
-  libX11,
-  libXi,
-  libxfce4ui,
-  libxfce4util,
-  libxfce4windowing,
-  xfce4-panel,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-docklike-plugin";
-  version = "0.5.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "panel-plugins";
-    repo = "xfce4-docklike-plugin";
-    tag = "xfce4-docklike-plugin-${finalAttrs.version}";
-    hash = "sha256-1R9qQKqn/CIV36GYmyg54t3xiY23qUs5EMLxvAIavK8=";
-  };
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    gettext
-    glib # glib-compile-resources
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-    glib
-    gtk3
-    gtk-layer-shell
-    libX11
-    libXi
-    libxfce4ui
-    libxfce4util
-    libxfce4windowing
-    xfce4-panel
-  ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-docklike-plugin-"; };
-
-  meta = {
-    homepage = "https://docs.xfce.org/panel-plugins/xfce4-docklike-plugin/start";
-    description = "Modern, minimalist taskbar for Xfce";
-    license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
