From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcmsolver: ensure gcc15 compatibility
Date: Mon, 12 Jan 2026 14:25:39 +0000
Message-ID: <479365.patch.86af7e07e7fe@nixpkgs.nixlore.dev>
In-Reply-To: <479365@nixpkgs.nixlore.dev>
References: <479365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479365/commits/86af7e07e7fece0343492680d54b8c0ce2deb500
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcmsolver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcmsolver/package.nix b/pkgs/by-name/pc/pcmsolver/package.nix
index 3f6b02e04247..bd55423f77de 100644
--- a/pkgs/by-name/pc/pcmsolver/package.nix
+++ b/pkgs/by-name/pc/pcmsolver/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   ];
 
   # Required for build with gcc-14
-  env.NIX_CFLAGS_COMPILE = "-std=c++14";
+  env.NIX_CFLAGS_COMPILE = "-std=c++14 -Wno-template-body";
 
   cmakeFlags = [
     "-DENABLE_OPENMP=ON"
