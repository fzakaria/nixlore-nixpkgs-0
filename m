From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openrct2: add `verifyAssets` argument for disabling asset version checks
Date: Wed, 03 Jun 2026 01:16:18 +0000
Message-ID: <527361.patch.66b8bf79bd97@nixpkgs.nixlore.dev>
In-Reply-To: <527361@nixpkgs.nixlore.dev>
References: <527361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527361/commits/66b8bf79bd973f2024299b6113f2cf01806bf961
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 0d783b61fa38..793a766a5e48 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -35,6 +35,7 @@
   zstd,
 
   withDiscordRpc ? false,
+  verifyAssets ? true,
   # Paths to RCT1 and RCT2 installs can be specified to have them added as a wrapped argument
   rct1Path ? null,
   rct2Path ? null,
@@ -135,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure =
     # Verify that the correct version of each third party repository is used.
-    (
+    lib.optionalString verifyAssets (
       lib.concatStringsSep "\n" (
         lib.mapAttrsToList (assetName: asset: ''
           grep -qF '"${asset.url}"' assets.json \
