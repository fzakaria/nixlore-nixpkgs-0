From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-bug: fix cross-compilation
Date: Fri, 13 Nov 2026 19:37:01 +0000
Message-ID: <587811.patch.f3d9a272ce55@nixpkgs.nixlore.dev>
In-Reply-To: <587811@nixpkgs.nixlore.dev>
References: <587811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587811/commits/f3d9a272ce55ce8f22fef2277ddead699a655ba7
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-bug/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
index 6488329ca83b..22866b2ff4c0 100644
--- a/pkgs/by-name/gi/git-bug/package.nix
+++ b/pkgs/by-name/gi/git-bug/package.nix
@@ -10,6 +10,7 @@
   pnpmBuildHook,
   fetchPnpmDeps,
   nodejs,
+  buildPackages,
 }:
 let
   pnpm = pnpm_10;
@@ -95,7 +96,11 @@ buildGoModule (finalAttrs: {
   preBuild = ''
     rm -rf webui
     cp -r ${finalAttrs.webui} webui
-    CC="$CC_FOR_BUILD" LD="$CC_FOR_BUILD" GOOS= GOARCH= go generate
+    (
+        export CC="${lib.getExe buildPackages.stdenv.cc}"
+        export LD="${lib.getExe' buildPackages.stdenv.cc "ld"}"
+        GOOS= GOARCH= go generate
+    )
   '';
 
   checkFlags =
