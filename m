From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] obitools3: move to by-name
Date: Thu, 21 Aug 2025 16:51:48 +0000
Message-ID: <435614.patch.42f42f268541@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/42f42f268541c37f9a8e26c991cb4a4b81552d47
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/obitools/obitools3.nix    | 47 -------------------
 pkgs/by-name/ob/obitools3/package.nix         | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/obitools/obitools3.nix
 create mode 100644 pkgs/by-name/ob/obitools3/package.nix

diff --git a/pkgs/applications/science/biology/obitools/obitools3.nix b/pkgs/applications/science/biology/obitools/obitools3.nix
deleted file mode 100644
index 501b7f9c6750..000000000000
--- a/pkgs/applications/science/biology/obitools/obitools3.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  python3Packages,
-  cmake,
-  python3,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "obitools3";
-  version = "3.0.1b11";
-  format = "setuptools";
-
-  src = fetchurl {
-    url = "https://git.metabarcoding.org/obitools/${pname}/repository/v${version}/archive.tar.gz";
-    sha256 = "1x7a0nrr9agg1pfgq8i1j8r1p6c0jpyxsv196ylix1dd2iivmas1";
-  };
-
-  nativeBuildInputs = [
-    python3Packages.cython
-    cmake
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
-    substituteInPlace setup.py \
-    --replace "'-msse2'," ""
-  '';
-
-  preBuild = ''
-    substituteInPlace src/CMakeLists.txt --replace \$'{PYTHONLIB}' "$out/${python3.sitePackages}";
-    export NIX_CFLAGS_COMPILE="-L $out/${python3.sitePackages} $NIX_CFLAGS_COMPILE"
-  '';
-
-  dontConfigure = true;
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Management of analyses and data in DNA metabarcoding";
-    mainProgram = "obi";
-    homepage = "https://git.metabarcoding.org/obitools/obitools3";
-    license = licenses.cecill20;
-    maintainers = [ maintainers.bzizou ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/ob/obitools3/package.nix b/pkgs/by-name/ob/obitools3/package.nix
new file mode 100644
index 000000000000..501b7f9c6750
--- /dev/null
+++ b/pkgs/by-name/ob/obitools3/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  python3Packages,
+  cmake,
+  python3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "obitools3";
+  version = "3.0.1b11";
+  format = "setuptools";
+
+  src = fetchurl {
+    url = "https://git.metabarcoding.org/obitools/${pname}/repository/v${version}/archive.tar.gz";
+    sha256 = "1x7a0nrr9agg1pfgq8i1j8r1p6c0jpyxsv196ylix1dd2iivmas1";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.cython
+    cmake
+  ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    substituteInPlace setup.py \
+    --replace "'-msse2'," ""
+  '';
+
+  preBuild = ''
+    substituteInPlace src/CMakeLists.txt --replace \$'{PYTHONLIB}' "$out/${python3.sitePackages}";
+    export NIX_CFLAGS_COMPILE="-L $out/${python3.sitePackages} $NIX_CFLAGS_COMPILE"
+  '';
+
+  dontConfigure = true;
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Management of analyses and data in DNA metabarcoding";
+    mainProgram = "obi";
+    homepage = "https://git.metabarcoding.org/obitools/obitools3";
+    license = licenses.cecill20;
+    maintainers = [ maintainers.bzizou ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41f0920c9bb3..d50c4a123674 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14795,8 +14795,6 @@ with pkgs;
     inherit (perlPackages) perl TextFormat;
   };
 
-  obitools3 = callPackage ../applications/science/biology/obitools/obitools3.nix { };
-
   raxml-mpi = raxml.override { useMpi = true; };
 
   trimmomatic = callPackage ../applications/science/biology/trimmomatic {
