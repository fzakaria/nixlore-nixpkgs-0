From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/48] llvm: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:37 +0000
Message-ID: <573073.patch.388fbbf00a23@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/388fbbf00a2394057f831727a7b1019eabb53131
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 60f90362e3af..c49639723b9c 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -71,13 +71,7 @@ stdenv.mkDerivation (
     # on, taking into account whether checks are enabled or not:
     python =
       if finalAttrs.finalPackage.doCheck && !isDarwinBootstrap then
-        # Note that we _explicitly_ ask for a python interpreter for our host
-        # platform here; the splicing that would ordinarily take care of this for
-        # us does not seem to work once we use `withPackages`.
-        let
-          checkDeps = ps: [ ps.psutil ];
-        in
-        pkgsBuildBuild.targetPackages.python3.withPackages checkDeps
+        python3.withPackages (ps: [ ps.psutil ])
       else
         python3;
   in
