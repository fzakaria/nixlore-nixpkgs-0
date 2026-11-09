From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] sdl2-compat: add cmakeConfigModules/hasCmakeConfigModules
Date: Mon, 09 Nov 2026 16:53:23 +0000
Message-ID: <585575.patch.7ed069a00f52@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/7ed069a00f525e21d5e085e69ba4b64745b1796a
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl2-compat/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index 702bae7be199..9685a643e7dd 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -88,7 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
 
       inherit
         sdl12-compat
@@ -129,5 +134,9 @@ stdenv.mkDerivation (finalAttrs: {
       "sdl2-compat"
       "sdl2"
     ];
+    cmakeConfigModules = [
+      "SDL2"
+      "sdl2"
+    ];
   };
 })
