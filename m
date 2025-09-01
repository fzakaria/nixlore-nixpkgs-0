From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yap: fix build failure
Date: Mon, 01 Sep 2025 06:17:00 +0000
Message-ID: <439083.patch.c13fb547479e@nixpkgs.nixlore.dev>
In-Reply-To: <439083@nixpkgs.nixlore.dev>
References: <439083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439083/commits/c13fb547479e30035413a01c4b19128ca74307bb
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build of yap
The depracated type name "Function" in readline is replaced with the
replacement "rl_hook_func_t".
---
 pkgs/by-name/ya/yap/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ya/yap/package.nix b/pkgs/by-name/ya/yap/package.nix
index 28fd6dabcd92..121dfb50c702 100644
--- a/pkgs/by-name/ya/yap/package.nix
+++ b/pkgs/by-name/ya/yap/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--enable-tabling=yes" ];
 
+  postPatch = ''
+    # readline has renamed the type name
+    substituteInPlace os/pl-rl.c \
+      --replace-fail Function rl_hook_func_t
+  '';
+
   # -fcommon: workaround build failure on -fno-common toolchains like upstream
   # gcc-10. Otherwise build fails as:
   #   ld: libYap.a(pl-dtoa.o):/build/yap-6.3.3/H/pl-yap.h:230: multiple definition of `ATOM_';
