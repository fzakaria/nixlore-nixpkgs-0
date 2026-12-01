From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl3: add cmakeConfigModules/hasCmakeConfigModules
Date: Tue, 01 Dec 2026 11:28:09 +0000
Message-ID: <596066.patch.5adee648ddc5@nixpkgs.nixlore.dev>
In-Reply-To: <596066@nixpkgs.nixlore.dev>
References: <596066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596066/commits/5adee648ddc52873ca6b828284b5bb37436f2480
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 8c51d6daf940..40f211adbaa4 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -256,6 +256,9 @@ stdenv.mkDerivation (finalAttrs: {
           package = finalAttrs.finalPackage;
           versionCheck = true;
         };
+        cmake-config = testers.hasCmakeConfigModules {
+          package = finalAttrs.finalPackage;
+        };
         inherit (finalAttrs.passthru) debug-text-example;
       }
       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
@@ -281,5 +284,6 @@ stdenv.mkDerivation (finalAttrs: {
     teams = [ lib.teams.sdl ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     pkgConfigModules = [ "sdl3" ];
+    cmakeConfigModules = [ "SDL3" ];
   };
 })
