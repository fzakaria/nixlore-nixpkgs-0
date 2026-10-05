From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lunasvg: use meta.cmakeConfigModules
Date: Mon, 05 Oct 2026 16:28:40 +0000
Message-ID: <570565.patch.c94550187620@nixpkgs.nixlore.dev>
In-Reply-To: <570565@nixpkgs.nixlore.dev>
References: <570565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570565/commits/c9455018762005142c64f9add84a28dba93cdf82
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/lu/lunasvg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lunasvg/package.nix b/pkgs/by-name/lu/lunasvg/package.nix
index 2997beecf06c..8ec0a56359a0 100644
--- a/pkgs/by-name/lu/lunasvg/package.nix
+++ b/pkgs/by-name/lu/lunasvg/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
       buildInputs = [ plutovg ];
-      moduleNames = [ "lunasvg" ];
       versionCheck = true;
     };
   };
@@ -56,5 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.eymeric ];
     platforms = lib.platforms.all;
     pkgConfigModules = [ "lunasvg" ];
+    cmakeConfigModules = [ "lunasvg" ];
   };
 })
