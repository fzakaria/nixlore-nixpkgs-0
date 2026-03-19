From: "Alex Tunstall" <alex@tunstall.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: Fix libffi error in cross-compiler build
Date: Thu, 19 Mar 2026 21:53:08 +0000
Message-ID: <501439.patch.b8fe20ab32a7@nixpkgs.nixlore.dev>
In-Reply-To: <501439@nixpkgs.nixlore.dev>
References: <501439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501439/commits/b8fe20ab32a7ebb37862b5713a2015deefecfee7
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC's build system appears to try to use the system libffi while
targeting the build platform, resulting in failure.
We get around this by instead using GHC's bundled libffi.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 33f95c9c37eb..d3407548518f 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -675,7 +675,7 @@ stdenv.mkDerivation (
       "--with-curses-includes=${lib.getDev targetLibs.ncurses}/include"
       "--with-curses-libraries=${lib.getLib targetLibs.ncurses}/lib"
     ]
-    ++ lib.optionals (libffi != null && !targetPlatform.isGhcjs) [
+    ++ lib.optionals (libffi != null && !targetPlatform.isGhcjs && hostPlatform == targetPlatform) [
       "--with-system-libffi"
       "--with-ffi-includes=${targetLibs.libffi.dev}/include"
       "--with-ffi-libraries=${targetLibs.libffi.out}/lib"
