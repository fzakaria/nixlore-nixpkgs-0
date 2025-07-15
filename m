From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] catppuccinifier-cli: use finalAttrs pattern
Date: Tue, 15 Jul 2025 21:38:33 +0000
Message-ID: <425582.patch.c9e816fb3e60@nixpkgs.nixlore.dev>
In-Reply-To: <425582@nixpkgs.nixlore.dev>
References: <425582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425582/commits/c9e816fb3e603841cb0154abee3020c52d5f37f2
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccinifier-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccinifier-cli/package.nix b/pkgs/by-name/ca/catppuccinifier-cli/package.nix
index 17fab7f3c0a2..fd88679c353e 100644
--- a/pkgs/by-name/ca/catppuccinifier-cli/package.nix
+++ b/pkgs/by-name/ca/catppuccinifier-cli/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "catppuccinifier-cli";
   version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "lighttigerXIV";
     repo = "catppuccinifier";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-YlHb8gueKyXB2JJeRJmo8oFLOeYcmthup4n4BkEHNTA=";
   };
 
-  sourceRoot = "${src.name}/src/catppuccinifier-cli";
+  sourceRoot = "${finalAttrs.src.name}/src/catppuccinifier-cli";
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-mIzRK4rqD8ON8LqkG3QhOseZLM5+Rr1Rhj1uuu+KRMI=";
@@ -31,4 +31,4 @@ rustPlatform.buildRustPackage rec {
     ];
     platforms = with lib.platforms; linux ++ windows;
   };
-}
+})
