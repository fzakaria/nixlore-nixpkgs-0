From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/59] octavePackages.tsa: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:18 +0000
Message-ID: <508480.patch.f08ceba01f8c@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/f08ceba01f8c32cc1239635e0ba14b42d3d6bee5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/ts/tsa/package.nix | 27 +++++++++++++++++++
 .../octave-modules/tsa/default.nix            | 27 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ts/tsa/package.nix
 delete mode 100644 pkgs/development/octave-modules/tsa/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ts/tsa/package.nix b/pkgs/development/octave-modules/by-name/ts/tsa/package.nix
new file mode 100644
index 000000000000..6e260d017dfa
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ts/tsa/package.nix
@@ -0,0 +1,27 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  nan, # > 3.0.0
+}:
+
+buildOctavePackage rec {
+  pname = "tsa";
+  version = "4.6.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "1pbxq77xc7pn0ki6rpijlq9v7inn0hn2adkx1skgwffl7pivrwsl";
+  };
+
+  requiredOctavePackages = [
+    nan
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/tsa/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Stochastic concepts and maximum entropy methods for time series analysis";
+  };
+}
diff --git a/pkgs/development/octave-modules/tsa/default.nix b/pkgs/development/octave-modules/tsa/default.nix
deleted file mode 100644
index 6e260d017dfa..000000000000
--- a/pkgs/development/octave-modules/tsa/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  nan, # > 3.0.0
-}:
-
-buildOctavePackage rec {
-  pname = "tsa";
-  version = "4.6.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "1pbxq77xc7pn0ki6rpijlq9v7inn0hn2adkx1skgwffl7pivrwsl";
-  };
-
-  requiredOctavePackages = [
-    nan
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/tsa/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Stochastic concepts and maximum entropy methods for time series analysis";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index ac5b5b4ae365..615a60953252 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      tsa = callPackage ../development/octave-modules/tsa { };
-
       video = callPackage ../development/octave-modules/video { };
 
       windows = callPackage ../development/octave-modules/windows { };
