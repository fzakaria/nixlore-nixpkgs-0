From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/59] octavePackages.financial: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:39 +0000
Message-ID: <508480.patch.915f7595f2af@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/915f7595f2af34d42d16f9cf319e7255b43cd7ce
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fi/financial/package.nix          | 27 +++++++++++++++++++
 .../octave-modules/financial/default.nix      | 27 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/fi/financial/package.nix
 delete mode 100644 pkgs/development/octave-modules/financial/default.nix

diff --git a/pkgs/development/octave-modules/by-name/fi/financial/package.nix b/pkgs/development/octave-modules/by-name/fi/financial/package.nix
new file mode 100644
index 000000000000..565574ca1d06
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/fi/financial/package.nix
@@ -0,0 +1,27 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  statistics,
+}:
+
+buildOctavePackage rec {
+  pname = "financial";
+  version = "0.5.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-C5BohrTHVMaDrV9GTbp5d0OvXR+szQMjV5hvONFtP7s=";
+  };
+
+  requiredOctavePackages = [
+    statistics
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/financial/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Monte Carlo simulation, options pricing routines, financial manipulation, plotting functions and additional date manipulation tools";
+  };
+}
diff --git a/pkgs/development/octave-modules/financial/default.nix b/pkgs/development/octave-modules/financial/default.nix
deleted file mode 100644
index 565574ca1d06..000000000000
--- a/pkgs/development/octave-modules/financial/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  statistics,
-}:
-
-buildOctavePackage rec {
-  pname = "financial";
-  version = "0.5.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-C5BohrTHVMaDrV9GTbp5d0OvXR+szQMjV5hvONFtP7s=";
-  };
-
-  requiredOctavePackages = [
-    statistics
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/financial/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Monte Carlo simulation, options pricing routines, financial manipulation, plotting functions and additional date manipulation tools";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 891ed953c0e6..147a013ef5bb 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      financial = callPackage ../development/octave-modules/financial { };
-
       fpl = callPackage ../development/octave-modules/fpl { };
 
       fuzzy-logic-toolkit = callPackage ../development/octave-modules/fuzzy-logic-toolkit { };
