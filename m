From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold-unwrapped: install mold-wrapper.so only on linux host platform
Date: Fri, 27 Nov 2026 06:43:40 +0000
Message-ID: <593991.patch.a7d4e7f15444@nixpkgs.nixlore.dev>
In-Reply-To: <593991@nixpkgs.nixlore.dev>
References: <593991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593991/commits/a7d4e7f154442f8bef11a95499eec83e352f94c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ffc67b3222a8b1ad44d8749a884b222a5606e846)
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
