From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onetbb: fix static build
Date: Sat, 06 Dec 2025 22:36:29 +0000
Message-ID: <468552.patch.9caed4ef0a3f@nixpkgs.nixlore.dev>
In-Reply-To: <468552@nixpkgs.nixlore.dev>
References: <468552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468552/commits/9caed4ef0a3f3760f19126e59cb1544b0aba3b46
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsStatic.onetbb`

the library itself respects cmake's BUILD_SHARED_LIBS=off, however its
test cases do not and hence fail to link. therefore, restrict tests to
non-static builds.
---
 pkgs/by-name/on/onetbb/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index f820dc7a80ac..e13d3a1bdb51 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     hwloc
   ];
 
-  doCheck = true;
+  doCheck = !stdenv.hostPlatform.isStatic;
 
   dontUseNinjaCheck = true;
 
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "TBB_DISABLE_HWLOC_AUTOMATIC_SEARCH" false)
+    (lib.cmakeBool "TBB_TEST" finalAttrs.finalPackage.doCheck)
   ];
 
   env = {
