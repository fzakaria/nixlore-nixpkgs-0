From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] ceres-solver: move to pkgs/by-name
Date: Mon, 12 Jan 2026 16:31:28 +0000
Message-ID: <479415.patch.1653c4100c05@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/1653c4100c056b19e369437e1377810f13f4ac9f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ce/ceres-solver/package.nix      | 67 +++++++++++++++++++
 .../libraries/ceres-solver/default.nix        | 67 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 67 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/ce/ceres-solver/package.nix
 delete mode 100644 pkgs/development/libraries/ceres-solver/default.nix

diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
new file mode 100644
index 000000000000..e00412b5022a
--- /dev/null
+++ b/pkgs/by-name/ce/ceres-solver/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  blas,
+  cmake,
+  eigen,
+  gflags,
+  glog,
+  suitesparse,
+  metis,
+  runTests ? false,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  withBlas ? true,
+}:
+
+# gflags is required to run tests
+assert runTests -> gflags != null;
+
+stdenv.mkDerivation rec {
+  pname = "ceres-solver";
+  version = "2.1.0";
+
+  src = fetchurl {
+    url = "http://ceres-solver.org/ceres-solver-${version}.tar.gz";
+    sha256 = "sha256-99dO7N4K7XW/xR7EjJHQH+Fqa/FrzhmHpwcyhnAeL8Y=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = lib.optional runTests gflags;
+  propagatedBuildInputs = [
+    eigen
+    glog
+  ]
+  ++ lib.optionals withBlas [
+    blas
+    suitesparse
+    metis
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
+  ];
+
+  # The Basel BUILD file conflicts with the cmake build directory on
+  # case-insensitive filesystems, eg. darwin.
+  preConfigure = ''
+    rm BUILD
+  '';
+
+  doCheck = runTests;
+
+  checkTarget = "test";
+
+  meta = {
+    description = "C++ library for modeling and solving large, complicated optimization problems";
+    license = lib.licenses.bsd3;
+    homepage = "http://ceres-solver.org";
+    maintainers = with lib.maintainers; [ giogadi ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/ceres-solver/default.nix b/pkgs/development/libraries/ceres-solver/default.nix
deleted file mode 100644
index e00412b5022a..000000000000
--- a/pkgs/development/libraries/ceres-solver/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  blas,
-  cmake,
-  eigen,
-  gflags,
-  glog,
-  suitesparse,
-  metis,
-  runTests ? false,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  withBlas ? true,
-}:
-
-# gflags is required to run tests
-assert runTests -> gflags != null;
-
-stdenv.mkDerivation rec {
-  pname = "ceres-solver";
-  version = "2.1.0";
-
-  src = fetchurl {
-    url = "http://ceres-solver.org/ceres-solver-${version}.tar.gz";
-    sha256 = "sha256-99dO7N4K7XW/xR7EjJHQH+Fqa/FrzhmHpwcyhnAeL8Y=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = lib.optional runTests gflags;
-  propagatedBuildInputs = [
-    eigen
-    glog
-  ]
-  ++ lib.optionals withBlas [
-    blas
-    suitesparse
-    metis
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
-  ];
-
-  # The Basel BUILD file conflicts with the cmake build directory on
-  # case-insensitive filesystems, eg. darwin.
-  preConfigure = ''
-    rm BUILD
-  '';
-
-  doCheck = runTests;
-
-  checkTarget = "test";
-
-  meta = {
-    description = "C++ library for modeling and solving large, complicated optimization problems";
-    license = lib.licenses.bsd3;
-    homepage = "http://ceres-solver.org";
-    maintainers = with lib.maintainers; [ giogadi ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f922de41f537..9f527f092abb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1717,10 +1717,6 @@ with pkgs;
       '';
     });
 
-  ceres-solver = callPackage ../development/libraries/ceres-solver {
-    gflags = null; # only required for examples/tests
-  };
-
   cedille = callPackage ../applications/science/logic/cedille {
     inherit (haskellPackages)
       alex
