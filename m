From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: doesn't depend on psutil
Date: Wed, 09 Dec 2026 18:42:59 +0000
Message-ID: <599967.patch.539a506144cb@nixpkgs.nixlore.dev>
In-Reply-To: <599967@nixpkgs.nixlore.dev>
References: <599967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599967/commits/539a506144cb4f7c85a06aab8ff2c15263ab7abc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 1ee5a25137fd..10676c18fd42 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (
         # platform here; the splicing that would ordinarily take care of this for
         # us does not seem to work once we use `withPackages`.
         let
-          checkDeps = ps: [ ps.psutil ];
+          checkDeps = ps: [ ];
         in
         pkgsBuildBuild.targetPackages.python3.withPackages checkDeps
       else
