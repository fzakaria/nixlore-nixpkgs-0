From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/59] octavePackages.statistics: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:14 +0000
Message-ID: <508480.patch.58ab05d906be@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/58ab05d906be16d48376d37ac7fee0c6e6a64157
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/st/statistics/package.nix         | 48 +++++++++++++++++++
 .../octave-modules/statistics/default.nix     | 48 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/st/statistics/package.nix
 delete mode 100644 pkgs/development/octave-modules/statistics/default.nix

diff --git a/pkgs/development/octave-modules/by-name/st/statistics/package.nix b/pkgs/development/octave-modules/by-name/st/statistics/package.nix
new file mode 100644
index 000000000000..e29b26e52230
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/st/statistics/package.nix
@@ -0,0 +1,48 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  io,
+  datatypes,
+  mesa,
+  gnuplot,
+  makeFontsConf,
+  writableTmpDirAsHomeHook,
+}:
+
+buildOctavePackage rec {
+  pname = "statistics";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "statistics";
+    tag = "release-${version}";
+    hash = "sha256-1u/uXrbRNT14TbW89J8noCnwShD/B/Wz0cpurmsTzTU=";
+  };
+
+  requiredOctavePackages = [
+    io
+    datatypes
+  ];
+
+  nativeOctavePkgTestInputs = [
+    mesa
+    gnuplot
+    writableTmpDirAsHomeHook
+  ];
+
+  octavePkgTestEnv.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://packages.octave.org/statistics";
+    license = with lib.licenses; [
+      gpl3Plus
+      publicDomain
+    ];
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Statistics package for GNU Octave";
+  };
+}
diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
deleted file mode 100644
index e29b26e52230..000000000000
--- a/pkgs/development/octave-modules/statistics/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  io,
-  datatypes,
-  mesa,
-  gnuplot,
-  makeFontsConf,
-  writableTmpDirAsHomeHook,
-}:
-
-buildOctavePackage rec {
-  pname = "statistics";
-  version = "1.8.3";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "statistics";
-    tag = "release-${version}";
-    hash = "sha256-1u/uXrbRNT14TbW89J8noCnwShD/B/Wz0cpurmsTzTU=";
-  };
-
-  requiredOctavePackages = [
-    io
-    datatypes
-  ];
-
-  nativeOctavePkgTestInputs = [
-    mesa
-    gnuplot
-    writableTmpDirAsHomeHook
-  ];
-
-  octavePkgTestEnv.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://packages.octave.org/statistics";
-    license = with lib.licenses; [
-      gpl3Plus
-      publicDomain
-    ];
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Statistics package for GNU Octave";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index ca4fede5952b..b75aabfe7786 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      statistics = callPackage ../development/octave-modules/statistics { };
-
       strings = callPackage ../development/octave-modules/strings { };
 
       struct = callPackage ../development/octave-modules/struct { };
