From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zz: fixup build on darwin
Date: Sat, 12 Sep 2026 17:09:32 +0000
Message-ID: <562644.patch.d0e14e4f77ce@nixpkgs.nixlore.dev>
In-Reply-To: <562644@nixpkgs.nixlore.dev>
References: <562644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562644/commits/d0e14e4f77ce211288ed04992c47eee7bcb99b78
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7zz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index a5143dda4255..5c087e4600d4 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
   preBuild = "cd CPP/7zip/Bundles/Alone2";
 
   postBuild = ''
-    make $makeFlags -j $NIX_BUILD_CORES -C ../Format7zF -f ../../cmpl_gcc.mak
+    make $makeFlags -j $NIX_BUILD_CORES -C ../Format7zF -f ${makefile}
   '';
 
   installPhase = ''
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm444 -t $out/share/doc/7zz ../../../../DOC/*.txt
 
     mkdir -p $lib/lib
-    install -Dm555 -t $lib/lib ../Format7zF/b/g/*
+    install -Dm555 -t $lib/lib ../Format7zF/b/*/7z.*
 
     runHook postInstall
   '';
