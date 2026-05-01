From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] venator: fix build
Date: Fri, 01 May 2026 18:08:29 +0000
Message-ID: <515556.patch.0184ab34585a@nixpkgs.nixlore.dev>
In-Reply-To: <515556@nixpkgs.nixlore.dev>
References: <515556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515556/commits/0184ab34585a2ca99d5041675eb30e4e7dd23c90
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably wasn’t caught because, once `cargoHash` was generated,
`venator.cargoDeps.vendorStaging` would have needed to be rebuilt to
catch the failure.

Moving `Cargo.lock` in `postPatch` is ineffective because `postPatch` is
not passed to `fetchCargoVendor`. Removing `cargoRoot` is the simpler
solution.
---
 pkgs/by-name/ve/venator/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ve/venator/package.nix b/pkgs/by-name/ve/venator/package.nix
index 389d3ac376a2..cac196dd2815 100644
--- a/pkgs/by-name/ve/venator/package.nix
+++ b/pkgs/by-name/ve/venator/package.nix
@@ -26,7 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-qjSB/XAxB/VbO4m9Gg/XP9332WaSm/d/ejSTrHRchHg=";
   };
 
-  cargoRoot = "venator-app";
   buildAndTestSubdir = "venator-app";
   # NOTE: don't put npmRoot here because it will break the build with "Found
   # version mismatched Tauri packages".
@@ -35,7 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     cp ${finalAttrs.src}/venator-app/package.json .
     cp ${finalAttrs.src}/venator-app/package-lock.json .
-    cp ${finalAttrs.src}/Cargo.lock venator-app/
   '';
 
   cargoHash = "sha256-OLtWDJuK9fXbpjUfidLP2nKdD49cWmqWI92bhV29054=";
