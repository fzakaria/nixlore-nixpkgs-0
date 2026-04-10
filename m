From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/59] octavePackages.divand: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:35 +0000
Message-ID: <508480.patch.f606a81bf758@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/f606a81bf758d585ddd8ec9992b9a84d5e4ad484
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/di/divand/package.nix             | 22 +++++++++++++++++++
 .../octave-modules/divand/default.nix         | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/di/divand/package.nix
 delete mode 100644 pkgs/development/octave-modules/divand/default.nix

diff --git a/pkgs/development/octave-modules/by-name/di/divand/package.nix b/pkgs/development/octave-modules/by-name/di/divand/package.nix
new file mode 100644
index 000000000000..7c7f18fdc7ba
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/di/divand/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "divand";
+  version = "1.1.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "0nmaz5j37dflz7p4a4lmwzkh7g1gghdh7ccvkbyy0fpgv9lr1amg";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/divand/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Performs an n-dimensional variational analysis (interpolation) of arbitrarily located observations";
+  };
+}
diff --git a/pkgs/development/octave-modules/divand/default.nix b/pkgs/development/octave-modules/divand/default.nix
deleted file mode 100644
index 7c7f18fdc7ba..000000000000
--- a/pkgs/development/octave-modules/divand/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "divand";
-  version = "1.1.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "0nmaz5j37dflz7p4a4lmwzkh7g1gghdh7ccvkbyy0fpgv9lr1amg";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/divand/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Performs an n-dimensional variational analysis (interpolation) of arbitrarily located observations";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 5b51f0e26995..6ac14d79fb08 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      divand = callPackage ../development/octave-modules/divand { };
-
       doctest = callPackage ../development/octave-modules/doctest { };
 
       econometrics = callPackage ../development/octave-modules/econometrics { };
