From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/59] octavePackages.msh: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:57 +0000
Message-ID: <508480.patch.340504c7b54a@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/340504c7b54a7fe261a4c620e2ec1fe3c0cff627
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/by-name/ms/msh/package.nix | 62 +++++++++++++++++++
 .../octave-modules/msh/default.nix            | 61 ------------------
 pkgs/top-level/octave-packages.nix            |  5 --
 3 files changed, 62 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ms/msh/package.nix
 delete mode 100644 pkgs/development/octave-modules/msh/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ms/msh/package.nix b/pkgs/development/octave-modules/by-name/ms/msh/package.nix
new file mode 100644
index 000000000000..b17e4505f6b3
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ms/msh/package.nix
@@ -0,0 +1,62 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  # Octave Dependencies
+  splines,
+  # Other Dependencies
+  gmsh,
+  gawk,
+  pkg-config,
+  # PLACEHOLDER until ravenjoad gets dolfin packaged.
+  dolfin ? null,
+  autoconf,
+  automake,
+}:
+
+buildOctavePackage rec {
+  pname = "msh";
+  version = "1.0.12";
+
+  src = fetchFromGitHub {
+    owner = "carlodefalco";
+    repo = "msh";
+    rev = "v${version}";
+    sha256 = "sha256-UnMrIruzm3ARoTgUlMMxfjTOMZw/znZUQJmj3VEOw8I=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+    dolfin
+  ];
+
+  buildInputs = [
+    dolfin
+  ];
+
+  propagatedBuildInputs = [
+    gmsh
+    gawk
+    dolfin
+  ];
+
+  requiredOctavePackages = [
+    splines
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/msh/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Create and manage triangular and tetrahedral meshes for Finite Element or Finite Volume PDE solvers";
+    longDescription = ''
+      Create and manage triangular and tetrahedral meshes for Finite Element or
+      Finite Volume PDE solvers. Use a mesh data structure compatible with
+      PDEtool. Rely on gmsh for unstructured mesh generation.
+    '';
+    # Not technically broken, but missing some functionality.
+    # dolfin needs to be its own stand-alone library for the last tests to pass.
+  };
+}
diff --git a/pkgs/development/octave-modules/msh/default.nix b/pkgs/development/octave-modules/msh/default.nix
deleted file mode 100644
index 88efc656a5fc..000000000000
--- a/pkgs/development/octave-modules/msh/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  # Octave Dependencies
-  splines,
-  # Other Dependencies
-  gmsh,
-  gawk,
-  pkg-config,
-  dolfin,
-  autoconf,
-  automake,
-}:
-
-buildOctavePackage rec {
-  pname = "msh";
-  version = "1.0.12";
-
-  src = fetchFromGitHub {
-    owner = "carlodefalco";
-    repo = "msh";
-    rev = "v${version}";
-    sha256 = "sha256-UnMrIruzm3ARoTgUlMMxfjTOMZw/znZUQJmj3VEOw8I=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-    dolfin
-  ];
-
-  buildInputs = [
-    dolfin
-  ];
-
-  propagatedBuildInputs = [
-    gmsh
-    gawk
-    dolfin
-  ];
-
-  requiredOctavePackages = [
-    splines
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/msh/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Create and manage triangular and tetrahedral meshes for Finite Element or Finite Volume PDE solvers";
-    longDescription = ''
-      Create and manage triangular and tetrahedral meshes for Finite Element or
-      Finite Volume PDE solvers. Use a mesh data structure compatible with
-      PDEtool. Rely on gmsh for unstructured mesh generation.
-    '';
-    # Not technically broken, but missing some functionality.
-    # dolfin needs to be its own stand-alone library for the last tests to pass.
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index f0b3ee4dd866..6f4513f83cf3 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,11 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      msh = callPackage ../development/octave-modules/msh {
-        # PLACEHOLDER until ravenjoad gets dolfin packaged.
-        dolfin = null;
-      };
-
       mvn = callPackage ../development/octave-modules/mvn { };
 
       nan = callPackage ../development/octave-modules/nan { };
