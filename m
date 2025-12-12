From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/50] test driver: normalize callpackage call
Date: Fri, 12 Dec 2025 19:27:55 +0000
Message-ID: <470224.patch.0024056f2b2a@nixpkgs.nixlore.dev>
In-Reply-To: <470224@nixpkgs.nixlore.dev>
References: <470224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470224/commits/0024056f2b2a92621d71450f10dfc36bfefb0839
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 45 ++++++++++++++++++-------------
 nixos/lib/testing/driver.nix      |  2 +-
 2 files changed, 28 insertions(+), 19 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index cb3729941d0e..ed8eb2c8c771 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -1,41 +1,50 @@
 {
   lib,
-  python3Packages,
-  enableOCR ? false,
-  qemu_pkg ? qemu_test,
+
+  buildPythonApplication,
+  colorama,
   coreutils,
   imagemagick_light,
+  ipython,
+  junit-xml,
+  mypy,
+  ptpython,
+  python,
+  ruff,
+  remote-pdb,
+
   netpbm,
+  nixosTests,
+  qemu_pkg ? qemu_test,
   qemu_test,
+  setuptools,
   socat,
-  ruff,
   tesseract4,
   vde2,
+
+  enableOCR ? false,
   extraPythonPackages ? (_: [ ]),
-  nixosTests,
 }:
 
-python3Packages.buildPythonApplication {
+buildPythonApplication {
   pname = "nixos-test-driver";
   version = "1.1";
   pyproject = true;
 
   src = ./src;
 
-  build-system = with python3Packages; [
+  build-system = [
     setuptools
   ];
 
-  dependencies =
-    with python3Packages;
-    [
-      colorama
-      junit-xml
-      ptpython
-      ipython
-      remote-pdb
-    ]
-    ++ extraPythonPackages python3Packages;
+  dependencies = [
+    colorama
+    ipython
+    junit-xml
+    ptpython
+    remote-pdb
+  ]
+  ++ extraPythonPackages python.pkgs;
 
   propagatedBuildInputs = [
     coreutils
@@ -55,7 +64,7 @@ python3Packages.buildPythonApplication {
 
   doCheck = true;
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = [
     mypy
     ruff
   ];
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 9eb7f8b7e3e8..fa2ac2c6eef3 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -9,7 +9,7 @@ let
 
   # Reifies and correctly wraps the python test driver for
   # the respective qemu version and with or without ocr support
-  testDriver = hostPkgs.callPackage ../test-driver {
+  testDriver = hostPkgs.python3Packages.callPackage ../test-driver {
     inherit (config) enableOCR extraPythonPackages;
     qemu_pkg = config.qemu.package;
     imagemagick_light = hostPkgs.imagemagick_light.override { inherit (hostPkgs) libtiff; };
