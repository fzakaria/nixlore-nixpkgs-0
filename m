From: "Sunny" <sunnybhowmick0310@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ice-ssb: init at 6.0.8
Date: Thu, 09 Oct 2025 18:51:36 +0000
Message-ID: <450392.patch.f4f95ba98ac5@nixpkgs.nixlore.dev>
In-Reply-To: <450392@nixpkgs.nixlore.dev>
References: <450392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450392/commits/f4f95ba98ac54bda7d093b31f7f5a55178470318
X-GitHub-Login: sunworms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/ice-ssb/browser-paths.patch | 26 ++++++++
 pkgs/by-name/ic/ice-ssb/package.nix         | 69 +++++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/ic/ice-ssb/browser-paths.patch
 create mode 100644 pkgs/by-name/ic/ice-ssb/package.nix

diff --git a/pkgs/by-name/ic/ice-ssb/browser-paths.patch b/pkgs/by-name/ic/ice-ssb/browser-paths.patch
new file mode 100644
index 000000000000..77b111b86ece
--- /dev/null
+++ b/pkgs/by-name/ic/ice-ssb/browser-paths.patch
@@ -0,0 +1,26 @@
+--- a/usr/bin/ice
++++ b/usr/bin/ice
+@@ -22,6 +22,7 @@
+ import urllib.error
+ import os.path
+ import string
++import shutil ## added by sunworms ##
+ import gi  ## added by MG ##
+ gi.require_version('Gtk','3.0') ## added by MG ##
+ from gi.repository import Gtk
+@@ -38,10 +39,10 @@
+ _PROFILES_DIR = "{0}/profiles".format(_ICE_DIR)
+ _FF_PROFILES_DIR = "{0}/firefox".format(_ICE_DIR)
+ _ICE_ICON = "/usr/share/pixmaps/ice.png"
+-_CHROME_BIN = "/usr/bin/google-chrome"
+-_CHROMIUM_BIN = "/usr/bin/chromium-browser"
+-_VIVALDI_BIN = "/usr/bin/vivaldi"
+-_FIREFOX_BIN = "/usr/bin/firefox"
++_CHROME_BIN = shutil.which("google-chrome-stable") or shutil.which("google-chrome") or "google-chrome"
++_CHROMIUM_BIN = shutil.which("chromium-browser") or shutil.which("chromium") or "chromium"
++_VIVALDI_BIN = shutil.which("vivaldi-stable") or shutil.which("vivaldi") or "vivaldi"
++_FIREFOX_BIN = shutil.which("firefox") or "firefox"
+ 
+ gettext.bindtextdomain('messages', os.path.dirname(__file__)+ '/../share/ice/locale/')
+ gettext.textdomain('messages')
+
diff --git a/pkgs/by-name/ic/ice-ssb/package.nix b/pkgs/by-name/ic/ice-ssb/package.nix
new file mode 100644
index 000000000000..70486218b695
--- /dev/null
+++ b/pkgs/by-name/ic/ice-ssb/package.nix
@@ -0,0 +1,69 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  autoPatchelfHook,
+  pkgs,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ice-ssb";
+  version = "6.0.8";
+
+  src = fetchFromGitHub {
+    owner = "peppermintos";
+    repo = "ice";
+    tag = "v${version}";
+    hash = "sha256-gVcnNJEzU2rhzyBdO5HJUvh+moQ3q4AxNI4KcSboX5Q=";
+  };
+
+  patches = [ ./browser-paths.patch ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    python3Packages.wrapPython
+  ];
+
+  buildInputs = with pkgs; [
+    gobject-introspection
+    gtk3
+    wrapGAppsHook3
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    beautifulsoup4
+    pygobject3
+    lxml
+    requests
+  ];
+
+  postPatch = ''
+    substituteInPlace usr/bin/ice \
+      --replace "/usr/share/pixmaps/ice.png" "$out/share/pixmaps/ice.png"
+    substituteInPlace usr/bin/ice-firefox \
+      --replace "/usr/share/pixmaps/ice.png" "$out/share/pixmaps/ice.png"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r -f usr/bin/* $out/bin
+    chmod +x $out/bin/*
+
+    mkdir -p $out/lib
+    cp -r -f usr/lib/* $out/lib
+
+    mkdir -p $out/share
+    cp -r -f usr/share/* $out/share
+
+    wrapPythonProgramsIn $out/bin "$propagatedBuildInputs"
+  '';
+
+  meta = {
+    description = "Simple Site Specific Browser (SSB) manager";
+    homepage = "https://github.com/peppermintos/ice";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sunworms ];
+  };
+}
