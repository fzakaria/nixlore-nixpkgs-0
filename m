From: "Henrique Oliveira" <github@m0streng0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcu: 4.0.34 -> 5.1.0
Date: Mon, 08 Jun 2026 10:28:06 +0000
Message-ID: <529471.patch.442575a9afab@nixpkgs.nixlore.dev>
In-Reply-To: <529471@nixpkgs.nixlore.dev>
References: <529471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529471/commits/442575a9afab9068935b1ba3377b47c54dc8119c
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Migrate from Qt 5 (PySide2) to Qt 6 (PySide6)
- Drop Python 3.12 pin, no longer needed without shiboken2
- Add qt6.qtsvg to buildInputs (QtSvgWidgets split in Qt 6)

Release notes: https://www.davisr.me/projects/rcu/
---
 pkgs/by-name/rc/rcu/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 389126e2ce29..8432db8ced65 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -9,22 +9,17 @@
   coreutils,
   desktopToDarwinBundle,
   gnutar,
-  libsForQt5,
+  qt6,
   makeDesktopItem,
   net-tools,
   protobuf,
-  python312Packages,
+  python3Packages,
   system-config-printer,
   wget,
 }:
-
-let
-  # shiboken2 is broken on Python > 3.12
-  python3Packages = python312Packages;
-in
 python3Packages.buildPythonApplication rec {
   pname = "rcu";
-  version = "4.0.34";
+  version = "5.1.0";
 
   pyproject = false;
 
@@ -32,7 +27,7 @@ python3Packages.buildPythonApplication rec {
     let
       src-tarball = requireFile {
         name = "rcu-${version}-source.tar.gz";
-        hash = "sha256-9YhhsLqAcevjJmENWVWfA1ursPz3mgFz8mzLLSNlXVM=";
+        hash = "sha256-s5cqUu2hJEHpLVUwTbNYLQCNXMjv0vFGzQb041+XEqA=";
         url = "https://www.davisr.me/projects/rcu/";
         meta = {
           # `requireFile` sets `lib.licenses.unfree` by default
@@ -69,15 +64,16 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [
     copyDesktopItems
     protobuf
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     desktopToDarwinBundle
   ];
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtwayland
+    qt6.qtbase
+    qt6.qtwayland
+    qt6.qtsvg
   ];
 
   propagatedBuildInputs = with python3Packages; [
@@ -88,7 +84,7 @@ python3Packages.buildPythonApplication rec {
     pikepdf
     pillow
     python3Packages.protobuf # otherwise it picks up protobuf from function args
-    pyside2
+    pyside6
   ];
 
   desktopItems = [
