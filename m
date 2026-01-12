From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.eigen:_0.3.3_=E2=86=92_0.4.0?=
Date: Mon, 12 Jan 2026 15:12:59 +0000
Message-ID: <479384.patch.b048f84a5fb8@nixpkgs.nixlore.dev>
In-Reply-To: <479384@nixpkgs.nixlore.dev>
References: <479384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479384/commits/b048f84a5fb8d74e7b75bd288c6340ad6fc4406d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark as broken on darwin
---
 .../ocaml-modules/eigen/default.nix           | 19 ++++++++-----------
 pkgs/top-level/ocaml-packages.nix             |  4 +++-
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eigen/default.nix b/pkgs/development/ocaml-modules/eigen/default.nix
index b861f555fca2..d8375b4695c2 100644
--- a/pkgs/development/ocaml-modules/eigen/default.nix
+++ b/pkgs/development/ocaml-modules/eigen/default.nix
@@ -7,30 +7,27 @@
   dune-configurator,
 }:
 
-buildDunePackage rec {
+(buildDunePackage.override { inherit stdenv; }) (finalAttrs: {
   pname = "eigen";
-  version = "0.3.3";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "owlbarn";
-    repo = pname;
-    tag = version;
-    hash = "sha256-8V4DQ+b2rzy58NTenK1BsJEJiJKYV6hIp2fJWqczHRY=";
+    repo = "eigen";
+    tag = finalAttrs.version;
+    hash = "sha256-bi+7T9qXByVPIy86lBMiJ2LTKCoNesrKZPa3VEDyINA=";
   };
 
-  minimalOCamlVersion = "4.02";
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
-
   propagatedBuildInputs = [ ctypes ];
 
   buildInputs = [ dune-configurator ];
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/owlbarn/eigen";
     description = "Minimal/incomplete Ocaml interface to Eigen3, mostly for Owl";
     platforms = lib.platforms.x86_64;
     maintainers = with lib.maintainers; [ bcdarwin ];
     license = lib.licenses.mit;
+    broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 51dfcd2c9b09..a7c8c05c7b76 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -521,7 +521,9 @@ let
 
         easy-format = callPackage ../development/ocaml-modules/easy-format { };
 
-        eigen = callPackage ../development/ocaml-modules/eigen { };
+        eigen = callPackage ../development/ocaml-modules/eigen {
+          stdenv = pkgs.gcc14Stdenv;
+        };
 
         eio = callPackage ../development/ocaml-modules/eio { };
         eio_linux = callPackage ../development/ocaml-modules/eio/linux.nix { };
