From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mnemosyne: use pyproject = true, clean up, fix locales
Date: Fri, 18 Jul 2025 16:56:02 +0000
Message-ID: <426440.patch.f2c2c77abf8e@nixpkgs.nixlore.dev>
In-Reply-To: <426440@nixpkgs.nixlore.dev>
References: <426440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426440/commits/f2c2c77abf8e7aa4f0caf1e7efea6d837488c7f4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mn/mnemosyne/package.nix | 35 +++++++++++++--------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mn/mnemosyne/package.nix b/pkgs/by-name/mn/mnemosyne/package.nix
index 325bb12d7164..6da389c143ff 100644
--- a/pkgs/by-name/mn/mnemosyne/package.nix
+++ b/pkgs/by-name/mn/mnemosyne/package.nix
@@ -1,49 +1,48 @@
 {
   python3Packages,
   fetchurl,
-  anki,
+  qt6,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "mnemosyne";
   version = "2.10.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchurl {
     url = "mirror://sourceforge/project/mnemosyne-proj/mnemosyne/mnemosyne-${version}/Mnemosyne-${version}.tar.gz";
     sha256 = "sha256-zI79iuRXb5S0Y87KfdG+HKc0XVNQOAcBR7Zt/OdaBP4=";
   };
 
-  nativeBuildInputs = with python3Packages; [ pyqtwebengine.wrapQtAppsHook ];
+  postPatch = ''
+    # fix wrong installation location
+    substituteInPlace setup.py \
+      --replace-fail "path.join(sys.exec_prefix," "path.join("
+
+    substituteInPlace mnemosyne/libmnemosyne/gui_translators/gettext_gui_translator.py \
+      --replace-fail "path.join(sys.exec_prefix," "path.join('$out', "
+  '';
+
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+
+  buildInputs = [ qt6.qtbase ];
 
-  buildInputs = [ anki ];
+  build-system = with python3Packages; [ setuptools ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     cheroot
-    cherrypy
-    googletrans
+    googletrans # we should be using google-trans-new instead, but it's currently unpackaged
     gtts
     matplotlib
-    pyopengl
     pyqt6
     pyqt6-webengine
     argon2-cffi
     webob
   ];
 
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace '("", ["/usr/local/bin/mplayer"])' ""
-  '';
-
   # No tests/ directory in tarball
   doCheck = false;
 
-  postInstall = ''
-    mkdir -p $out/share/applications
-    mv mnemosyne.desktop $out/share/applications
-  '';
-
   dontWrapQtApps = true;
 
   makeWrapperArgs = [
