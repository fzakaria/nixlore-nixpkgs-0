From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qemu{,-qmp}: fix build / inputs
Date: Thu, 02 Jul 2026 06:26:02 +0000
Message-ID: <537690.patch.67839514e82e@nixpkgs.nixlore.dev>
In-Reply-To: <537690@nixpkgs.nixlore.dev>
References: <537690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537690/commits/67839514e82e616bbd45278269983820246adf04
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qemu-qmp/default.nix       | 22 +++++++++++++++++
 .../python-modules/qemu/default.nix           | 24 ++++---------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 27 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/qemu-qmp/default.nix b/pkgs/development/python-modules/qemu-qmp/default.nix
index 5d0e925fbc58..44f3820e8db4 100644
--- a/pkgs/development/python-modules/qemu-qmp/default.nix
+++ b/pkgs/development/python-modules/qemu-qmp/default.nix
@@ -4,6 +4,10 @@
   fetchFromGitLab,
   setuptools,
   setuptools-scm,
+  tuiSupport ? false,
+  urwid,
+  urwid-readline,
+  pygments,
 }:
 
 buildPythonPackage rec {
@@ -23,8 +27,26 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  propagatedBuildInputs =
+    [ ]
+    ++ lib.optionals tuiSupport [
+      pygments
+      urwid
+      urwid-readline
+    ];
+
+  # Make sure all binaries have their necessary inputs
+  checkPhase = ''
+    for bin in $out/bin/*; do
+      $bin --help
+    done
+  '';
   pythonImportsCheck = [ "qemu.qmp" ];
 
+  preFixup = lib.optionalString (!tuiSupport) ''
+    rm $out/bin/qmp-tui
+  '';
+
   meta = {
     description = "Asyncio library for communicating with QEMU Monitor Protocol (“QMP”) servers";
     # no changelog, included in the README of the homepage
diff --git a/pkgs/development/python-modules/qemu/default.nix b/pkgs/development/python-modules/qemu/default.nix
index bf3901980fc4..4445ea011979 100644
--- a/pkgs/development/python-modules/qemu/default.nix
+++ b/pkgs/development/python-modules/qemu/default.nix
@@ -2,13 +2,10 @@
   lib,
   buildPythonPackage,
   qemu,
+  qemu-qmp,
   setuptools,
   fuseSupport ? false,
   fusepy,
-  tuiSupport ? false,
-  urwid,
-  urwid-readline,
-  pygments,
 }:
 
 buildPythonPackage {
@@ -33,14 +30,7 @@ buildPythonPackage {
 
   buildInputs = [ setuptools ];
 
-  propagatedBuildInputs =
-    [ ]
-    ++ lib.optionals fuseSupport [ fusepy ]
-    ++ lib.optionals tuiSupport [
-      urwid
-      urwid-readline
-      pygments
-    ];
+  propagatedBuildInputs = [ qemu-qmp ] ++ lib.optionals fuseSupport [ fusepy ];
 
   # Project requires avocado-framework for testing, therefore replacing check phase
   checkPhase = ''
@@ -51,13 +41,9 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "qemu" ];
 
-  preFixup =
-    (lib.optionalString (!tuiSupport) ''
-      rm $out/bin/qmp-tui
-    '')
-    + (lib.optionalString (!fuseSupport) ''
-      rm $out/bin/qom-fuse
-    '');
+  preFixup = lib.optionalString (!fuseSupport) ''
+    rm $out/bin/qom-fuse
+  '';
 
   meta = {
     homepage = "https://www.qemu.org/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4e48cfb7c1c..9d116dbf2283 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9295,7 +9295,6 @@ with pkgs;
   qemu-python-utils = python3Packages.toPythonApplication (
     python3Packages.qemu.override {
       fuseSupport = true;
-      tuiSupport = true;
     }
   );
 
