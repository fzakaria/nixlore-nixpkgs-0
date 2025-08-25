From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Package.python-sat: unbreak darwin
Date: Mon, 25 Aug 2025 11:35:09 +0000
Message-ID: <436751.patch.2679dd50205d@nixpkgs.nixlore.dev>
In-Reply-To: <436751@nixpkgs.nixlore.dev>
References: <436751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436751/commits/2679dd50205dcb639c4bebea0d3571ebd255ca0c
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sat/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index e4e451d1855d..a64ab34d2cd1 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -18,10 +18,13 @@ buildPythonPackage rec {
     hash = "sha256-fKZcdEVuqpv8jWnK8Cr1UJ7szJqXivK6x3YPYHH5ccI=";
   };
 
-  # Build SAT solver backends in parallel
+  # Build SAT solver backends in parallel and fix hard-coded g++ reference for
+  # darwin, where stdenv uses clang
   postPatch = ''
     substituteInPlace solvers/prepare.py \
       --replace-fail "&& make &&" "&& make -j$NIX_BUILD_CORES &&"
+    substituteInPlace solvers/patches/glucose421.patch \
+      --replace-fail "+CXX      := g++" "+CXX      := c++"
   '';
 
   propagatedBuildInputs = [
@@ -43,6 +46,5 @@ buildPythonPackage rec {
       maintainers.chrjabs
     ];
     platforms = lib.platforms.all;
-    badPlatforms = lib.platforms.darwin ++ [ "i686-linux" ];
   };
 }
