From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] leo-editor: migrate to by-name
Date: Thu, 07 Aug 2025 21:06:36 +0000
Message-ID: <431845.patch.891601dbde59@nixpkgs.nixlore.dev>
In-Reply-To: <431845@nixpkgs.nixlore.dev>
References: <431845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431845/commits/891601dbde590a1a3f1d9cddfee7b486e2bc8051
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/leo-editor/default.nix            | 112 ------------------
 pkgs/by-name/le/leo-editor/package.nix        | 112 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 112 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/applications/editors/leo-editor/default.nix
 create mode 100644 pkgs/by-name/le/leo-editor/package.nix

diff --git a/pkgs/applications/editors/leo-editor/default.nix b/pkgs/applications/editors/leo-editor/default.nix
deleted file mode 100644
index 59d20907f359..000000000000
--- a/pkgs/applications/editors/leo-editor/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  python3,
-  fetchFromGitHub,
-  makeWrapper,
-  wrapQtAppsHook,
-  makeDesktopItem,
-}:
-
-mkDerivation rec {
-  pname = "leo-editor";
-  version = "6.8.6.1";
-
-  src = fetchFromGitHub {
-    owner = "leo-editor";
-    repo = "leo-editor";
-    rev = version;
-    sha256 = "sha256-3ojiIjsGJpPgVSUi0QhIddqwsDxfRWxhxAQ5YmzwZiQ=";
-  };
-
-  dontBuild = true;
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    makeWrapper
-    python3
-  ];
-  propagatedBuildInputs = with python3.pkgs; [
-    pyqt6
-    docutils
-  ];
-
-  desktopItem = makeDesktopItem {
-    name = "leo-editor";
-    exec = "leo %U";
-    icon = "leoapp32";
-    type = "Application";
-    comment = meta.description;
-    desktopName = "Leo";
-    genericName = "Text Editor";
-    categories = [
-      "Application"
-      "Development"
-      "IDE"
-    ];
-    startupNotify = false;
-    mimeTypes = [
-      "text/plain"
-      "text/asp"
-      "text/x-c"
-      "text/x-script.elisp"
-      "text/x-fortran"
-      "text/html"
-      "application/inf"
-      "text/x-java-source"
-      "application/x-javascript"
-      "application/javascript"
-      "text/ecmascript"
-      "application/x-ksh"
-      "text/x-script.ksh"
-      "application/x-tex"
-      "text/x-script.rexx"
-      "text/x-pascal"
-      "text/x-script.perl"
-      "application/postscript"
-      "text/x-script.scheme"
-      "text/x-script.guile"
-      "text/sgml"
-      "text/x-sgml"
-      "application/x-bsh"
-      "application/x-sh"
-      "application/x-shar"
-      "text/x-script.sh"
-      "application/x-tcl"
-      "text/x-script.tcl"
-      "application/x-texinfo"
-      "application/xml"
-      "text/xml"
-      "text/x-asm"
-    ];
-  };
-
-  installPhase = ''
-    mkdir -p "$out/share/icons/hicolor/32x32/apps"
-    cp leo/Icons/leoapp32.png "$out/share/icons/hicolor/32x32/apps"
-
-    mkdir -p "$out/share/applications"
-    cp $desktopItem/share/applications/* $out/share/applications
-
-    mkdir -p $out/share/leo-editor
-    mv * $out/share/leo-editor
-
-    makeWrapper ${python3.interpreter} $out/bin/leo \
-      --set PYTHONPATH "$PYTHONPATH:$out/share/leo-editor" \
-      --add-flags "-O $out/share/leo-editor/launchLeo.py"
-
-    wrapQtApp $out/bin/leo
-  '';
-
-  meta = with lib; {
-    homepage = "https://leo-editor.github.io/leo-editor/";
-    description = "Powerful folding editor";
-    longDescription = "Leo is a PIM, IDE and outliner that accelerates the work flow of programmers, authors and web designers.";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      leonardoce
-      kashw2
-    ];
-    mainProgram = "leo";
-  };
-}
diff --git a/pkgs/by-name/le/leo-editor/package.nix b/pkgs/by-name/le/leo-editor/package.nix
new file mode 100644
index 000000000000..1ac0832c5610
--- /dev/null
+++ b/pkgs/by-name/le/leo-editor/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  python3,
+  fetchFromGitHub,
+  makeWrapper,
+  makeDesktopItem,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "leo-editor";
+  version = "6.8.6.1";
+
+  src = fetchFromGitHub {
+    owner = "leo-editor";
+    repo = "leo-editor";
+    rev = version;
+    sha256 = "sha256-3ojiIjsGJpPgVSUi0QhIddqwsDxfRWxhxAQ5YmzwZiQ=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+    makeWrapper
+    python3
+  ];
+  propagatedBuildInputs = with python3.pkgs; [
+    pyqt6
+    docutils
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = "leo-editor";
+    exec = "leo %U";
+    icon = "leoapp32";
+    type = "Application";
+    comment = meta.description;
+    desktopName = "Leo";
+    genericName = "Text Editor";
+    categories = [
+      "Application"
+      "Development"
+      "IDE"
+    ];
+    startupNotify = false;
+    mimeTypes = [
+      "text/plain"
+      "text/asp"
+      "text/x-c"
+      "text/x-script.elisp"
+      "text/x-fortran"
+      "text/html"
+      "application/inf"
+      "text/x-java-source"
+      "application/x-javascript"
+      "application/javascript"
+      "text/ecmascript"
+      "application/x-ksh"
+      "text/x-script.ksh"
+      "application/x-tex"
+      "text/x-script.rexx"
+      "text/x-pascal"
+      "text/x-script.perl"
+      "application/postscript"
+      "text/x-script.scheme"
+      "text/x-script.guile"
+      "text/sgml"
+      "text/x-sgml"
+      "application/x-bsh"
+      "application/x-sh"
+      "application/x-shar"
+      "text/x-script.sh"
+      "application/x-tcl"
+      "text/x-script.tcl"
+      "application/x-texinfo"
+      "application/xml"
+      "text/xml"
+      "text/x-asm"
+    ];
+  };
+
+  installPhase = ''
+    mkdir -p "$out/share/icons/hicolor/32x32/apps"
+    cp leo/Icons/leoapp32.png "$out/share/icons/hicolor/32x32/apps"
+
+    mkdir -p "$out/share/applications"
+    cp $desktopItem/share/applications/* $out/share/applications
+
+    mkdir -p $out/share/leo-editor
+    mv * $out/share/leo-editor
+
+    makeWrapper ${python3.interpreter} $out/bin/leo \
+      --set PYTHONPATH "$PYTHONPATH:$out/share/leo-editor" \
+      --add-flags "-O $out/share/leo-editor/launchLeo.py"
+
+    wrapQtApp $out/bin/leo
+  '';
+
+  meta = with lib; {
+    homepage = "https://leo-editor.github.io/leo-editor/";
+    description = "Powerful folding editor";
+    longDescription = "Leo is a PIM, IDE and outliner that accelerates the work flow of programmers, authors and web designers.";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      leonardoce
+      kashw2
+    ];
+    mainProgram = "leo";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 240e00fda5e0..3de92a8517c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12649,8 +12649,6 @@ with pkgs;
 
   lenovo-legion = libsForQt5.callPackage ../os-specific/linux/lenovo-legion/app.nix { };
 
-  leo-editor = libsForQt5.callPackage ../applications/editors/leo-editor { };
-
   libkiwix = callPackage ../applications/misc/kiwix/lib.nix { };
 
   libreoffice-bin = callPackage ../applications/office/libreoffice/darwin { };
