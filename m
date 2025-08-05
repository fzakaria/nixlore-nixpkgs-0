From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkosi-full: use the correct qemu package
Date: Tue, 05 Aug 2025 11:21:05 +0000
Message-ID: <431139.patch.d1e617f37efa@nixpkgs.nixlore.dev>
In-Reply-To: <431139@nixpkgs.nixlore.dev>
References: <431139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431139/commits/d1e617f37efa3b7ba5cd778f9a48c5dad158e8ed
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix | 21 +++++++--------------
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 867428ef1a17..42705165bf61 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
+  python3Packages,
   fetchFromGitHub,
   stdenv,
-  python,
   systemd,
   pandoc,
   kmod,
@@ -16,13 +16,6 @@
   replaceVars,
   udevCheckHook,
 
-  # Python packages
-  setuptools,
-  setuptools-scm,
-  wheel,
-  buildPythonApplication,
-  pytestCheckHook,
-
   # Optional dependencies
   withQemu ? false,
   qemu,
@@ -46,7 +39,7 @@ let
     withKernelInstall = true;
   };
 
-  pythonWithPefile = python.withPackages (ps: [ ps.pefile ]);
+  pythonWithPefile = python3Packages.python.withPackages (ps: [ ps.pefile ]);
 
   deps = [
     bash
@@ -63,7 +56,7 @@ let
     qemu
   ];
 in
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "mkosi";
   version = "25.3-unstable-2025-04-01";
   format = "pyproject";
@@ -106,9 +99,9 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [
     pandoc
-    setuptools
-    setuptools-scm
-    wheel
+    python3Packages.setuptools
+    python3Packages.setuptools-scm
+    python3Packages.wheel
     udevCheckHook
   ];
 
@@ -119,7 +112,7 @@ buildPythonApplication rec {
   '';
 
   checkInputs = [
-    pytestCheckHook
+    python3Packages.pytestCheckHook
   ];
 
   postInstall = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1f178de9235..4e87a8b4a789 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1102,7 +1102,7 @@ with pkgs;
     };
   };
 
-  mkosi = python3Packages.callPackage ../tools/virtualization/mkosi { inherit systemd; };
+  mkosi = callPackage ../tools/virtualization/mkosi { };
 
   mkosi-full = mkosi.override { withQemu = true; };
 
