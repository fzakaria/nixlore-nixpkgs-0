From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] polychromatic: migrate to by-name
Date: Sat, 03 Jan 2026 01:41:57 +0000
Message-ID: <476463.patch.c827f9abbd84@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/c827f9abbd849f9814c634366d0c558518e093b3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/polychromatic/default.nix            | 97 -------------------
 pkgs/by-name/po/polychromatic/package.nix     | 97 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 97 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/misc/polychromatic/default.nix
 create mode 100644 pkgs/by-name/po/polychromatic/package.nix

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
deleted file mode 100644
index 6c81de45df6d..000000000000
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gettext,
-  ninja,
-  meson,
-  sassc,
-  python3Packages,
-  gobject-introspection,
-  wrapGAppsHook3,
-  libayatana-appindicator,
-  libxcb,
-  qt6,
-  ibus,
-  usbutils,
-  psmisc,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "polychromatic";
-  version = "0.9.3";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "polychromatic";
-    repo = "polychromatic";
-    tag = "v${version}";
-    hash = "sha256-fw4XLaivf8kRkNaemHvd9zcVKn87ZZhP+ZDJsCJHv/4=";
-  };
-
-  postPatch = ''
-    patchShebangs scripts
-    substituteInPlace scripts/build-styles.sh \
-      --replace-fail '$(which sassc 2>/dev/null)' '${sassc}/bin/sassc' \
-      --replace-fail '$(which sass 2>/dev/null)' '${sassc}/bin/sass'
-    substituteInPlace polychromatic/paths.py \
-      --replace-fail "/usr/share/polychromatic" "$out/share/polychromatic"
-  '';
-
-  preConfigure = ''
-    scripts/build-styles.sh
-  '';
-
-  nativeBuildInputs = [
-    gettext
-    gobject-introspection
-    meson
-    ninja
-    sassc
-    wrapGAppsHook3
-    qt6.wrapQtAppsHook
-    qt6.qtbase
-  ];
-
-  buildInputs = [ qt6.qtwayland ];
-
-  propagatedBuildInputs =
-    with python3Packages;
-    [
-      colorama
-      colour
-      openrazer
-      pyqt6
-      pyqt6-webengine
-      requests
-      setproctitle
-      libxcb
-      openrazer-daemon
-      ibus
-      usbutils
-    ]
-    ++ [
-      libayatana-appindicator
-      psmisc
-    ];
-
-  dontWrapGApps = true;
-  dontWrapQtApps = true;
-
-  makeWrapperArgs = [
-    "\${gappsWrapperArgs[@]}"
-    "\${qtWrapperArgs[@]}"
-  ];
-
-  meta = {
-    homepage = "https://polychromatic.app/";
-    description = "Graphical front-end and tray applet for configuring Razer peripherals on GNU/Linux";
-    longDescription = ''
-      Polychromatic is a frontend for OpenRazer that enables Razer devices
-      to control lighting effects and more on GNU/Linux.
-    '';
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ evanjs ];
-    mainProgram = "polychromatic-controller";
-  };
-}
diff --git a/pkgs/by-name/po/polychromatic/package.nix b/pkgs/by-name/po/polychromatic/package.nix
new file mode 100644
index 000000000000..507d14663f6f
--- /dev/null
+++ b/pkgs/by-name/po/polychromatic/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  fetchFromGitHub,
+  gettext,
+  ninja,
+  meson,
+  sassc,
+  python3Packages,
+  gobject-introspection,
+  wrapGAppsHook3,
+  libayatana-appindicator,
+  libxcb,
+  qt6Packages,
+  ibus,
+  usbutils,
+  psmisc,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "polychromatic";
+  version = "0.9.3";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "polychromatic";
+    repo = "polychromatic";
+    tag = "v${version}";
+    hash = "sha256-fw4XLaivf8kRkNaemHvd9zcVKn87ZZhP+ZDJsCJHv/4=";
+  };
+
+  postPatch = ''
+    patchShebangs scripts
+    substituteInPlace scripts/build-styles.sh \
+      --replace-fail '$(which sassc 2>/dev/null)' '${sassc}/bin/sassc' \
+      --replace-fail '$(which sass 2>/dev/null)' '${sassc}/bin/sass'
+    substituteInPlace polychromatic/paths.py \
+      --replace-fail "/usr/share/polychromatic" "$out/share/polychromatic"
+  '';
+
+  preConfigure = ''
+    scripts/build-styles.sh
+  '';
+
+  nativeBuildInputs = [
+    gettext
+    gobject-introspection
+    meson
+    ninja
+    sassc
+    wrapGAppsHook3
+    qt6Packages.wrapQtAppsHook
+    qt6Packages.qtbase
+  ];
+
+  buildInputs = [ qt6Packages.qtwayland ];
+
+  propagatedBuildInputs =
+    with python3Packages;
+    [
+      colorama
+      colour
+      openrazer
+      pyqt6
+      pyqt6-webengine
+      requests
+      setproctitle
+      libxcb
+      openrazer-daemon
+      ibus
+      usbutils
+    ]
+    ++ [
+      libayatana-appindicator
+      psmisc
+    ];
+
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+    "\${qtWrapperArgs[@]}"
+  ];
+
+  meta = {
+    homepage = "https://polychromatic.app/";
+    description = "Graphical front-end and tray applet for configuring Razer peripherals on GNU/Linux";
+    longDescription = ''
+      Polychromatic is a frontend for OpenRazer that enables Razer devices
+      to control lighting effects and more on GNU/Linux.
+    '';
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ evanjs ];
+    mainProgram = "polychromatic-controller";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c3a5ebe72ce..ed8c718db025 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9758,8 +9758,6 @@ with pkgs;
 
   papis = with python3Packages; toPythonApplication papis;
 
-  polychromatic = qt6Packages.callPackage ../applications/misc/polychromatic { };
-
   scheherazade-new = scheherazade.override {
     version = "4.400";
   };
