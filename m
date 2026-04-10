From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/59] octavePackages.ncarray: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:00 +0000
Message-ID: <508480.patch.8dde687e6986@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/8dde687e6986a77fdb512bb40bcb0e150e7d9d18
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/nc/ncarray/package.nix            | 32 +++++++++++++++++++
 .../octave-modules/ncarray/default.nix        | 32 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/nc/ncarray/package.nix
 delete mode 100644 pkgs/development/octave-modules/ncarray/default.nix

diff --git a/pkgs/development/octave-modules/by-name/nc/ncarray/package.nix b/pkgs/development/octave-modules/by-name/nc/ncarray/package.nix
new file mode 100644
index 000000000000..6cb892bf0bc5
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/nc/ncarray/package.nix
@@ -0,0 +1,32 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  netcdf,
+  statistics,
+}:
+
+buildOctavePackage rec {
+  pname = "ncarray";
+  version = "1.0.6";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-W6L2Esm7AdzntT7cimKylbeKYcZWKhHim96N5dM/qoE=";
+  };
+
+  buildInputs = [
+    netcdf
+  ];
+
+  requiredOctavePackages = [
+    statistics
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/ncarray/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Access a single or a collection of NetCDF files as a multi-dimensional array";
+  };
+}
diff --git a/pkgs/development/octave-modules/ncarray/default.nix b/pkgs/development/octave-modules/ncarray/default.nix
deleted file mode 100644
index 6cb892bf0bc5..000000000000
--- a/pkgs/development/octave-modules/ncarray/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  netcdf,
-  statistics,
-}:
-
-buildOctavePackage rec {
-  pname = "ncarray";
-  version = "1.0.6";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-W6L2Esm7AdzntT7cimKylbeKYcZWKhHim96N5dM/qoE=";
-  };
-
-  buildInputs = [
-    netcdf
-  ];
-
-  requiredOctavePackages = [
-    statistics
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/ncarray/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Access a single or a collection of NetCDF files as a multi-dimensional array";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index beee645e23d0..6570f43b5306 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      ncarray = callPackage ../development/octave-modules/ncarray { };
-
       netcdf = callPackage ../development/octave-modules/netcdf {
         inherit (pkgs) netcdf;
       };
