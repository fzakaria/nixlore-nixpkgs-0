From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/59] octavePackages.geometry: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:45 +0000
Message-ID: <508480.patch.a5f0c215782c@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/a5f0c215782cf1c42ecf55c738b6b7440f7cce4d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ge/geometry/package.nix           | 35 +++++++++++++++++++
 .../octave-modules/geometry/default.nix       | 35 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ge/geometry/package.nix
 delete mode 100644 pkgs/development/octave-modules/geometry/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ge/geometry/package.nix b/pkgs/development/octave-modules/by-name/ge/geometry/package.nix
new file mode 100644
index 000000000000..52bd17427422
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ge/geometry/package.nix
@@ -0,0 +1,35 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  matgeom,
+  gsl,
+}:
+
+buildOctavePackage rec {
+  pname = "geometry";
+  version = "4.1.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-28FliEXJfS1mh8FJCmG0PTWZE9M0IOR1tlnzNfejQ2A=";
+  };
+
+  requiredOctavePackages = [
+    matgeom
+  ];
+
+  buildInputs = [
+    gsl
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/geometry/";
+    license = with lib.licenses; [
+      gpl3Plus
+      boost
+    ];
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Library for extending MatGeom functionality";
+  };
+}
diff --git a/pkgs/development/octave-modules/geometry/default.nix b/pkgs/development/octave-modules/geometry/default.nix
deleted file mode 100644
index 52bd17427422..000000000000
--- a/pkgs/development/octave-modules/geometry/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  matgeom,
-  gsl,
-}:
-
-buildOctavePackage rec {
-  pname = "geometry";
-  version = "4.1.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-28FliEXJfS1mh8FJCmG0PTWZE9M0IOR1tlnzNfejQ2A=";
-  };
-
-  requiredOctavePackages = [
-    matgeom
-  ];
-
-  buildInputs = [
-    gsl
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/geometry/";
-    license = with lib.licenses; [
-      gpl3Plus
-      boost
-    ];
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Library for extending MatGeom functionality";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index eaf33840b906..55b3e3c57593 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      geometry = callPackage ../development/octave-modules/geometry { };
-
       gsl = callPackage ../development/octave-modules/gsl {
         inherit (pkgs) gsl;
       };
