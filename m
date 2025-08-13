From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] scs: 3.2.7 -> 3.2.8
Date: Wed, 13 Aug 2025 19:28:10 +0000
Message-ID: <433462.patch.c0081b124718@nixpkgs.nixlore.dev>
In-Reply-To: <433462@nixpkgs.nixlore.dev>
References: <433462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433462/commits/c0081b1247183f6c91ffda0e1058bc667c2864fb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cvxgrp/scs/compare/3.2.7...3.2.8

Changelog: https://github.com/cvxgrp/scs/releases/tag/3.2.8
---
 pkgs/by-name/sc/scs/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sc/scs/package.nix b/pkgs/by-name/sc/scs/package.nix
index d35c737408bb..418f8f15d833 100644
--- a/pkgs/by-name/sc/scs/package.nix
+++ b/pkgs/by-name/sc/scs/package.nix
@@ -11,22 +11,22 @@
 
 assert (!blas.isILP64) && (!lapack.isILP64);
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scs";
-  version = "3.2.7";
+  version = "3.2.8";
 
   src = fetchFromGitHub {
     owner = "cvxgrp";
     repo = "scs";
-    tag = version;
-    hash = "sha256-Y28LrYUuDaXPO8sce1pJIfG3A03rw7BumVgxCIKRn+U=";
+    tag = finalAttrs.version;
+    hash = "sha256-BPVuihxLUuBbavKVhgdo1MdzkkDq2Nm/EYiAY/jwiqU=";
   };
 
   # Actually link and add libgfortran to the rpath
   postPatch = ''
     substituteInPlace scs.mk \
-      --replace "#-lgfortran" "-lgfortran" \
-      --replace "gcc" "cc"
+      --replace-fail "# -lgfortran" "-lgfortran" \
+      --replace-fail "gcc" "cc"
   '';
 
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
@@ -62,9 +62,9 @@ stdenv.mkDerivation rec {
       Numerical optimization package for solving large-scale convex cone problems
     '';
     homepage = "https://github.com/cvxgrp/scs";
-    changelog = "https://github.com/cvxgrp/scs/releases/tag/${version}";
+    changelog = "https://github.com/cvxgrp/scs/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ bhipple ];
   };
-}
+})
