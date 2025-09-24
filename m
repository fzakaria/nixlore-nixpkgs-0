From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openorbitaloptimizer: 0.1.0 -> 0.2.0
Date: Wed, 24 Sep 2025 12:15:00 +0000
Message-ID: <445777.patch.aa44fc1b08f7@nixpkgs.nixlore.dev>
In-Reply-To: <445777@nixpkgs.nixlore.dev>
References: <445777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445777/commits/aa44fc1b08f78fe21b38db1adcd28b976161b9e7
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openorbitaloptimizer/package.nix       | 38 +++++++++----------
 1 file changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/op/openorbitaloptimizer/package.nix b/pkgs/by-name/op/openorbitaloptimizer/package.nix
index a99733eb02e9..21fd126ec5ea 100644
--- a/pkgs/by-name/op/openorbitaloptimizer/package.nix
+++ b/pkgs/by-name/op/openorbitaloptimizer/package.nix
@@ -2,50 +2,46 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gfortran,
   cmake,
   pkg-config,
   armadillo,
-  blas,
-  lapack,
+  libxc,
+  integratorxx,
+  nlohmann_json,
 }:
 
 stdenv.mkDerivation rec {
-  pname = "OpenOrbitalOptimizer";
-  version = "0.1.0";
+  pname = "openorbitaloptimizer";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
-    owner = "susilethola";
+    owner = "susilehtola";
     repo = "openorbitaloptimizer";
-    rev = "v${version}";
-    hash = "sha256-otIs2Y79KoEL4ut8YQe7Y27LpmpId8h/X8B6GIg8l+E=";
+    tag = "v${version}";
+    hash = "sha256-naZwe56c1wsng4L/Q1waPiACeEiEAMhvzr5XMwC1uoY=";
   };
 
   nativeBuildInputs = [
     pkg-config
     cmake
-    gfortran
   ];
 
   buildInputs = [
     armadillo
-    blas
-    lapack
+    libxc
   ];
 
-  outputs = [
-    "out"
-    "dev"
+  checkInputs = [
+    integratorxx
+    nlohmann_json
   ];
+  doCheck = true;
 
-  # Uses a hacky python setup run by cmake, which is hard to get running
-  doCheck = false;
-
-  meta = with lib; {
+  meta = {
     description = "Common orbital optimisation algorithms for quantum chemistry";
-    license = [ licenses.mpl20 ];
+    license = [ lib.licenses.mpl20 ];
     homepage = "https://github.com/susilehtola/OpenOrbitalOptimizer";
-    platforms = platforms.linux;
-    maintainers = [ maintainers.sheepforce ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sheepforce ];
   };
 }
