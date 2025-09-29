From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] xfce4-dockbarx-plugin: move to by-name
Date: Mon, 29 Sep 2025 16:55:54 +0000
Message-ID: <447235.patch.51c597cbf9cb@nixpkgs.nixlore.dev>
In-Reply-To: <447235@nixpkgs.nixlore.dev>
References: <447235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447235/commits/51c597cbf9cb9d64951341adf9f8d1f9c5b6a021
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xf/xfce4-dockbarx-plugin/package.nix      | 72 +++++++++++++++++++
 .../xfce4-dockbarx-plugin/default.nix         | 72 -------------------
 2 files changed, 72 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix

diff --git a/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix b/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
new file mode 100644
index 000000000000..04c9ca7dc66c
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
@@ -0,0 +1,72 @@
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
+  xfce,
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
+    xfce.xfce4-panel
+    xfce.xfconf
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
+  meta = with lib; {
+    homepage = "https://github.com/xuzhen/xfce4-dockbarx-plugin";
+    description = "Plugins to embed DockbarX into xfce4-panel";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    teams = [ teams.xfce ];
+  };
+}
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
deleted file mode 100644
index 04c9ca7dc66c..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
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
-  xfce,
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
-    xfce.xfce4-panel
-    xfce.xfconf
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
-  meta = with lib; {
-    homepage = "https://github.com/xuzhen/xfce4-dockbarx-plugin";
-    description = "Plugins to embed DockbarX into xfce4-panel";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    teams = [ teams.xfce ];
-  };
-}
