From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suitesparsePackages: init at 7.12.2
Date: Sun, 01 Feb 2026 23:20:22 +0000
Message-ID: <486083.patch.616b7af91e03@nixpkgs.nixlore.dev>
In-Reply-To: <486083@nixpkgs.nixlore.dev>
References: <486083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486083/commits/616b7af91e0347b1d23d4b366cd9958ee5269885
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suitesparse/by-name/amd.nix   |  19 ++++
 pkgs/by-name/su/suitesparse/by-name/btf.nix   |  19 ++++
 pkgs/by-name/su/suitesparse/by-name/camd.nix  |  19 ++++
 .../su/suitesparse/by-name/ccolamd.nix        |  19 ++++
 .../su/suitesparse/by-name/cholmod.nix        |  49 ++++++++
 .../by-name/su/suitesparse/by-name/colamd.nix |  19 ++++
 .../su/suitesparse/by-name/cxsparse.nix       |  19 ++++
 .../su/suitesparse/by-name/graphblas.nix      |  32 ++++++
 pkgs/by-name/su/suitesparse/by-name/klu.nix   |  29 +++++
 .../su/suitesparse/by-name/lagraph.nix        |  27 +++++
 pkgs/by-name/su/suitesparse/by-name/ldl.nix   |  19 ++++
 .../su/suitesparse/by-name/mongoose.nix       |  29 +++++
 pkgs/by-name/su/suitesparse/by-name/paru.nix  |  40 +++++++
 pkgs/by-name/su/suitesparse/by-name/rbio.nix  |  19 ++++
 pkgs/by-name/su/suitesparse/by-name/spex.nix  |  35 ++++++
 pkgs/by-name/su/suitesparse/by-name/spqr.nix  |  36 ++++++
 .../by-name/suitesparse-config.nix            |  32 ++++++
 .../su/suitesparse/by-name/umfpack.nix        |  38 +++++++
 pkgs/by-name/su/suitesparse/default.nix       |  30 +++++
 .../suitesparse/mk-suitesparse-derivation.nix | 107 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 21 files changed, 640 insertions(+)
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/amd.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/btf.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/camd.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/ccolamd.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/cholmod.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/colamd.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/cxsparse.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/graphblas.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/klu.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/lagraph.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/ldl.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/mongoose.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/paru.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/rbio.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/spex.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/spqr.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/suitesparse-config.nix
 create mode 100644 pkgs/by-name/su/suitesparse/by-name/umfpack.nix
 create mode 100644 pkgs/by-name/su/suitesparse/default.nix
 create mode 100644 pkgs/by-name/su/suitesparse/mk-suitesparse-derivation.nix

diff --git a/pkgs/by-name/su/suitesparse/by-name/amd.nix b/pkgs/by-name/su/suitesparse/by-name/amd.nix
new file mode 100644
index 000000000000..126e47fc5f10
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/amd.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "amd";
+  moduleName = "AMD";
+  version = "3.3.4";
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "Set of routines for permuting sparse matrices prior to factorization";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/btf.nix b/pkgs/by-name/su/suitesparse/by-name/btf.nix
new file mode 100644
index 000000000000..15459edee14c
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/btf.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "btf";
+  moduleName = "BTF";
+  version = "2.3.3";
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "Software package for permuting a matrix into block upper triangular form";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/camd.nix b/pkgs/by-name/su/suitesparse/by-name/camd.nix
new file mode 100644
index 000000000000..a729e34d6b0a
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/camd.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "camd";
+  moduleName = "CAMD";
+  version = "3.3.5";
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "Set of routines for permuting sparse matrices prior to factorization";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/ccolamd.nix b/pkgs/by-name/su/suitesparse/by-name/ccolamd.nix
new file mode 100644
index 000000000000..146985d7fdf4
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/ccolamd.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "ccolamd";
+  moduleName = "CCOLAMD";
+  version = "3.3.5";
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "Constrained column approximate minimum degree ordering";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/cholmod.nix b/pkgs/by-name/su/suitesparse/by-name/cholmod.nix
new file mode 100644
index 000000000000..f4c9433f0dba
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/cholmod.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  amd,
+  colamd,
+  camd,
+  ccolamd,
+  blas,
+  lapack,
+  llvmPackages,
+  suitesparse-config,
+}:
+assert (blas.isILP64 == lapack.isILP64);
+
+mkDerivation {
+  pname = "cholmod";
+  moduleName = "CHOLMOD";
+  version = "5.3.4";
+
+  buildInputs = [
+    blas
+    lapack
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
+  propagatedBuildInputs = [
+    amd
+    colamd
+    camd
+    ccolamd
+    suitesparse-config
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
+    (lib.cmakeFeature "BLA_VENDOR" "Generic")
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Sparse CHOLesky MODification package";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/colamd.nix b/pkgs/by-name/su/suitesparse/by-name/colamd.nix
new file mode 100644
index 000000000000..7f41afd97e03
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/colamd.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "colamd";
+  moduleName = "COLAMD";
+  version = "3.3.5";
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "Column approximate minimum degree ordering";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/cxsparse.nix b/pkgs/by-name/su/suitesparse/by-name/cxsparse.nix
new file mode 100644
index 000000000000..89f0a98f696a
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/cxsparse.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "cxsparse";
+  moduleName = "CXSparse";
+  version = "4.4.2";
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "Concise eXtended Sparse Matrix Package";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/graphblas.nix b/pkgs/by-name/su/suitesparse/by-name/graphblas.nix
new file mode 100644
index 000000000000..49fb26930acf
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/graphblas.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  llvmPackages,
+  writableTmpDirAsHomeHook,
+}:
+
+mkDerivation {
+  pname = "graphblas";
+  version = "10.2.0";
+  moduleName = "GraphBLAS";
+
+  nativeBuildInputs = [
+    # Needs to create directories as part of the build for the JIT
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "GRAPHBLAS_USE_JIT" true)
+  ];
+
+  meta = {
+    description = "Graph algorithms in the language of linear algebra";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/klu.nix b/pkgs/by-name/su/suitesparse/by-name/klu.nix
new file mode 100644
index 000000000000..92bfd701f87d
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/klu.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  mkDerivation,
+  amd,
+  colamd,
+  btf,
+  cholmod,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "klu";
+  moduleName = "KLU";
+  version = "2.3.6";
+
+  propagatedBuildInputs = [
+    amd
+    btf
+    colamd
+    cholmod
+    suitesparse-config
+  ];
+
+  meta = {
+    description = "Set of routines for solving sparse linear systems of equations";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/lagraph.nix b/pkgs/by-name/su/suitesparse/by-name/lagraph.nix
new file mode 100644
index 000000000000..34c70e34b5aa
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/lagraph.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  graphblas,
+  llvmPackages,
+}:
+
+mkDerivation {
+  pname = "lagraph";
+  moduleName = "LAGraph";
+  version = "1.2.1";
+
+  buildInputs = lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
+  propagatedBuildInputs = [
+    graphblas
+  ];
+
+  meta = {
+    description = "Library plus a test harness for collecting algorithms that use GraphBLAS";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/ldl.nix b/pkgs/by-name/su/suitesparse/by-name/ldl.nix
new file mode 100644
index 000000000000..ec7d33488b6a
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/ldl.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "ldl";
+  moduleName = "LDL";
+  version = "3.3.3";
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "Sparse LDL' factorization and solve package";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/mongoose.nix b/pkgs/by-name/su/suitesparse/by-name/mongoose.nix
new file mode 100644
index 000000000000..d1f40a2a0863
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/mongoose.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "mongoose";
+  moduleName = "Mongoose";
+  version = "3.3.6";
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "Graph Coarsening and Partitioning Library";
+    mainProgram = "suitesparse_mongoose";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      qbisi
+      wegank
+    ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/paru.nix b/pkgs/by-name/su/suitesparse/by-name/paru.nix
new file mode 100644
index 000000000000..36245ce45146
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/paru.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  cholmod,
+  umfpack,
+  blas,
+  llvmPackages,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "paru";
+  moduleName = "ParU";
+  version = "1.1.0";
+
+  buildInputs = [
+    blas
+  ]
+  ++ lib.optional stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
+  propagatedBuildInputs = [
+    cholmod
+    umfpack
+    suitesparse-config
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
+    (lib.cmakeFeature "BLA_VENDOR" "Generic")
+  ];
+
+  meta = {
+    description = "Parallel multifrontal LU factorization algorithms";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/rbio.nix b/pkgs/by-name/su/suitesparse/by-name/rbio.nix
new file mode 100644
index 000000000000..f9a0da882616
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/rbio.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "rbio";
+  moduleName = "RBio";
+  version = "4.3.5";
+
+  propagatedBuildInputs = [ suitesparse-config ];
+
+  meta = {
+    description = "MATLAB Toolbox for reading/writing sparse matrices in Rutherford/Boeing format";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/spex.nix b/pkgs/by-name/su/suitesparse/by-name/spex.nix
new file mode 100644
index 000000000000..195253f6ff46
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/spex.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  llvmPackages,
+  amd,
+  colamd,
+  gmp,
+  mpfr,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "spex";
+  moduleName = "SPEX";
+  version = "3.2.4";
+
+  buildInputs = lib.optional stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
+  propagatedBuildInputs = [
+    amd
+    colamd
+    gmp
+    mpfr
+    suitesparse-config
+  ];
+
+  meta = {
+    description = "Software package for SParse EXact algebra";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/spqr.nix b/pkgs/by-name/su/suitesparse/by-name/spqr.nix
new file mode 100644
index 000000000000..2e60d75c0d61
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/spqr.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  mkDerivation,
+  cholmod,
+  blas,
+  lapack,
+  suitesparse-config,
+}:
+assert (blas.isILP64 == lapack.isILP64);
+
+mkDerivation {
+  pname = "spqr";
+  moduleName = "SPQR";
+  version = "4.3.6";
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  propagatedBuildInputs = [
+    cholmod
+    suitesparse-config
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
+    (lib.cmakeFeature "BLA_VENDOR" "Generic")
+  ];
+
+  meta = {
+    description = "Multithreaded, multifrontal, rank-revealing sparse QR factorization method";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/suitesparse-config.nix b/pkgs/by-name/su/suitesparse/by-name/suitesparse-config.nix
new file mode 100644
index 000000000000..db4da9b45715
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/suitesparse-config.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  blas,
+  llvmPackages,
+}:
+
+mkDerivation {
+  pname = "config";
+  moduleName = "SuiteSparse_config";
+  version = "7.12.1";
+
+  buildInputs = [
+    blas
+  ];
+
+  propagatedBuildInputs = lib.optionals stdenv.cc.isClang [
+    llvmPackages.openmp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
+    (lib.cmakeFeature "BLA_VENDOR" "Generic")
+  ];
+
+  meta = {
+    description = "Library with common functions and configuration for most suitesparse packages";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/by-name/umfpack.nix b/pkgs/by-name/su/suitesparse/by-name/umfpack.nix
new file mode 100644
index 000000000000..64e783410d22
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/by-name/umfpack.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  amd,
+  cholmod,
+  blas,
+  suitesparse-config,
+}:
+
+mkDerivation {
+  pname = "umfpack";
+  moduleName = "UMFPACK";
+  version = "6.3.7";
+
+  buildInputs = [
+    amd
+    cholmod
+    blas
+  ];
+
+  propagatedBuildInputs = [
+    suitesparse-config
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
+    (lib.cmakeFeature "BLA_VENDOR" "Generic")
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Sparse CHOLesky MODification package";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/by-name/su/suitesparse/default.nix b/pkgs/by-name/su/suitesparse/default.nix
new file mode 100644
index 000000000000..2dcaf5fe2c39
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  config,
+  newScope,
+  fetchFromGitHub,
+  cudaPackages,
+}:
+let
+  suitesparseVersion = "7.12.2";
+in
+lib.makeScope newScope (
+  self:
+  lib.packagesFromDirectoryRecursive {
+    inherit (self) callPackage;
+    directory = ./by-name;
+  }
+  // {
+    enableCuda = config.cudaSupport;
+    stdenv = if self.enableCuda then cudaPackages.backendStdenv else stdenv;
+    mkDerivation = self.callPackage ./mk-suitesparse-derivation.nix {
+      suitesparseSource = fetchFromGitHub {
+        owner = "DrTimothyAldenDavis";
+        repo = "SuiteSparse";
+        tag = "v${suitesparseVersion}";
+        hash = "sha256-reR23aBs3rdNdDYpjuN6XbAmrBZ1euFsKreBdPI//gI=";
+      };
+    };
+  }
+)
diff --git a/pkgs/by-name/su/suitesparse/mk-suitesparse-derivation.nix b/pkgs/by-name/su/suitesparse/mk-suitesparse-derivation.nix
new file mode 100644
index 000000000000..ff1292b1d9d5
--- /dev/null
+++ b/pkgs/by-name/su/suitesparse/mk-suitesparse-derivation.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  suitesparseSource,
+  cmake,
+  fixDarwinDylibNames,
+  testers,
+  enableCuda,
+  addDriverRunpath,
+  cudaPackages,
+}:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
+    "moduleName"
+  ];
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      moduleName,
+      cmakeDir ? "../${moduleName}",
+      src ? suitesparseSource,
+      outputs ? [
+        "out"
+        "dev"
+      ],
+      nativeBuildInputs ? [ ],
+      buildInputs ? [ ],
+      cmakeFlags ? [ ],
+      passthru ? { },
+      meta ? { },
+      ...
+    }@attrs:
+    {
+      pname = "suitesparse-${pname}";
+      inherit src outputs cmakeDir;
+
+      nativeBuildInputs = [
+        cmake
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        fixDarwinDylibNames
+      ]
+      ++ lib.optionals enableCuda [
+        addDriverRunpath
+        cudaPackages.cuda_nvcc
+      ]
+      ++ nativeBuildInputs;
+
+      buildInputs =
+        lib.optionals enableCuda [
+          cudaPackages.cuda_cudart
+          cudaPackages.cuda_nvrtc
+          cudaPackages.libcublas
+        ]
+        ++ buildInputs;
+
+      cmakeFlags = [
+        (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
+        (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+        (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+        (lib.cmakeBool "SUITESPARSE_DEMOS" false)
+        (lib.cmakeBool "SUITESPARSE_USE_STRICT" true)
+        (lib.cmakeBool "SUITESPARSE_USE_FORTRAN" false)
+        (lib.cmakeBool "SUITESPARSE_USE_CUDA" enableCuda)
+      ]
+      ++ lib.optionals enableCuda [
+        (lib.cmakeFeature "SUITESPARSE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+      ]
+      ++ cmakeFlags;
+
+      # Follow Spack's practice of enabling backwards compatiblity by creating symlinks to headers
+      # found in the nested include/suitesparse directory at the root of include:
+      # https://github.com/spack/spack-packages/blob/9a7f32a93e4096ca0747ac19a10f77f9d2762786/repos/spack_repo/builtin/packages/suite_sparse/package.py#L324-L332
+      postInstall = ''
+        nixLog "creating symlinks in ''${!outputDev:?}/include for backwards compat"
+        pushd "''${!outputDev:?}/include" >/dev/null
+        ln -svrf suitesparse/* .
+        popd >/dev/null
+      '';
+
+      passthru = {
+        tests = {
+          cmake-config = testers.hasCmakeConfigModules {
+            inherit (finalAttrs) version;
+            package = finalAttrs.finalPackage;
+            moduleNames = [ moduleName ];
+            versionCheck = true;
+          };
+          pkg-config = testers.hasPkgConfigModules {
+            inherit (finalAttrs) version;
+            moduleNames = [ moduleName ];
+            package = finalAttrs.finalPackage;
+            versionCheck = true;
+          };
+        };
+      }
+      // passthru;
+
+      meta = {
+        homepage = "https://github.com/DrTimothyAldenDavis/SuiteSparse/tree/dev/${moduleName}";
+        platforms = with lib.platforms; unix;
+      }
+      // meta;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d9e5f3d717f..d6b47a8ee14c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10478,6 +10478,10 @@ with pkgs;
     lapack = lapack-ilp64;
   };
 
+  suitesparsePackages = recurseIntoAttrs (
+    callPackage ../by-name/su/suitesparse/default.nix { }
+  );
+
   trilinos-mpi = trilinos.override { withMPI = true; };
 
   wolfram-for-jupyter-kernel = callPackage ../applications/editors/jupyter-kernels/wolfram { };
