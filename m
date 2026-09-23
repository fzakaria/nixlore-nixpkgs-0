From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.68.0 -> 2.69.0
Date: Wed, 23 Sep 2026 14:29:11 +0000
Message-ID: <566216.patch.053f7063f6c8@nixpkgs.nixlore.dev>
In-Reply-To: <566216@nixpkgs.nixlore.dev>
References: <566216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566216/commits/053f7063f6c8c99b8782220e5ff47736398101bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac79975ecfb56f80d3bf99436ea423466e4cd579)
---
 .../pyfa/dark-theme-wxpython-4.2-compat.patch | 19 +++++++++++++++++++
 pkgs/by-name/py/pyfa/package.nix              | 11 +++++++----
 2 files changed, 26 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/py/pyfa/dark-theme-wxpython-4.2-compat.patch

diff --git a/pkgs/by-name/py/pyfa/dark-theme-wxpython-4.2-compat.patch b/pkgs/by-name/py/pyfa/dark-theme-wxpython-4.2-compat.patch
new file mode 100644
index 000000000000..1827b8cebc22
--- /dev/null
+++ b/pkgs/by-name/py/pyfa/dark-theme-wxpython-4.2-compat.patch
@@ -0,0 +1,19 @@
+--- a/gui/utils/dark.py
++++ b/gui/utils/dark.py
+@@ -45,12 +45,12 @@
+         return False
+ 
+     theme = ThemeSettings.getInstance().get('theme')
+-    appearance = {
+-        ThemeSettings.SYSTEM: wx.App.Appearance.System,
+-        ThemeSettings.DARK: wx.App.Appearance.Dark,
+-    }.get(theme, wx.App.Appearance.Light)
+ 
+     try:
++        appearance = {
++            ThemeSettings.SYSTEM: wx.App.Appearance.System,
++            ThemeSettings.DARK: wx.App.Appearance.Dark,
++        }.get(theme, wx.App.Appearance.Light)
+         if 'wxMSW' in wx.PlatformInfo and theme != ThemeSettings.BRIGHT:
+             flags = wx.App.DarkMode_Always if theme == ThemeSettings.DARK else wx.App.DarkMode_Auto
+             if not app.MSWEnableDarkMode(flags):
diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index 3a75269e3d9d..ecf1c552f170 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -11,7 +11,7 @@
   copyDesktopItems,
 }:
 let
-  version = "2.68.0";
+  version = "2.69.0";
 in
 python3Packages.buildPythonApplication rec {
   inherit version;
@@ -22,9 +22,11 @@ python3Packages.buildPythonApplication rec {
     owner = "pyfa-org";
     repo = "Pyfa";
     tag = "v${version}";
-    hash = "sha256-obx4YG75XxpdlaFlmFmkXdkazHERhm5boOzSx7zDRQs=";
+    hash = "sha256-sLZ5907hsiYerYDKOWrBfnoNueqg7lbff0e1Eh4ia0g=";
   };
 
+  patches = [ ./dark-theme-wxpython-4.2-compat.patch ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "pyfa";
@@ -43,9 +45,10 @@ python3Packages.buildPythonApplication rec {
     matplotlib
     python-dateutil
     requests
-    sqlalchemy_1_4
+    sqlalchemy
     cryptography
     markdown2
+    packaging
     beautifulsoup4
     pyaml
     roman
@@ -72,7 +75,7 @@ python3Packages.buildPythonApplication rec {
   #
   # upstream does not include setup.py
   #
-  patchPhase = ''
+  postPatch = ''
     cat > setup.py <<EOF
       from setuptools import setup
       setup(
