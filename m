From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/59] octavePackages.optim: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:06 +0000
Message-ID: <508480.patch.5630147c0083@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/5630147c0083fe73358532d76a85b48d3aed9e92
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/optim/package.nix              | 42 +++++++++++++++++++
 .../octave-modules/optim/default.nix          | 42 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/op/optim/package.nix
 delete mode 100644 pkgs/development/octave-modules/optim/default.nix

diff --git a/pkgs/development/octave-modules/by-name/op/optim/package.nix b/pkgs/development/octave-modules/by-name/op/optim/package.nix
new file mode 100644
index 000000000000..e0f9c98db2d9
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/op/optim/package.nix
@@ -0,0 +1,42 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  struct,
+  statistics,
+  lapack,
+  blas,
+}:
+
+buildOctavePackage rec {
+  pname = "optim";
+  version = "1.6.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-VUqOGLtxla6GH1BZwU8aVXhEJlwa3bW/vzq5iFUkeH4=";
+  };
+
+  buildInputs = [
+    lapack
+    blas
+  ];
+
+  requiredOctavePackages = [
+    struct
+    statistics
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/optim/";
+    license = with lib.licenses; [
+      gpl3Plus
+      publicDomain
+    ];
+    # Modified BSD code seems removed
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Non-linear optimization toolkit";
+    # Hasn't been updated since 2022, and fails to build with octave >= 10.1.0
+    broken = true;
+  };
+}
diff --git a/pkgs/development/octave-modules/optim/default.nix b/pkgs/development/octave-modules/optim/default.nix
deleted file mode 100644
index e0f9c98db2d9..000000000000
--- a/pkgs/development/octave-modules/optim/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  struct,
-  statistics,
-  lapack,
-  blas,
-}:
-
-buildOctavePackage rec {
-  pname = "optim";
-  version = "1.6.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-VUqOGLtxla6GH1BZwU8aVXhEJlwa3bW/vzq5iFUkeH4=";
-  };
-
-  buildInputs = [
-    lapack
-    blas
-  ];
-
-  requiredOctavePackages = [
-    struct
-    statistics
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/optim/";
-    license = with lib.licenses; [
-      gpl3Plus
-      publicDomain
-    ];
-    # Modified BSD code seems removed
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Non-linear optimization toolkit";
-    # Hasn't been updated since 2022, and fails to build with octave >= 10.1.0
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 7d39d2c36846..9b85bd13047b 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      optim = callPackage ../development/octave-modules/optim { };
-
       optiminterp = callPackage ../development/octave-modules/optiminterp { };
 
       quaternion = callPackage ../development/octave-modules/quaternion { };
