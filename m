From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvoro: drop
Date: Sat, 11 Oct 2025 16:59:21 +0000
Message-ID: <451056.patch.4b86bd8064d5@nixpkgs.nixlore.dev>
In-Reply-To: <451056@nixpkgs.nixlore.dev>
References: <451056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451056/commits/4b86bd8064d50e6479cc4890b7fb4134b25b4db9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../python-modules/pyvoro/default.nix         | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyvoro/default.nix

diff --git a/pkgs/development/python-modules/pyvoro/default.nix b/pkgs/development/python-modules/pyvoro/default.nix
deleted file mode 100644
index 403f61571b46..000000000000
--- a/pkgs/development/python-modules/pyvoro/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  version = "1.3.2";
-  format = "setuptools";
-  pname = "pyvoro";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f31c047f6e4fc5f66eb0ab43afd046ba82ce247e18071141791364c4998716fc";
-  };
-
-  # No tests in package
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/joe-jordan/pyvoro";
-    description = "2D and 3D Voronoi tessellations: a python entry point for the voro++ library";
-    license = licenses.mit;
-    maintainers = [ ];
-
-    # Cython generated code is vendored directly and no longer compatible with
-    # newer versions of the CPython C API.
-    #
-    # Upstream explicitly removed the Cython source files from the source
-    # distribution, making it impossible for us to force-compile them:
-    # https://github.com/joe-jordan/pyvoro/commit/922bba6db32d44c2e1825228627a25aa891f9bc1
-    #
-    # No upstream activity since 2014.
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0521f9bc947b..8b86eb6f6f78 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -706,6 +706,7 @@ mapAliases {
   pyvicare-neo = pyvicare; # Added 2024-11-06
   pyvcf = throw "pyvcf has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2023-05-19
   PyVirtualDisplay = pyvirtualdisplay; # added 2023-02-19
+  pyvoro = throw "pyvoro has been removed because it is unmaintained upstream and has been marked as broken since 2023."; # Added 2025-10-11
   pywick = throw "pywick has been removed, since it is no longer maintained"; # added 2023-07-01
   pyxb = throw "pyxb has been removed, its last release was in 2017 and it has finally been archived in April 2023."; # added 2024-01-05
   pyzufall = throw "pyzufall was removed, because it is no longer maintained"; # added 2024-05-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ffc11747bd0..ade9930b20b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15398,8 +15398,6 @@ self: super: with self; {
 
   pyvolumio = callPackage ../development/python-modules/pyvolumio { };
 
-  pyvoro = callPackage ../development/python-modules/pyvoro { };
-
   pyvows = callPackage ../development/python-modules/pyvows { };
 
   pyw215 = callPackage ../development/python-modules/pyw215 { };
