From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesa: drop a patch applied in 26.1.1
Date: Mon, 11 May 2026 23:33:12 +0000
Message-ID: <519195.patch.8ddb5bfe36bb@nixpkgs.nixlore.dev>
In-Reply-To: <519195@nixpkgs.nixlore.dev>
References: <519195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519195/commits/8ddb5bfe36bb9b00c51c9319cba661a21b33a161
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got that since merge dd1e8dbab21c7870d3b6fff31d8f8e3030443493
---
 pkgs/development/libraries/mesa/darwin.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index 4487094b5ac0..d683cc3bfe89 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -64,10 +64,6 @@ stdenv.mkDerivation {
     # checking for `swrast_dri.dylib`, which isn’t what will be created.
     substituteInPlace bin/install_megadrivers.py \
       --replace-fail "            while ext != '.' + args.libname_suffix" "            while ext != '.so'"
-
-    # Use `st_mtimespec` on Darwin instead of `st_mtim`.
-    substituteInPlace src/gallium/drivers/llvmpipe/lp_context.c \
-      --replace-fail 'st_mtim.' 'st_mtimespec.'
   '';
 
   outputs = [
