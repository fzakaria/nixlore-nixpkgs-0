From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos-test-driver: use regular callPackage
Date: Sun, 01 Nov 2026 20:07:58 +0000
Message-ID: <581905.patch.33516341df3f@nixpkgs.nixlore.dev>
In-Reply-To: <581905@nixpkgs.nixlore.dev>
References: <581905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581905/commits/33516341df3feb702224833726ee3ce51aff80dc
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 46 ++++++++++++++-----------------
 pkgs/top-level/all-packages.nix   |  7 +----
 2 files changed, 22 insertions(+), 31 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 2c06392d065a..27dccccbfc15 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -2,24 +2,14 @@
   lib,
   stdenv,
 
-  buildPythonApplication,
-  colorama,
+  python3Packages,
   coreutils,
   imagemagick_light,
-  ipython,
-  junit-xml,
-  ptpython,
-  pydantic,
-  python,
-  ovmfvartool,
-  remote-pdb,
-  ruff,
-  ty,
+  libtiff,
 
   netpbm,
   vhost-device-vsock,
   nixosTests,
-  setuptools,
   socat,
   systemd,
   tesseract4,
@@ -31,27 +21,33 @@
   extraPythonPackages ? (_: [ ]),
 }:
 
-buildPythonApplication {
+let
+  imagemagick_light = imagemagick_light.override { inherit libtiff; };
+  tesseract4 = tesseract4.override { enableLanguages = [ "eng" ]; };
+in
+python3Packages.buildPythonApplication {
   pname = "nixos-test-driver";
   version = "1.1";
   pyproject = true;
 
   src = ./src;
 
-  build-system = [
+  build-system = with python3Packages; [
     setuptools
   ];
 
-  dependencies = [
-    colorama
-    ipython
-    junit-xml
-    ptpython
-    pydantic
-    ovmfvartool
-    remote-pdb
-  ]
-  ++ extraPythonPackages python.pkgs;
+  dependencies =
+    with python3Packages;
+    [
+      colorama
+      ipython
+      junit-xml
+      ptpython
+      pydantic
+      ovmfvartool
+      remote-pdb
+    ]
+    ++ extraPythonPackages python3Packages;
 
   propagatedBuildInputs = [
     coreutils
@@ -79,7 +75,7 @@ buildPythonApplication {
 
   doCheck = true;
 
-  nativeCheckInputs = [
+  nativeCheckInputs = with python3Packages; [
     ruff
     ty
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c191a4bd1d7..aa7bc9199535 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -202,12 +202,7 @@ with pkgs;
 
   inherit (nix-update) nix-update-script;
 
-  nixos-test-driver = pkgs.python3Packages.callPackage ../../nixos/lib/test-driver {
-    imagemagick_light = pkgs.imagemagick_light.override { inherit (pkgs) libtiff; };
-    tesseract4 = pkgs.tesseract4.override { enableLanguages = [ "eng" ]; };
-    # We want `pkgs.systemd`, *not* `python3Packages.system`.
-    systemd = pkgs.systemd;
-  };
+  nixos-test-driver = callPackage ../../nixos/lib/test-driver { };
 
   ### Push NixOS tests inside the fixed point
 
