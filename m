From: "1Step621" <onestep621@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] zenn-cli: add update script
Date: Thu, 23 Jul 2026 18:11:13 +0000
Message-ID: <544946.patch.22e08475d3b5@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/22e08475d3b506b95dec7d5566c84f80f9345397
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenn-cli/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zenn-cli/package.nix b/pkgs/by-name/ze/zenn-cli/package.nix
index 432303a01549..ab1303ba23ec 100644
--- a/pkgs/by-name/ze/zenn-cli/package.nix
+++ b/pkgs/by-name/ze/zenn-cli/package.nix
@@ -8,6 +8,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   testers,
+  nix-update-script,
 }:
 let
   pnpm = pnpm_10;
@@ -72,7 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
