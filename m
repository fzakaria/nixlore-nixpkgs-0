From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monkeys-audio: enable on Darwin & Windows
Date: Thu, 26 Mar 2026 08:14:19 +0000
Message-ID: <503667.patch.717bdea1e7ae@nixpkgs.nixlore.dev>
In-Reply-To: <503667@nixpkgs.nixlore.dev>
References: <503667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503667/commits/717bdea1e7aea1268f71ff1858c759d54e0ca61f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monkeys-audio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
index 8637254456cc..857bc634479a 100644
--- a/pkgs/by-name/mo/monkeys-audio/package.nix
+++ b/pkgs/by-name/mo/monkeys-audio/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "APE codec and decompressor";
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ windows ++ darwin;
     mainProgram = "mac";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ doronbehar ];
