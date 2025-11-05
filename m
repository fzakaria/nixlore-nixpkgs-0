From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qnotero: use PEP517 python packaging
Date: Wed, 05 Nov 2025 19:56:38 +0000
Message-ID: <458918.patch.bd35c7839bdf@nixpkgs.nixlore.dev>
In-Reply-To: <458918@nixpkgs.nixlore.dev>
References: <458918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458918/commits/bd35c7839bdfb94b7bdf41a9b7d0ab95660cce81
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - refactor package to use setuptools
  - switch to replace-fail format
---
 pkgs/by-name/qn/qnotero/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qn/qnotero/package.nix b/pkgs/by-name/qn/qnotero/package.nix
index 65a00daf6cba..752b4f82035f 100644
--- a/pkgs/by-name/qn/qnotero/package.nix
+++ b/pkgs/by-name/qn/qnotero/package.nix
@@ -10,26 +10,28 @@ python3Packages.buildPythonPackage rec {
   pname = "qnotero";
 
   version = "2.3.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ealbiter";
     repo = "qnotero";
     tag = "v${version}";
-    sha256 = "sha256-Rym7neluRbYCpuezRQyLc6gSl3xbVR9fvhOxxW5+Nzo=";
+    hash = "sha256-Rym7neluRbYCpuezRQyLc6gSl3xbVR9fvhOxxW5+Nzo=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
     python3Packages.pyqt5
     libsForQt5.wrapQtAppsHook
   ];
 
   patchPhase = ''
     substituteInPlace ./setup.py \
-      --replace "/usr/share" "usr/share"
+      --replace-fail "/usr/share" "usr/share"
 
     substituteInPlace ./libqnotero/_themes/light.py \
-       --replace "/usr/share" "$out/usr/share"
+       --replace-fail "/usr/share" "$out/usr/share"
   '';
 
   preFixup = ''
@@ -41,7 +43,7 @@ python3Packages.buildPythonPackage rec {
     mv $out/usr/share/applications $out/share/applications
 
     substituteInPlace $out/share/applications/qnotero.desktop \
-      --replace "Icon=/usr/share/qnotero/resources/light/qnotero.png" "Icon=qnotero"
+      --replace-fail "Icon=/usr/share/qnotero/resources/light/qnotero.png" "Icon=qnotero"
 
     mkdir -p $out/share/icons/hicolor/64x64/apps
     ln -s $out/usr/share/qnotero/resources/light/qnotero.png \
