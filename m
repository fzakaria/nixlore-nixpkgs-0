From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/59] octavePackages.ocl: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:02 +0000
Message-ID: <508480.patch.1ff09589b176@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/1ff09589b1763e1089159af5476baf8d9e11253a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/oc/ocl/package.nix | 27 +++++++++++++++++++
 .../octave-modules/ocl/default.nix            | 27 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/oc/ocl/package.nix
 delete mode 100644 pkgs/development/octave-modules/ocl/default.nix

diff --git a/pkgs/development/octave-modules/by-name/oc/ocl/package.nix b/pkgs/development/octave-modules/by-name/oc/ocl/package.nix
new file mode 100644
index 000000000000..ae616ed23879
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/oc/ocl/package.nix
@@ -0,0 +1,27 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "ocl";
+  version = "1.2.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-ymahtzdCX4D3rBMThUmhWOY238yckP0bmNE0xFhK0No=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/ocl/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Use OpenCL for parallelization";
+    longDescription = ''
+      Package using OpenCL for parallelization, mostly suitable to
+      Single-Instruction-Multiple-Data (SIMD) computations, selectively
+      using available OpenCL hardware and drivers.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/ocl/default.nix b/pkgs/development/octave-modules/ocl/default.nix
deleted file mode 100644
index ae616ed23879..000000000000
--- a/pkgs/development/octave-modules/ocl/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "ocl";
-  version = "1.2.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ymahtzdCX4D3rBMThUmhWOY238yckP0bmNE0xFhK0No=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/ocl/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Use OpenCL for parallelization";
-    longDescription = ''
-      Package using OpenCL for parallelization, mostly suitable to
-      Single-Instruction-Multiple-Data (SIMD) computations, selectively
-      using available OpenCL hardware and drivers.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index b4366ebc2fdb..643c65ff6a45 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      ocl = callPackage ../development/octave-modules/ocl { };
-
       octclip = callPackage ../development/octave-modules/octclip { };
 
       octproj = callPackage ../development/octave-modules/octproj { };
