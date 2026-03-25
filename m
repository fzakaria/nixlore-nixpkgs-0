From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.vectcl: fix for GCC 15
Date: Wed, 25 Mar 2026 17:26:39 +0000
Message-ID: <503444.patch.8e5ab3a065c0@nixpkgs.nixlore.dev>
In-Reply-To: <503444@nixpkgs.nixlore.dev>
References: <503444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503444/commits/8e5ab3a065c02a0cb8beca0aeb73c58d3ce0ebba
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
index 1c9aabb4db58..9c4bdf2143d6 100644
--- a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
@@ -15,9 +15,7 @@ mkTclDerivation rec {
     hash = "sha256-nPs16Jy6KMEdupWJNhgYqosuW5Dlpb/dxxTrLpRbYf0=";
   };
 
-  makeFlags = [
-    "CFLAGS=-Wno-implicit-function-declaration"
-  ];
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -std=gnu17";
 
   meta = {
     homepage = "https://auriocus.github.io/VecTcl/";
