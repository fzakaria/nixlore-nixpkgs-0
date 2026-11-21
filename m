From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statix: 0.5.8-unstable-2026-07-17 -> 0.6.0-unstable-2026-11-20
Date: Sat, 21 Nov 2026 12:42:33 +0000
Message-ID: <591269.patch.cd74f464e708@nixpkgs.nixlore.dev>
In-Reply-To: <591269@nixpkgs.nixlore.dev>
References: <591269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591269/commits/cd74f464e708246f5abaf64fec4b76c5d56330ac
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statix/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index 8ffa7224ce8f..c0a91ffa0c13 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -2,25 +2,25 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  withJson ? true,
+  gitMinimal,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "statix";
-  version = "0.5.8-unstable-2026-07-17";
+  version = "0.6.0-unstable-2026-11-20";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "molybdenumsoftware";
     repo = "statix";
-    rev = "52530001bdbc8e94aae0d406a929c7ad7f09d9d1";
-    hash = "sha256-5GBxiBDnhGJUCWc4Fc6YgODcJkUepV8dP/tY+lSrC5I=";
+    rev = "c31c2cb294a60de6eeb6ef6e15c814b0960b06cd";
+    hash = "sha256-Hy9iwiAPmIbuCOY6CwgOPIeFpyQGw35ky3IMF79UqEU=";
   };
 
-  cargoHash = "sha256-E3/G8kVHFexNebkDXtDR5rucGRfmpUw6/At1/DDgBdQ=";
+  cargoHash = "sha256-VkxBhBv0GtRZ3YMctYBQ3194+HXukfdRv9bEqdvsFz8=";
 
-  buildFeatures = lib.optional withJson "json";
+  nativeCheckInputs = [ gitMinimal ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
