From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hushboard: move to by-name
Date: Sat, 27 Sep 2025 10:02:29 +0000
Message-ID: <446600.patch.f4d9842f7d0d@nixpkgs.nixlore.dev>
In-Reply-To: <446600@nixpkgs.nixlore.dev>
References: <446600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446600/commits/f4d9842f7d0df311b99801668d25493267f7f401
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/hushboard/default.nix | 86 -------------------
 pkgs/by-name/hu/hushboard/package.nix         | 81 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 81 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/applications/audio/hushboard/default.nix
 create mode 100644 pkgs/by-name/hu/hushboard/package.nix

diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
deleted file mode 100644
index fe925dbaef0e..000000000000
--- a/pkgs/applications/audio/hushboard/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  gobject-introspection,
-  gtk3,
-  libappindicator,
-  libpulseaudio,
-  librsvg,
-  pycairo,
-  pygobject3,
-  six,
-  wrapGAppsHook3,
-  xlib,
-  nix-update-script,
-  setuptools,
-}:
-
-buildPythonApplication {
-  pname = "hushboard";
-  version = "unstable-2021-03-17";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "stuartlangridge";
-    repo = "hushboard";
-    rev = "c16611c539be111891116a737b02c5fb359ad1fc";
-    sha256 = "06jav6j0bsxhawrq31cnls8zpf80fpwk0cak5s82js6wl4vw2582";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk3
-    libappindicator
-    libpulseaudio
-  ];
-
-  propagatedBuildInputs = [
-    pycairo
-    pygobject3
-    six
-    xlib
-  ];
-
-  postPatch = ''
-    substituteInPlace hushboard/_pulsectl.py \
-      --replace "ctypes.util.find_library('libpulse') or 'libpulse.so.0'" "'${libpulseaudio}/lib/libpulse.so.0'"
-    substituteInPlace snap/gui/hushboard.desktop \
-      --replace "\''${SNAP}/hushboard/icons/hushboard.svg" "hushboard"
-  '';
-
-  postInstall = ''
-    # Fix tray icon, see e.g. https://github.com/NixOS/nixpkgs/pull/43421
-    wrapProgram $out/bin/hushboard \
-      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
-
-    mkdir -p $out/share/applications $out/share/icons/hicolor/{scalable,512x512}/apps
-    cp snap/gui/hushboard.desktop $out/share/applications
-    cp hushboard/icons/hushboard.svg $out/share/icons/hicolor/scalable/apps
-    cp hushboard-512.png $out/share/icons/hicolor/512x512/apps/hushboard.png
-  '';
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "hushboard"
-  ];
-
-  meta = {
-    homepage = "https://kryogenix.org/code/hushboard/";
-    license = lib.licenses.mit;
-    description = "Mute your microphone while typing";
-    mainProgram = "hushboard";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ keysmashes ];
-  };
-}
diff --git a/pkgs/by-name/hu/hushboard/package.nix b/pkgs/by-name/hu/hushboard/package.nix
new file mode 100644
index 000000000000..990f03f3f845
--- /dev/null
+++ b/pkgs/by-name/hu/hushboard/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gobject-introspection,
+  gtk3,
+  libappindicator,
+  libpulseaudio,
+  librsvg,
+  wrapGAppsHook3,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "hushboard";
+  version = "unstable-2021-03-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "stuartlangridge";
+    repo = "hushboard";
+    rev = "c16611c539be111891116a737b02c5fb359ad1fc";
+    sha256 = "06jav6j0bsxhawrq31cnls8zpf80fpwk0cak5s82js6wl4vw2582";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    libappindicator
+    libpulseaudio
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pycairo
+    pygobject3
+    six
+    xlib
+  ];
+
+  postPatch = ''
+    substituteInPlace hushboard/_pulsectl.py \
+      --replace "ctypes.util.find_library('libpulse') or 'libpulse.so.0'" "'${libpulseaudio}/lib/libpulse.so.0'"
+    substituteInPlace snap/gui/hushboard.desktop \
+      --replace "\''${SNAP}/hushboard/icons/hushboard.svg" "hushboard"
+  '';
+
+  postInstall = ''
+    # Fix tray icon, see e.g. https://github.com/NixOS/nixpkgs/pull/43421
+    wrapProgram $out/bin/hushboard \
+      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
+
+    mkdir -p $out/share/applications $out/share/icons/hicolor/{scalable,512x512}/apps
+    cp snap/gui/hushboard.desktop $out/share/applications
+    cp hushboard/icons/hushboard.svg $out/share/icons/hicolor/scalable/apps
+    cp hushboard-512.png $out/share/icons/hicolor/512x512/apps/hushboard.png
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "hushboard"
+  ];
+
+  meta = {
+    homepage = "https://kryogenix.org/code/hushboard/";
+    license = lib.licenses.mit;
+    description = "Mute your microphone while typing";
+    mainProgram = "hushboard";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ keysmashes ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb1dcee87fe4..556791e70526 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11879,8 +11879,6 @@ with pkgs;
 
   huggle = libsForQt5.callPackage ../applications/misc/huggle { };
 
-  hushboard = python3.pkgs.callPackage ../applications/audio/hushboard { };
-
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
 
   jackline = callPackage ../applications/networking/instant-messengers/jackline {
