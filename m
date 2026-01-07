From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal_capi: improve pkg-config integration
Date: Wed, 07 Jan 2026 13:11:39 +0000
Message-ID: <477738.patch.25b7e2baa4df@nixpkgs.nixlore.dev>
In-Reply-To: <477738@nixpkgs.nixlore.dev>
References: <477738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477738/commits/25b7e2baa4df8ec8de18b2803eb0c42e332516a6
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal_capi/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/temporal_capi/package.nix b/pkgs/by-name/te/temporal_capi/package.nix
index 7b7c7c4bc96d..1913a182cad9 100644
--- a/pkgs/by-name/te/temporal_capi/package.nix
+++ b/pkgs/by-name/te/temporal_capi/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   nix-update-script,
   testers,
+  validatePkgConfig,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--features"
     "zoneinfo64,compiled_data"
   ];
+  nativeBuildInputs = [ validatePkgConfig ];
 
   installPhase = ''
     runHook preInstall
@@ -84,7 +86,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "temporal_capi" ];
     };
     updateScript = nix-update-script { };
   };
@@ -98,5 +99,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [ aduh95 ];
+    pkgConfigModules = [ "temporal_capi" ];
   };
 })
