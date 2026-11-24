From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apkscope: 0.10.0 -> 0.12.0
Date: Tue, 24 Nov 2026 15:02:09 +0000
Message-ID: <592612.patch.ad5761e98138@nixpkgs.nixlore.dev>
In-Reply-To: <592612@nixpkgs.nixlore.dev>
References: <592612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592612/commits/ad5761e9813825d9b6b97d5a33847b21bfca3e21
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/suffixing/apkscope/releases/tag/v0.12.0
---
 pkgs/by-name/ap/apkscope/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apkscope/package.nix b/pkgs/by-name/ap/apkscope/package.nix
index ff37d51acf0e..02badbfe3947 100644
--- a/pkgs/by-name/ap/apkscope/package.nix
+++ b/pkgs/by-name/ap/apkscope/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "apkscope";
-  version = "0.10.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -15,14 +15,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "suffixing";
     repo = "apkscope";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QdxF7V33eJN8KtsvQhF5C4EAs+ZEuKz6uQIPqkZpqQw=";
+    hash = "sha256-alTpsr3RKXuorum9sulfWzHdE1/rANLQSJX+1BvRzSY=";
   };
 
-  cargoHash = "sha256-DwVcYu02yEvOCIi0c9w4k5eI71rU4W7RkU87SVaIr7A=";
+  cargoHash = "sha256-QAjTD1s6DJ5ASgUtVBJcBc1WdLTn+8n3OZYi5isc62g=";
 
   # The upstream vendor was generated on a non-Linux platform
   buildNoDefaultFeatures = true;
 
+  checkFlags = [
+    # Test tries to extract an .apkm archive
+    "--skip=session::tests::apkm_extract_picks_base_apk"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
