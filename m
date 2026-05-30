From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autodock-vina: move to by-name
Date: Sat, 30 May 2026 18:20:39 +0000
Message-ID: <526063.patch.8510ef7a07be@nixpkgs.nixlore.dev>
In-Reply-To: <526063@nixpkgs.nixlore.dev>
References: <526063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526063/commits/8510ef7a07be3b40f8d47538d55154f9949a0b13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a97d406096d5181c21db3d30f47a0123edf4de3f)
---
 .../chemistry/autodock-vina/default.nix       | 60 -----------------
 .../autodock-vina/python-bindings.nix         | 65 -------------------
 pkgs/by-name/au/autodock-vina/package.nix     | 60 +++++++++++++++++
 .../au/autodock-vina/python-bindings.nix      | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 126 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/applications/science/chemistry/autodock-vina/default.nix
 delete mode 100644 pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
 create mode 100644 pkgs/by-name/au/autodock-vina/package.nix
 create mode 100644 pkgs/by-name/au/autodock-vina/python-bindings.nix

diff --git a/pkgs/applications/science/chemistry/autodock-vina/default.nix b/pkgs/applications/science/chemistry/autodock-vina/default.nix
deleted file mode 100644
index e7f564088ad3..000000000000
--- a/pkgs/applications/science/chemistry/autodock-vina/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost186,
-  glibc,
-}:
-let
-  boost' = boost186.override {
-    enableShared = false;
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "autodock-vina";
-  version = "1.2.7";
-
-  src = fetchFromGitHub {
-    owner = "ccsb-scripps";
-    repo = "autodock-vina";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-AQJl/EUAkdIQJZSN27sbjG7dYbQxeEb8Pd+p2kKRnvA=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/build/${
-    if stdenv.hostPlatform.isDarwin then "mac" else "linux"
-  }/release";
-
-  buildInputs = [
-    boost'
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    glibc.static
-  ];
-
-  makeFlags = [
-    "GPP=${stdenv.cc.targetPrefix}c++"
-    "BASE=${boost'}"
-    "BOOST_INCLUDE=${lib.getDev boost'}/include"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 vina vina_split -t $out/bin/
-
-    runHook postInstall
-  '';
-
-  passthru.boost = boost';
-
-  meta = {
-    description = "One of the fastest and most widely used open-source docking engines";
-    homepage = "https://vina.scripps.edu/";
-    changelog = "https://github.com/ccsb-scripps/AutoDock-Vina/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ natsukium ];
-    platforms = lib.platforms.unix;
-    mainProgram = "vina";
-  };
-})
diff --git a/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix b/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
deleted file mode 100644
index 53fc0a0d6b51..000000000000
--- a/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  autodock-vina,
-  swig,
-  setuptools,
-  numpy,
-}:
-
-let
-  inherit (autodock-vina) boost;
-in
-
-buildPythonPackage {
-  inherit (autodock-vina)
-    pname
-    version
-    src
-    meta
-    ;
-
-  pyproject = true;
-
-  sourceRoot = "${autodock-vina.src.name}/build/python";
-
-  postPatch = ''
-    # wildcards are not allowed
-    # https://github.com/ccsb-scripps/AutoDock-Vina/issues/176
-    substituteInPlace setup.py \
-      --replace "python_requires='>=3.5.*'" "python_requires='>=3.5'"
-
-    # setupPyBuildFlags are not applied with `pyproject = true`
-    substituteInPlace setup.py \
-      --replace "= locate_boost()" "= '${lib.getDev boost}/include', '${boost}/lib'"
-
-    # this line attempts to delete the source code
-    substituteInPlace setup.py \
-      --replace "shutil.rmtree('src')" "..."
-
-    # np.int is deprecated
-    # https://github.com/ccsb-scripps/AutoDock-Vina/pull/167 and so on
-    substituteInPlace vina/vina.py \
-      --replace "np.int" "int"
-  '';
-
-  nativeBuildInputs = [
-    setuptools
-    swig
-  ];
-
-  buildInputs = [
-    boost
-  ];
-
-  propagatedBuildInputs = [
-    numpy
-  ];
-
-  # upstream has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "vina"
-  ];
-}
diff --git a/pkgs/by-name/au/autodock-vina/package.nix b/pkgs/by-name/au/autodock-vina/package.nix
new file mode 100644
index 000000000000..e7f564088ad3
--- /dev/null
+++ b/pkgs/by-name/au/autodock-vina/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost186,
+  glibc,
+}:
+let
+  boost' = boost186.override {
+    enableShared = false;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "autodock-vina";
+  version = "1.2.7";
+
+  src = fetchFromGitHub {
+    owner = "ccsb-scripps";
+    repo = "autodock-vina";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AQJl/EUAkdIQJZSN27sbjG7dYbQxeEb8Pd+p2kKRnvA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/build/${
+    if stdenv.hostPlatform.isDarwin then "mac" else "linux"
+  }/release";
+
+  buildInputs = [
+    boost'
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glibc.static
+  ];
+
+  makeFlags = [
+    "GPP=${stdenv.cc.targetPrefix}c++"
+    "BASE=${boost'}"
+    "BOOST_INCLUDE=${lib.getDev boost'}/include"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 vina vina_split -t $out/bin/
+
+    runHook postInstall
+  '';
+
+  passthru.boost = boost';
+
+  meta = {
+    description = "One of the fastest and most widely used open-source docking engines";
+    homepage = "https://vina.scripps.edu/";
+    changelog = "https://github.com/ccsb-scripps/AutoDock-Vina/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ natsukium ];
+    platforms = lib.platforms.unix;
+    mainProgram = "vina";
+  };
+})
diff --git a/pkgs/by-name/au/autodock-vina/python-bindings.nix b/pkgs/by-name/au/autodock-vina/python-bindings.nix
new file mode 100644
index 000000000000..53fc0a0d6b51
--- /dev/null
+++ b/pkgs/by-name/au/autodock-vina/python-bindings.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  autodock-vina,
+  swig,
+  setuptools,
+  numpy,
+}:
+
+let
+  inherit (autodock-vina) boost;
+in
+
+buildPythonPackage {
+  inherit (autodock-vina)
+    pname
+    version
+    src
+    meta
+    ;
+
+  pyproject = true;
+
+  sourceRoot = "${autodock-vina.src.name}/build/python";
+
+  postPatch = ''
+    # wildcards are not allowed
+    # https://github.com/ccsb-scripps/AutoDock-Vina/issues/176
+    substituteInPlace setup.py \
+      --replace "python_requires='>=3.5.*'" "python_requires='>=3.5'"
+
+    # setupPyBuildFlags are not applied with `pyproject = true`
+    substituteInPlace setup.py \
+      --replace "= locate_boost()" "= '${lib.getDev boost}/include', '${boost}/lib'"
+
+    # this line attempts to delete the source code
+    substituteInPlace setup.py \
+      --replace "shutil.rmtree('src')" "..."
+
+    # np.int is deprecated
+    # https://github.com/ccsb-scripps/AutoDock-Vina/pull/167 and so on
+    substituteInPlace vina/vina.py \
+      --replace "np.int" "int"
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+    swig
+  ];
+
+  buildInputs = [
+    boost
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "vina"
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c79d5a2ad648..1da7e2d4cfb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10977,8 +10977,6 @@ with pkgs;
     scalapack = scalapack-ilp64;
   };
 
-  autodock-vina = callPackage ../applications/science/chemistry/autodock-vina { };
-
   pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
 
   quantum-espresso = callPackage ../applications/science/chemistry/quantum-espresso {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c809ee72aed..d8233e9101ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21100,7 +21100,7 @@ self: super: with self; {
 
   vilfo-api-client = callPackage ../development/python-modules/vilfo-api-client { };
 
-  vina = callPackage ../applications/science/chemistry/autodock-vina/python-bindings.nix { };
+  vina = callPackage ../by-name/au/autodock-vina/python-bindings.nix { };
 
   vincenty = callPackage ../development/python-modules/vincenty { };
 
