From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pony-corral: fix aarch64 build
Date: Sat, 28 Mar 2026 08:57:08 +0000
Message-ID: <504322.patch.45e71a156518@nixpkgs.nixlore.dev>
In-Reply-To: <504322@nixpkgs.nixlore.dev>
References: <504322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504322/commits/45e71a1565189ccb92abce92efc920ea22655b57
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the change at:
https://github.com/ponylang/corral/commit/ec1582bcb884c21432b14897c596684aea04dbf7
and use "generic" as the arch.
---
 pkgs/by-name/po/pony-corral/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pony-corral/package.nix b/pkgs/by-name/po/pony-corral/package.nix
index 32647363b155..20693eae01a2 100644
--- a/pkgs/by-name/po/pony-corral/package.nix
+++ b/pkgs/by-name/po/pony-corral/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     if stdenv.hostPlatform.isx86_64 then
       "x86-64"
     else if stdenv.hostPlatform.isAarch64 then
-      "armv8-a"
+      "generic"
     else
       lib.warn ''
         architecture '${stdenv.hostPlatform.system}' compiles with native optimizations,
