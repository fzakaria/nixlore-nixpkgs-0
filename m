From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: make a library
Date: Thu, 30 Apr 2026 15:23:40 +0000
Message-ID: <515095.patch.f1fc001e257b@nixpkgs.nixlore.dev>
In-Reply-To: <515095@nixpkgs.nixlore.dev>
References: <515095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515095/commits/f1fc001e257bdbcb9dc433dc1057e66bc124eb26
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix  |  4 ++--
 nixos/lib/testing/driver.nix       | 14 ++++++++------
 pkgs/top-level/all-packages.nix    |  8 --------
 pkgs/top-level/python-packages.nix |  8 ++++++++
 4 files changed, 18 insertions(+), 16 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 77638397d11c..0e5897dc131f 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
 
-  buildPythonApplication,
+  buildPythonPackage,
   colorama,
   coreutils,
   imagemagick_light,
@@ -32,7 +32,7 @@
   extraPythonPackages ? (_: [ ]),
 }:
 
-buildPythonApplication {
+buildPythonPackage {
   pname = "nixos-test-driver";
   version = "1.1";
   pyproject = true;
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 40584b10e00d..c2f20885ff5b 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -13,11 +13,13 @@ let
 
   # Reifies and correctly wraps the python test driver for
   # the respective qemu version and with or without ocr support
-  testDriver = config.pythonTestDriverPackage.override {
-    inherit (config) enableOCR extraPythonPackages;
-    qemu_pkg = config.qemu.package;
-    enableNspawn = config.containers != { };
-  };
+  testDriver = hostPkgs.python3Packages.toPythonApplication (
+    config.pythonTestDriverPackage.override {
+      inherit (config) enableOCR extraPythonPackages;
+      qemu_pkg = config.qemu.package;
+      enableNspawn = config.containers != { };
+    }
+  );
 
   pythonizeName =
     name:
@@ -123,7 +125,7 @@ in
     pythonTestDriverPackage = mkOption {
       description = "Package containing the python NixOS test driver implemetnation";
       type = types.package;
-      default = hostPkgs.nixos-test-driver;
+      default = hostPkgs.python3Packages.nixos-test-driver;
       readOnly = true;
     };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63c3b2417cf0..a722e5491539 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -195,14 +195,6 @@ with pkgs;
 
   inherit (nix-update) nix-update-script;
 
-  nixos-test-driver = pkgs.python3Packages.callPackage ../../nixos/lib/test-driver {
-    qemu_pkg = pkgs.qemu;
-    imagemagick_light = pkgs.imagemagick_light.override { inherit (pkgs) libtiff; };
-    tesseract4 = pkgs.tesseract4.override { enableLanguages = [ "eng" ]; };
-    # We want `pkgs.systemd`, *not* `python3Packages.system`.
-    systemd = pkgs.systemd;
-  };
-
   ### Push NixOS tests inside the fixed point
 
   # See also allTestsForSystem in nixos/release.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 770ef1bcca24..2c9e07b4b75f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11140,6 +11140,14 @@ self: super: with self; {
     nixl = pkgs.nixl.override { python3Packages = self; };
   };
 
+  nixos-test-driver = callPackage ../../nixos/lib/test-driver {
+    qemu_pkg = pkgs.qemu;
+    imagemagick_light = pkgs.imagemagick_light.override { inherit (pkgs) libtiff; };
+    tesseract4 = pkgs.tesseract4.override { enableLanguages = [ "eng" ]; };
+    # We want `pkgs.systemd`, *not* `python3Packages.systemd`.
+    systemd = pkgs.systemd;
+  };
+
   nixpkgs-plugin-update = callPackage ../development/python-modules/nixpkgs-plugin-update { };
 
   nixpkgs-pytools = callPackage ../development/python-modules/nixpkgs-pytools { };
