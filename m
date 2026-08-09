From: "Vincent Vanlaer" <vincenttc@volkihar.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gccNGPackages_15.libquadmath: fix build failure
Date: Sun, 09 Aug 2026 21:02:56 +0000
Message-ID: <550901.patch.8cde9a5072df@nixpkgs.nixlore.dev>
In-Reply-To: <550901@nixpkgs.nixlore.dev>
References: <550901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550901/commits/8cde9a5072dfdaf49a3059c6a8d464f2b6454ca2
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix b/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
index 982b4177b749..54c8d25feadf 100644
--- a/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp gcc/BASE-VER "$out/gcc"
     cp gcc/DATESTAMP "$out/gcc"
 
+    cp -r include "$out"
     cp -r libquadmath "$out"
 
     cp config.guess "$out"
