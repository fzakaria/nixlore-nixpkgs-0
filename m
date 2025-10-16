From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rare: 1.10.11 -> 1.11.3
Date: Thu, 16 Oct 2025 22:47:44 +0000
Message-ID: <452754.patch.dd558a6f146c@nixpkgs.nixlore.dev>
In-Reply-To: <452754@nixpkgs.nixlore.dev>
References: <452754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452754/commits/dd558a6f146c1d8f9aab7bb926c3f716736df58e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rare/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
index c4579d0b4047..fa2c01d12555 100644
--- a/pkgs/by-name/ra/rare/package.nix
+++ b/pkgs/by-name/ra/rare/package.nix
@@ -1,46 +1,54 @@
 {
   lib,
   fetchFromGitHub,
-  qt5,
+  qt6,
   legendary-gl,
   python3Packages,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "rare";
-  version = "1.10.11";
+  version = "1.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RareDevs";
     repo = "Rare";
     tag = version;
-    hash = "sha256-2DtI5iaK4bYdGfIEhPy52WaEqh+IJMZ6qo/348lMnLY=";
+    hash = "sha256-RYPPR1nBBG7c7Eq8A+vc6OE33JIpe9VqgjDp9YCZz9k=";
   };
 
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
+    qt6.qtbase
   ];
 
   propagatedBuildInputs = [
     legendary-gl
+    python3Packages.pyside6
+    python3Packages.vdf
   ];
 
   build-system = with python3Packages; [
     setuptools
+    setuptools-scm
   ];
 
   dependencies = with python3Packages; [
     orjson
     pypresence
-    pyqt5
     qtawesome
     requests
-    typing-extensions
   ];
 
   dontWrapQtApps = true;
 
+  postPatch = ''
+    # PySide6-Essentials is a smaller version of PySide6, but the name mismatch breaks build
+    substituteInPlace pyproject.toml \
+      --replace-fail "PySide6-Essentials" "pyside6"
+  '';
+
   postInstall = ''
     install -Dm644 misc/rare.desktop -t $out/share/applications/
     install -Dm644 $out/${python3Packages.python.sitePackages}/rare/resources/images/Rare.png $out/share/pixmaps/rare.png
