From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/59] octavePackages.matgeom: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:55 +0000
Message-ID: <508480.patch.e26b8bfa3c50@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/e26b8bfa3c5043507b8cebc84a3356826e8dadb8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ma/matgeom/package.nix            | 25 +++++++++++++++++++
 .../octave-modules/matgeom/default.nix        | 25 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ma/matgeom/package.nix
 delete mode 100644 pkgs/development/octave-modules/matgeom/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ma/matgeom/package.nix b/pkgs/development/octave-modules/by-name/ma/matgeom/package.nix
new file mode 100644
index 000000000000..fcfc978250ac
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ma/matgeom/package.nix
@@ -0,0 +1,25 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "matgeom";
+  version = "1.2.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-azRPhwMVvydCyojA/rXD2og1tPTL0vii15OveYQF+SA=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/matgeom/";
+    license = with lib.licenses; [
+      bsd2
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Geometry toolbox for 2D/3D geometric computing";
+  };
+}
diff --git a/pkgs/development/octave-modules/matgeom/default.nix b/pkgs/development/octave-modules/matgeom/default.nix
deleted file mode 100644
index fcfc978250ac..000000000000
--- a/pkgs/development/octave-modules/matgeom/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "matgeom";
-  version = "1.2.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-azRPhwMVvydCyojA/rXD2og1tPTL0vii15OveYQF+SA=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/matgeom/";
-    license = with lib.licenses; [
-      bsd2
-      gpl3Plus
-    ];
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Geometry toolbox for 2D/3D geometric computing";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index b2c850cdd73b..5105d7e0d7d7 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      matgeom = callPackage ../development/octave-modules/matgeom { };
-
       miscellaneous = callPackage ../development/octave-modules/miscellaneous { };
 
       msh = callPackage ../development/octave-modules/msh {
