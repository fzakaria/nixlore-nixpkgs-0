From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] guglielmo: fix use of rtl-sdr
Date: Thu, 28 Aug 2025 00:43:46 +0000
Message-ID: <437733.patch.d43cbc728d01@nixpkgs.nixlore.dev>
In-Reply-To: <437733@nixpkgs.nixlore.dev>
References: <437733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437733/commits/d43cbc728d014e6dc4310db3f3cf9ba202028897
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guglielmo/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guglielmo/package.nix b/pkgs/by-name/gu/guglielmo/package.nix
index b16b3393064a..7cfb6eb426fa 100644
--- a/pkgs/by-name/gu/guglielmo/package.nix
+++ b/pkgs/by-name/gu/guglielmo/package.nix
@@ -50,7 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     # guglielmo opens SDR libraries at run time
-    patchelf --add-rpath "${airspy}/lib:${rtl-sdr}/lib" $out/bin/.guglielmo-wrapped
+    patchelf --add-rpath "${
+      lib.makeLibraryPath [
+        airspy
+        rtl-sdr
+      ]
+    }" $out/bin/.guglielmo-wrapped
   '';
 
   meta = {
