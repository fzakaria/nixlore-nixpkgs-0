From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/59] octavePackages.optiminterp: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:07 +0000
Message-ID: <508480.patch.44e3ff927e5c@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/44e3ff927e5c059c0dd87e379ac09ae604348bac
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/optiminterp/package.nix        | 32 +++++++++++++++++++
 .../octave-modules/optiminterp/default.nix    | 32 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/op/optiminterp/package.nix
 delete mode 100644 pkgs/development/octave-modules/optiminterp/default.nix

diff --git a/pkgs/development/octave-modules/by-name/op/optiminterp/package.nix b/pkgs/development/octave-modules/by-name/op/optiminterp/package.nix
new file mode 100644
index 000000000000..67a4ee93544a
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/op/optiminterp/package.nix
@@ -0,0 +1,32 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  gfortran,
+}:
+
+buildOctavePackage rec {
+  pname = "optiminterp";
+  version = "0.3.7";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-ubh/iOZlWTOYsTA6hJfPOituNBKTn2LbBnx+tmmSEug=";
+  };
+
+  nativeBuildInputs = [
+    gfortran
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/optiminterp/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Optimal interpolation toolbox for octave";
+    longDescription = ''
+      An optimal interpolation toolbox for octave. This package provides
+      functions to perform a n-dimensional optimal interpolations of
+      arbitrarily distributed data points.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/optiminterp/default.nix b/pkgs/development/octave-modules/optiminterp/default.nix
deleted file mode 100644
index 67a4ee93544a..000000000000
--- a/pkgs/development/octave-modules/optiminterp/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  gfortran,
-}:
-
-buildOctavePackage rec {
-  pname = "optiminterp";
-  version = "0.3.7";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ubh/iOZlWTOYsTA6hJfPOituNBKTn2LbBnx+tmmSEug=";
-  };
-
-  nativeBuildInputs = [
-    gfortran
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/optiminterp/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Optimal interpolation toolbox for octave";
-    longDescription = ''
-      An optimal interpolation toolbox for octave. This package provides
-      functions to perform a n-dimensional optimal interpolations of
-      arbitrarily distributed data points.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 9b85bd13047b..10dc27089f4a 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      optiminterp = callPackage ../development/octave-modules/optiminterp { };
-
       quaternion = callPackage ../development/octave-modules/quaternion { };
 
       queueing = callPackage ../development/octave-modules/queueing { };
