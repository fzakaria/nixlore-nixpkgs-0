From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] readline70: use finalAttrs, optionalAttrs
Date: Wed, 12 Aug 2026 18:01:57 +0000
Message-ID: <551965.patch.07dd2ab10d70@nixpkgs.nixlore.dev>
In-Reply-To: <551965@nixpkgs.nixlore.dev>
References: <551965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551965/commits/07dd2ab10d702c348d5425e2366ccb098eccb0c7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/7.0.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/readline/7.0.nix b/pkgs/development/libraries/readline/7.0.nix
index 7c48c00b32ad..2ab9ac288d12 100644
--- a/pkgs/development/libraries/readline/7.0.nix
+++ b/pkgs/development/libraries/readline/7.0.nix
@@ -5,12 +5,12 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "readline";
-  version = "7.0p${toString (builtins.length upstreamPatches)}";
+  version = "7.0p${toString (builtins.length finalAttrs.upstreamPatches)}";
 
   src = fetchurl {
-    url = "mirror://gnu/readline/readline-${meta.branch}.tar.gz";
+    url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}.tar.gz";
     sha256 = "0d13sg9ksf982rrrmv5mb6a2p4ys9rvg9r71d6il0vr8hmql63bm";
   };
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
       patch =
         nr: sha256:
         fetchurl {
-          url = "mirror://gnu/readline/readline-${meta.branch}-patches/readline70-${nr}";
+          url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}-patches/readline70-${nr}";
           inherit sha256;
         };
     in
@@ -43,9 +43,11 @@ stdenv.mkDerivation rec {
     ./link-against-ncurses.patch
     ./no-arch_only-6.3.patch
   ]
-  ++ upstreamPatches;
+  ++ finalAttrs.upstreamPatches;
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
 
   __structuredAttrs = true;
 
@@ -76,4 +78,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     branch = "7.0";
   };
-}
+})
