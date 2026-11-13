From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gccNGPackages.gcc: fix typo in patch path, switch from `replace` to `replace-fail`, break on darwin
Date: Fri, 13 Nov 2026 16:36:21 +0000
Message-ID: <587757.patch.bedf002ac497@nixpkgs.nixlore.dev>
In-Reply-To: <587757@nixpkgs.nixlore.dev>
References: <587757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587757/commits/bedf002ac497c4d3114220ec862a1bdd90fbd687
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/ng/common/gcc/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index ebb734c5e3fe..53fe7676ffcf 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -337,8 +337,8 @@ stdenv.mkDerivation (finalAttrs: {
   # This should kill all the stdinc frameworks that gcc and friends like to
   # insert into default search paths.
   + lib.optionalString hostPlatform.isDarwin ''
-    substituteInPlace gcc/config/darwin-c.c \
-      --replace 'if (stdinc)' 'if (0)'
+    substituteInPlace gcc/config/darwin-c.cc \
+      --replace-fail 'if (stdinc)' 'if (0)'
   '';
 
   preConfigure =
@@ -503,5 +503,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = gcc_meta // {
     homepage = "https://gcc.gnu.org/";
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
 })
