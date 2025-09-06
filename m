From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_haskell.compiler.ghc948:_don=E2=80=99t_patch_both_`?= =?utf-8?q?aclocal.m4`_and_`configure`?=
Date: Sat, 06 Sep 2025 21:21:04 +0000
Message-ID: <440774.patch.5923f1f1e2d2@nixpkgs.nixlore.dev>
In-Reply-To: <440774@nixpkgs.nixlore.dev>
References: <440774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440774/commits/5923f1f1e2d266d6d59954afa87012a1746d36f3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autoreconfHook` will handle the latter now.
---
 pkgs/development/compilers/ghc/common-make-native-bignum.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index c116c6121e12..3d147fe986e0 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -476,8 +476,7 @@ stdenv.mkDerivation (
       grep linux-musl llvm-targets | sed 's/^/  /'
 
       echo "And now patching to preserve '-musleabi' as done with '-gnueabi'"
-      # (aclocal.m4 is actual source, but patch configure as well since we don't re-gen)
-      for x in configure aclocal.m4; do
+      for x in aclocal.m4; do
         substituteInPlace $x \
           --replace '*-android*|*-gnueabi*)' \
                     '*-android*|*-gnueabi*|*-musleabi*)'
