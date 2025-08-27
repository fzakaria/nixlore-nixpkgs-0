From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wineasio: add wineasio-settings
Date: Wed, 27 Aug 2025 23:05:16 +0000
Message-ID: <437706.patch.4be90e083ef1@nixpkgs.nixlore.dev>
In-Reply-To: <437706@nixpkgs.nixlore.dev>
References: <437706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437706/commits/4be90e083ef1f7ae9c547e1689fca0450b00ee51
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wineasio-settings` is the GUI that comes with WineASIO. It hasn't
been included by the `wineasio` package up until now.
---
 pkgs/by-name/wi/wineasio/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/by-name/wi/wineasio/package.nix b/pkgs/by-name/wi/wineasio/package.nix
index 21ddf7083b35..9d1212dc59dc 100644
--- a/pkgs/by-name/wi/wineasio/package.nix
+++ b/pkgs/by-name/wi/wineasio/package.nix
@@ -6,6 +6,9 @@
   pkg-config,
   wineWowPackages,
   pkgsi686Linux,
+  python3,
+  python3Packages,
+  qt6,
 }:
 
 multiStdenv.mkDerivation rec {
@@ -20,6 +23,34 @@ multiStdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  wineasio-settings = python3Packages.buildPythonApplication {
+    inherit src version;
+    pname = "wineasio-settings";
+    pyproject = false;
+
+    sourceRoot = "${src.name}/gui";
+
+    postPatch = ''
+      patchShebangs wineasio-settings
+      substituteInPlace wineasio-settings \
+        --replace-fail /usr/bin/python3 ${python3}/bin/python3
+    '';
+
+    nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+    buildInputs = [ qt6.qtbase ];
+    dependencies = with python3Packages; [ pyqt6 ];
+
+    makeFlags = [ "PREFIX=$(out)" ];
+
+    dontWrapQtApps = true;
+    dontWrapPythonPrograms = true;
+
+    postFixup = ''
+      wrapQtApp $out/bin/wineasio-settings \
+        --prefix PYTHONPATH : "$PYTHONPATH"
+    '';
+  };
+
   nativeBuildInputs = [
     pkg-config
     wineWowPackages.stable
@@ -43,10 +74,15 @@ multiStdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
+
     install -D build32/wineasio32.dll    $out/lib/wine/i386-windows/wineasio32.dll
     install -D build32/wineasio32.dll.so $out/lib/wine/i386-unix/wineasio32.dll.so
     install -D build64/wineasio64.dll    $out/lib/wine/x86_64-windows/wineasio64.dll
     install -D build64/wineasio64.dll.so $out/lib/wine/x86_64-unix/wineasio64.dll.so
+
+    mkdir -p $out/bin
+    ln -s ${wineasio-settings}/bin/wineasio-settings $out/bin/wineasio-settings
+
     runHook postInstall
   '';
 
