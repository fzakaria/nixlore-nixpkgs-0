From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] busybox: enable structuredAttrs
Date: Tue, 24 Nov 2026 14:52:48 +0000
Message-ID: <592610.patch.d17e5b6c0a40@nixpkgs.nixlore.dev>
In-Reply-To: <592610@nixpkgs.nixlore.dev>
References: <592610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592610/commits/d17e5b6c0a40731a93b8c1e86dc8070ebc379af8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/busybox/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/busybox/package.nix b/pkgs/by-name/bu/busybox/package.nix
index a5afbcb92b2c..4f04e39f06b2 100644
--- a/pkgs/by-name/bu/busybox/package.nix
+++ b/pkgs/by-name/bu/busybox/package.nix
@@ -197,7 +197,7 @@ stdenv'.mkDerivation (finalAttrs: {
   '';
 
   postConfigure = lib.optionalString (useMusl && stdenv.hostPlatform.libc != "musl") ''
-    makeFlagsArray+=("CC=${stdenv'.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
+    makeFlags+=("CC=${stdenv'.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
   '';
 
   makeFlags = [ "SKIP_STRIP=y" ];
@@ -289,6 +289,8 @@ stdenv'.mkDerivation (finalAttrs: {
     });
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tiny versions of common UNIX utilities in a single small executable";
     homepage = "https://busybox.net/";
