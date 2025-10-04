From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] superlu: use generic blas vendor on all platforms
Date: Sat, 04 Oct 2025 01:26:59 +0000
Message-ID: <448396.patch.04e483ed808f@nixpkgs.nixlore.dev>
In-Reply-To: <448396@nixpkgs.nixlore.dev>
References: <448396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448396/commits/04e483ed808f50815d14afca8c68e6142dca79d5
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlu/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/superlu/package.nix b/pkgs/by-name/su/superlu/package.nix
index a1ea62050191..6b2455c92f37 100644
--- a/pkgs/by-name/su/superlu/package.nix
+++ b/pkgs/by-name/su/superlu/package.nix
@@ -45,11 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
     (lib.cmakeBool "enable_fortran" true)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # prevent cmake from using Accelerate, which causes tests to segfault
     # https://github.com/xiaoyeli/superlu/issues/155
-    "-DBLA_VENDOR=Generic"
+    (lib.cmakeFeature "BLA_VENDOR" "Generic")
   ];
 
   doCheck = true;
