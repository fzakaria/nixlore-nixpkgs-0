From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold-unwrapped: install mold-wrapper.so only on linux host platform
Date: Thu, 26 Nov 2026 23:22:24 +0000
Message-ID: <593900.patch.ffc67b3222a8@nixpkgs.nixlore.dev>
In-Reply-To: <593900@nixpkgs.nixlore.dev>
References: <593900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593900/commits/ffc67b3222a8b1ad44d8749a884b222a5606e846
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index 449e56c5603a..808d5454e101 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     ln -s $out/bin/{,ld.}mold
 
-    ${lib.optionalString stdenv.targetPlatform.isLinux ''
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p $out/lib/mold
       mv $out/lib/mold-wrapper.so $out/lib/mold
     ''}
