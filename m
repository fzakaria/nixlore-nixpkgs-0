From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statix: fix update script
Date: Fri, 08 May 2026 04:34:00 +0000
Message-ID: <517912.patch.dbad388b6b8b@nixpkgs.nixlore.dev>
In-Reply-To: <517912@nixpkgs.nixlore.dev>
References: <517912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517912/commits/dbad388b6b8b89cd6ab849192fb3aa02f4bb7fa9
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index fbacbcc72b92..509d4c3480d5 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = lib.optional withJson "json";
 
   passthru.updateScript = nix-update-script {
-    version = "branch";
+    extraArgs = [ "--version=branch" ];
   };
 
   meta = {
