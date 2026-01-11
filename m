From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mlx: inject absolute path to clang++ instead of $CXX
Date: Sun, 11 Jan 2026 13:32:54 +0000
Message-ID: <479031.patch.ff5560b83c33@nixpkgs.nixlore.dev>
In-Reply-To: <479031@nixpkgs.nixlore.dev>
References: <479031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479031/commits/ff5560b83c33107c02887314d21d3a91e16cf834
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 04c857e1cdab..aadd38923660 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   replaceVars,
@@ -56,7 +57,7 @@ let
         --replace-fail "nanobind==2.10.2" "nanobind"
 
       substituteInPlace mlx/backend/cpu/jit_compiler.cpp \
-        --replace-fail "g++" "$CXX"
+        --replace-fail "g++" "${lib.getExe' stdenv.cc "c++"}"
     '';
 
     dontUseCmakeConfigure = true;
