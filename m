From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/59] octavePackages.mapping: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:54 +0000
Message-ID: <508480.patch.6ee24848fc03@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/6ee24848fc03840701899a025ddd92d175a3ba9c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ma/mapping/package.nix            | 34 +++++++++++++++++++
 .../octave-modules/mapping/default.nix        | 34 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ma/mapping/package.nix
 delete mode 100644 pkgs/development/octave-modules/mapping/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ma/mapping/package.nix b/pkgs/development/octave-modules/by-name/ma/mapping/package.nix
new file mode 100644
index 000000000000..5f130b9995b7
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ma/mapping/package.nix
@@ -0,0 +1,34 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  io, # >= 2.2.7
+  geometry, # >= 4.0.0
+  gdal,
+}:
+
+buildOctavePackage rec {
+  pname = "mapping";
+  version = "1.4.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-IYiyRjnHCHhAFy5gR/dcuKWY11gSCubggQzmMAqGmhs=";
+  };
+
+  propagatedBuildInputs = [
+    gdal
+  ];
+
+  requiredOctavePackages = [
+    io
+    geometry
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/mapping/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Simple mapping and GIS .shp .dxf and raster file functions";
+  };
+}
diff --git a/pkgs/development/octave-modules/mapping/default.nix b/pkgs/development/octave-modules/mapping/default.nix
deleted file mode 100644
index 5f130b9995b7..000000000000
--- a/pkgs/development/octave-modules/mapping/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  io, # >= 2.2.7
-  geometry, # >= 4.0.0
-  gdal,
-}:
-
-buildOctavePackage rec {
-  pname = "mapping";
-  version = "1.4.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-IYiyRjnHCHhAFy5gR/dcuKWY11gSCubggQzmMAqGmhs=";
-  };
-
-  propagatedBuildInputs = [
-    gdal
-  ];
-
-  requiredOctavePackages = [
-    io
-    geometry
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/mapping/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Simple mapping and GIS .shp .dxf and raster file functions";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 877744dab099..b2c850cdd73b 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      mapping = callPackage ../development/octave-modules/mapping { };
-
       matgeom = callPackage ../development/octave-modules/matgeom { };
 
       miscellaneous = callPackage ../development/octave-modules/miscellaneous { };
