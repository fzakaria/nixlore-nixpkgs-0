From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] qubes-manager: add meta
Date: Wed, 11 Sep 2024 15:55:56 +0000
Message-ID: <341215.patch.df424faa4add@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/df424faa4addf75d23c241d05d7612601ea2a7fc
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qubes-manager/package.nix | 87 ++++++++++++++---------
 1 file changed, 55 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/qu/qubes-manager/package.nix b/pkgs/by-name/qu/qubes-manager/package.nix
index c218e58acc9c..625abd6b4bc4 100644
--- a/pkgs/by-name/qu/qubes-manager/package.nix
+++ b/pkgs/by-name/qu/qubes-manager/package.nix
@@ -1,10 +1,19 @@
 {
-  stdenv,
+  lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
   qt5,
-}: let
-  inherit (python3.pkgs) buildPythonApplication pyqt5 setuptools qubes-core-admin-client qasync pyaml lxml;
+}:
+let
+  inherit (python3Packages)
+    buildPythonApplication
+    pyqt5
+    setuptools
+    qubes-core-admin-client
+    qasync
+    pyaml
+    lxml
+    ;
 
   version = "4.3.4-1";
 
@@ -15,38 +24,52 @@
     hash = "sha256-XcegcVjyb1JoXFFIX5Sj/QlZAn1H4bONwPpX/Yd+Njc=";
   };
 in
+buildPythonApplication {
+  inherit version src;
+  pname = "qubes-manager";
 
-  buildPythonApplication {
-    inherit version src;
-    pname = "qubes-manager";
+  nativeBuildInputs = [
+    setuptools
+    pyqt5
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
 
-    nativeBuildInputs = [
-      setuptools
-      pyqt5
-      qt5.qttools
-      qt5.wrapQtAppsHook
-    ];
+  dependencies = [
+    pyqt5
+    qubes-core-admin-client
+    qasync
+    pyaml
+    lxml
+    qt5.qtwayland
+  ];
 
-    dependencies = [
-      pyqt5
-      qubes-core-admin-client
-      qasync
-      pyaml
-      lxml
-    ];
+  preBuild = ''
+    make ui res translations python $makeFlags
+  '';
 
-    preBuild = ''
-      make ui res translations python $makeFlags
-    '';
+  installTargets = [ "python_install" ];
 
-    installTargets = ["python_install"];
+  postInstall = ''
+    make install $makeFlags
+    mv $out/usr/* $out
+    rm -d $out/usr
+  '';
 
-    postInstall = ''
-      make install $makeFlags
-      mv $out/usr/* $out
-      rm -d $out/usr
-    '';
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "LRELEASE_QT5=lrelease"
+  ];
+  pythonImportsCheck = [ "qubesmanager" ];
 
-    makeFlags = ["DESTDIR=$(out)" "LRELEASE_QT5=lrelease"];
-    pythonImportsCheck = ["qubesmanager"];
-  }
+  meta = {
+    description = "Qubes management UI";
+    homepage = "https://qubes-os.org";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      lach
+      sigmasquadron
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
