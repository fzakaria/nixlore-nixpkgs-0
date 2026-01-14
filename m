From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/37] mnemosyne: clean up
Date: Wed, 14 Jan 2026 23:21:16 +0000
Message-ID: <480196.patch.706cd17dbdb6@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/706cd17dbdb6c4b264a80fe1579341d5d05f4376
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mn/mnemosyne/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mn/mnemosyne/package.nix b/pkgs/by-name/mn/mnemosyne/package.nix
index 29b7309a5289..150c42dd3eb9 100644
--- a/pkgs/by-name/mn/mnemosyne/package.nix
+++ b/pkgs/by-name/mn/mnemosyne/package.nix
@@ -2,6 +2,7 @@
   python3Packages,
   fetchurl,
   anki,
+  qt6,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -11,12 +12,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/project/mnemosyne-proj/mnemosyne/mnemosyne-${finalAttrs.version}/Mnemosyne-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-zI79iuRXb5S0Y87KfdG+HKc0XVNQOAcBR7Zt/OdaBP4=";
+    hash = "sha256-zI79iuRXb5S0Y87KfdG+HKc0XVNQOAcBR7Zt/OdaBP4=";
   };
 
-  nativeBuildInputs = with python3Packages; [ pyqtwebengine.wrapQtAppsHook ];
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
 
-  buildInputs = [ anki ];
+  buildInputs = [
+    anki
+    qt6.qtbase
+  ];
 
   propagatedBuildInputs = with python3Packages; [
     cheroot
@@ -31,11 +35,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     webob
   ];
 
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace '("", ["/usr/local/bin/mplayer"])' ""
-  '';
-
   # No tests/ directory in tarball
   doCheck = false;
 
