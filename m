From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/59] octavePackages.nan: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:59 +0000
Message-ID: <508480.patch.5d89cae2cae3@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/5d89cae2cae3c3b2ad39fc7a2aedb2280b02ac60
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/na/nan/package.nix | 27 +++++++++++++++++++
 .../octave-modules/nan/default.nix            | 27 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/na/nan/package.nix
 delete mode 100644 pkgs/development/octave-modules/nan/default.nix

diff --git a/pkgs/development/octave-modules/by-name/na/nan/package.nix b/pkgs/development/octave-modules/by-name/na/nan/package.nix
new file mode 100644
index 000000000000..a1d7cb2257b8
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/na/nan/package.nix
@@ -0,0 +1,27 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  blas,
+}:
+
+buildOctavePackage rec {
+  pname = "nan";
+  version = "3.7.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-d9J6BfNFeM5LtMqth0boSPd9giYU42KBnxrsUCmKK1s=";
+  };
+
+  buildInputs = [
+    blas
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/nan/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Statistics and machine learning toolbox for data with and w/o missing values";
+  };
+}
diff --git a/pkgs/development/octave-modules/nan/default.nix b/pkgs/development/octave-modules/nan/default.nix
deleted file mode 100644
index a1d7cb2257b8..000000000000
--- a/pkgs/development/octave-modules/nan/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  blas,
-}:
-
-buildOctavePackage rec {
-  pname = "nan";
-  version = "3.7.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-d9J6BfNFeM5LtMqth0boSPd9giYU42KBnxrsUCmKK1s=";
-  };
-
-  buildInputs = [
-    blas
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/nan/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Statistics and machine learning toolbox for data with and w/o missing values";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 4e57e357451b..beee645e23d0 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      nan = callPackage ../development/octave-modules/nan { };
-
       ncarray = callPackage ../development/octave-modules/ncarray { };
 
       netcdf = callPackage ../development/octave-modules/netcdf {
