From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdlpop: fix --replace substitutions
Date: Thu, 02 Jul 2026 09:28:21 +0000
Message-ID: <537746.patch.e5713cbb3dec@nixpkgs.nixlore.dev>
In-Reply-To: <537746@nixpkgs.nixlore.dev>
References: <537746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537746/commits/e5713cbb3dec1b0af2ff2423cc00cf7060be3b94
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- the first one seems OK, converted to a non-deprecated variant
- the second one didn't match (anymore)
---
 pkgs/by-name/sd/sdlpop/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdlpop/package.nix b/pkgs/by-name/sd/sdlpop/package.nix
index 070405981d03..0283038015d6 100644
--- a/pkgs/by-name/sd/sdlpop/package.nix
+++ b/pkgs/by-name/sd/sdlpop/package.nix
@@ -39,8 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     substituteInPlace src/Makefile \
-      --replace "CC = gcc" "CC = ${stdenv.cc.targetPrefix}cc" \
-      --replace "CFLAGS += -I/opt/local/include" "CFLAGS += -I${lib.getInclude SDL2}/include/SDL2 -I${SDL2_image}/include/SDL2"
+      --replace-fail "CC = gcc" "CC = ${stdenv.cc.targetPrefix}cc"
   '';
 
   # The prince binary expects two things of the working directory it is called from:
