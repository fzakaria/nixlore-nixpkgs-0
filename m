From: "charps" <bailey@charps.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python dedalus: fixed beginner mistakes
Date: Thu, 10 Dec 2026 07:28:18 +0000
Message-ID: <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
In-Reply-To: <600199@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199/commits/f4727d7ddfbe098108c1984cd47509ad9f8edde2
X-GitHub-Login: Bailey-Moir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit does not fix the buildInputs yet.
---
 .../python-modules/dedalus/default.nix        | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
index fafab92c3b2b..036440d9ea36 100644
--- a/pkgs/development/python-modules/dedalus/default.nix
+++ b/pkgs/development/python-modules/dedalus/default.nix
@@ -13,11 +13,11 @@
   wheel,
 
   # Runtime deps
+  docopt,
   h5py,
-  scipy,
   matplotlib,
   numexpr,
-  docopt,
+  scipy,
   xarray,
 
   # Build- & runtime deps
@@ -32,18 +32,17 @@
 }:
 
 let
-  version = "3.0.5";
   fftw' = fftw.override { enableMpi = true; };
 in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "dedalus";
-  inherit version;
+  version = "3.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DedalusProject";
     repo = "dedalus";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/XooCYiA2NdPS9Djzwe4SymPnZNNpfYoGHKxd68kSmc=";
   };
 
@@ -67,6 +66,7 @@ buildPythonPackage {
     setuptools
     wheel
   ];
+
   dependencies = [
     docopt
     # NOTE: Supposed to use h5py with parallel HDF5 (MPI), but nixpkgs' h5py uses serial HDF (no MPI), so distributed/multi-process file output may not work.
@@ -80,6 +80,7 @@ buildPythonPackage {
   ];
 
   doCheck = true;
+
   pythonRemoveDeps = [
     "py"
     "pytest"
@@ -87,12 +88,14 @@ buildPythonPackage {
     "pytest-cov"
     "pytest-xdist"
   ];
+
   nativeCheckInputs = [
     pytest
     pytest-benchmark
     pytest-cov
     pytest-xdist
   ];
+
   checkPhase = ''
     runHook preCheck
     mkdir -p "$TMPDIR/dedalus-tests" && cd "$TMPDIR/dedalus-tests"
@@ -106,8 +109,9 @@ buildPythonPackage {
     description = "A flexible framework for solving PDEs with modern spectral methods";
     longDescription = "Dedalus is a flexible framework for solving partial differential equations using modern spectral methods. The code is open-source and developed by a team of researchers studying astrophysical, geophysical, and biological fluid dynamics.";
     homepage = "https://dedalus-project.github.io/";
-    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/v${version}";
+    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/DedalusProject/dedalus";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ charps ];
   };
-}
+})
