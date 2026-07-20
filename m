From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vigra: use finalAttrs.overrideAttrs without finalPackage
Date: Mon, 20 Jul 2026 17:00:46 +0000
Message-ID: <543907.patch.991f5936d5fe@nixpkgs.nixlore.dev>
In-Reply-To: <543907@nixpkgs.nixlore.dev>
References: <543907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543907/commits/991f5936d5fe048baa7e1b1de529810e63e230fb
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vigra/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
index f5bc2068aa20..9b06562c1485 100644
--- a/pkgs/by-name/vi/vigra/package.nix
+++ b/pkgs/by-name/vi/vigra/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      check = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
+      check = finalAttrs.overrideAttrs (previousAttrs: {
         doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
       });
     };
