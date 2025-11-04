From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_41/52]_python3.pkgs.pyatspi:_2.46.1_=E2=86=92_2.58.0?=
Date: Tue, 04 Nov 2025 02:56:39 +0000
Message-ID: <458325.patch.5b7feb5518db@nixpkgs.nixlore.dev>
In-Reply-To: <458325@nixpkgs.nixlore.dev>
References: <458325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458325/commits/5b7feb5518db2b3728962c59405241473d80b12d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pyatspi2/-/compare/PYATSPI_2_46_1...2.58.0

Was ported to Meson.

Also clean up, and fix license:

- Library is LGPL-2.0-only.
- Examples are LGPL-2.1-or-later.
- Some tests are LGPL-2.0-or-later, some are GPL-2.0-or-later, and some are PSF-2.0.

Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 .../python-modules/pyatspi/default.nix        | 34 +++++++++----------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pyatspi/default.nix b/pkgs/development/python-modules/pyatspi/default.nix
index df80e01731ee..9e69b571c7fd 100644
--- a/pkgs/development/python-modules/pyatspi/default.nix
+++ b/pkgs/development/python-modules/pyatspi/default.nix
@@ -1,54 +1,52 @@
 {
   lib,
   fetchurl,
+  meson,
+  ninja,
   pkg-config,
   buildPythonPackage,
   isPy3k,
   at-spi2-core,
   pygobject3,
   gnome,
-  python,
 }:
 
 buildPythonPackage rec {
   pname = "pyatspi";
-  version = "2.46.1";
-  format = "other";
+  version = "2.58.0";
+
+  pyproject = false;
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "+R9qV0NOnAfRPVxL+BndeOjuYFqsKuRdjGTCgRT7BBs=";
+    url = "mirror://gnome/sources/pyatspi/${lib.versions.majorMinor version}/pyatspi-${version}.tar.xz";
+    sha256 = "6dKQ1TzH4wZtly/RilDuiF77i+CqJSYvGe9/iE/qDv8=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
 
   buildInputs = [
     at-spi2-core
     pygobject3
   ];
 
-  configureFlags = [ "PYTHON=${python.pythonOnBuildForHost.interpreter}" ];
-
-  postPatch = ''
-    # useless python existence check for us
-    substituteInPlace configure \
-      --replace '&& ! which' '&& false'
-  '';
-
   disabled = !isPy3k;
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "python3.pkgs.${pname}";
+      packageName = "pyatspi";
+      attrPath = "python3.pkgs.pyatspi";
       versionPolicy = "odd-unstable";
     };
   };
 
   meta = with lib; {
     description = "Python client bindings for D-Bus AT-SPI";
-    homepage = "https://wiki.linuxfoundation.org/accessibility/d-bus";
-    license = licenses.gpl2;
+    homepage = "https://gitlab.gnome.org/GNOME/pyatspi2";
+    license = licenses.lgpl2Only;
     maintainers = with maintainers; [ jtojnar ];
     platforms = with platforms; unix;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a18977fe4ac..3a8a74599032 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12745,7 +12745,7 @@ self: super: with self; {
 
   pyatome = callPackage ../development/python-modules/pyatome { };
 
-  pyatspi = callPackage ../development/python-modules/pyatspi { };
+  pyatspi = callPackage ../development/python-modules/pyatspi { inherit (pkgs.buildPackages) meson; };
 
   pyatv = callPackage ../development/python-modules/pyatv { };
 
