From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rare: 1.10.11 -> 1.12.0.237
Date: Thu, 29 Oct 2026 17:52:46 +0000
Message-ID: <580611.patch.1967cb7928e6@nixpkgs.nixlore.dev>
In-Reply-To: <580611@nixpkgs.nixlore.dev>
References: <580611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580611/commits/1967cb7928e6ca5b70c68e9b93a532b12c05e358
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RareDevs/Rare/compare/1.10.11...1.12.0.237
---
 pkgs/by-name/ra/rare/package.nix | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
index d757d8813f02..652342f097a6 100644
--- a/pkgs/by-name/ra/rare/package.nix
+++ b/pkgs/by-name/ra/rare/package.nix
@@ -1,25 +1,30 @@
 {
   lib,
   fetchFromGitHub,
-  qt5,
+  qt6,
   legendary-gl,
   python3Packages,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rare";
-  version = "1.10.11";
+  version = "1.12.0.237";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RareDevs";
     repo = "Rare";
     tag = finalAttrs.version;
-    hash = "sha256-2DtI5iaK4bYdGfIEhPy52WaEqh+IJMZ6qo/348lMnLY=";
+    hash = "sha256-APca/YE3/tDZPxw+sV0CG2s8/zjCMgglBoHQm4YNxK8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
+    qt6.qtbase
   ];
 
   propagatedBuildInputs = [
@@ -28,21 +33,28 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [
     setuptools
+    setuptools-scm
   ];
 
   dependencies = with python3Packages; [
     orjson
     pypresence
-    pyqt5
+    pyside6
     qtawesome
     requests
-    typing-extensions
+    vdf
   ];
 
   dontWrapQtApps = true;
 
+  postPatch = ''
+    # PySide6-Essentials is a smaller version of PySide6, but the name mismatch breaks build
+    substituteInPlace pyproject.toml \
+      --replace-fail "PySide6-Essentials" "pyside6"
+  '';
+
   postInstall = ''
-    install -Dm644 misc/rare.desktop -t $out/share/applications/
+    install -Dm644 packaging/rare.desktop -t $out/share/applications/
     install -Dm644 $out/${python3Packages.python.sitePackages}/rare/resources/images/Rare.png $out/share/icons/rare.png
   '';
 
@@ -50,13 +62,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
-  # Project has no tests
-  doCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "GUI for Legendary, an Epic Games Launcher open source alternative";
     homepage = "https://github.com/RareDevs/Rare";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ VlaDexa ];
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     mainProgram = "rare";
