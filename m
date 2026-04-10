From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/59] octavePackages.control: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:29 +0000
Message-ID: <508480.patch.feb94e758778@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/feb94e758778bc243b5d81a155fd80beed4d77d3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/co/control/package.nix            | 50 +++++++++++++++++++
 .../octave-modules/control/default.nix        | 50 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/co/control/package.nix
 delete mode 100644 pkgs/development/octave-modules/control/default.nix

diff --git a/pkgs/development/octave-modules/by-name/co/control/package.nix b/pkgs/development/octave-modules/by-name/co/control/package.nix
new file mode 100644
index 000000000000..4ba5c2f90799
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/co/control/package.nix
@@ -0,0 +1,50 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  gfortran,
+  lapack,
+  blas,
+  autoreconfHook,
+}:
+
+buildOctavePackage rec {
+  pname = "control";
+  version = "3.6.1";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "pkg-control";
+    tag = "control-${version}";
+    sha256 = "sha256-7beEsdrne50NY4lGCotxGXwwWnMzUR2CKCc20OCjd0g=";
+  };
+
+  # Running autoreconfHook inside the src directory fixes a compile issue about
+  # the config.h header for control missing.
+  # This is supposed to be handled by control's top-level Makefile, but does not
+  # appear to be working. This manually forces it instead.
+  preAutoreconf = ''
+    pushd src
+  '';
+
+  postAutoreconf = ''
+    popd
+  '';
+
+  nativeBuildInputs = [
+    gfortran
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    lapack
+    blas
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/control/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Computer-Aided Control System Design (CACSD) Tools for GNU Octave, based on the proven SLICOT Library";
+  };
+}
diff --git a/pkgs/development/octave-modules/control/default.nix b/pkgs/development/octave-modules/control/default.nix
deleted file mode 100644
index 4ba5c2f90799..000000000000
--- a/pkgs/development/octave-modules/control/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  gfortran,
-  lapack,
-  blas,
-  autoreconfHook,
-}:
-
-buildOctavePackage rec {
-  pname = "control";
-  version = "3.6.1";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "pkg-control";
-    tag = "control-${version}";
-    sha256 = "sha256-7beEsdrne50NY4lGCotxGXwwWnMzUR2CKCc20OCjd0g=";
-  };
-
-  # Running autoreconfHook inside the src directory fixes a compile issue about
-  # the config.h header for control missing.
-  # This is supposed to be handled by control's top-level Makefile, but does not
-  # appear to be working. This manually forces it instead.
-  preAutoreconf = ''
-    pushd src
-  '';
-
-  postAutoreconf = ''
-    popd
-  '';
-
-  nativeBuildInputs = [
-    gfortran
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    lapack
-    blas
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/control/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Computer-Aided Control System Design (CACSD) Tools for GNU Octave, based on the proven SLICOT Library";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index b357fe4c5034..e15cca801450 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      control = callPackage ../development/octave-modules/control { };
-
       data-smoothing = callPackage ../development/octave-modules/data-smoothing { };
 
       database = callPackage ../development/octave-modules/database { };
