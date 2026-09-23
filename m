From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustfs: 1.0.0-rc.6 -> 1.0.0
Date: Wed, 23 Sep 2026 23:55:14 +0000
Message-ID: <566359.patch.7e5c458681da@nixpkgs.nixlore.dev>
In-Reply-To: <566359@nixpkgs.nixlore.dev>
References: <566359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566359/commits/7e5c458681da8fbd508f6b0d7615aa475b00de20
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfs/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 472d37b709dd..ec46d3c3617f 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -20,7 +20,7 @@ let
 
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.26";
+    version = "0.1.28";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -28,7 +28,7 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-1X7ZcprtVXybV58mdrqbvERNHfs8Y/3klGDPObhUt9o=";
+      hash = "sha256-hrA1BQ4tfLS65oKSBXrEjRv2cr3rkLv6W7FRlXANcHQ=";
     };
 
     pnpmDeps = fetchPnpmDeps {
@@ -57,14 +57,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
-  version = "1.0.0-rc.6";
+  version = "1.0.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = finalAttrs.version;
-    hash = "sha256-+ZcLd6WlT5X48u4LHYQVw+QgaVotpEN4JLKy8N86ejM=";
+    hash = "sha256-8+kzzbM5jv0C9cNoqmOP4do8v1tiYn5sxBJyLxPsaNE=";
   };
 
   postPatch = ''
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -rL ${finalAttrs.console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-0VMunv3UYMEwf6msTSbL/Eo1vRBLfo9zNixPkc0+kcU=";
+  cargoHash = "sha256-cjx2bbs1ny2S6stNbA2W/Bceb2Not2PHS66wbAvjqzs=";
 
   nativeBuildInputs = [
     protobuf
@@ -113,8 +113,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       name = "rustfs-update-script";
       runtimeInputs = [ nix-update ];
       text = ''
-        nix-update rustfs --version=unstable
-        nix-update rustfs.console --version=unstable
+        nix-update rustfs
+        nix-update rustfs.console
       '';
     });
   };
