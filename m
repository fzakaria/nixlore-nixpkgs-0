From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] ufoai: move NIX_CFLAGS_LINK vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:05:55 +0000
Message-ID: <492176.patch.56504e71d193@nixpkgs.nixlore.dev>
In-Reply-To: <492176@nixpkgs.nixlore.dev>
References: <492176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492176/commits/56504e71d1937ac65643c49b66acca5d4e36168b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufoai/package.nix | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/uf/ufoai/package.nix b/pkgs/by-name/uf/ufoai/package.nix
index 751fccaaab98..b245e5c92b77 100644
--- a/pkgs/by-name/uf/ufoai/package.nix
+++ b/pkgs/by-name/uf/ufoai/package.nix
@@ -30,12 +30,21 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1drhh08cqqkwv1yz3z4ngkplr23pqqrdx6cp8c3isy320gy25cvb";
   };
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: r_gl.h:52: multiple definition of `qglGenBuffers';
-  #     r_gl.h:52: first defined here
-  # TODO: drop once release contains upstream fix:
-  #   https://github.com/ufoai/ufoai/commit/8a3075fffdad294e
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  env = {
+    # Workaround build failure on -fno-common toolchains:
+    #   ld: r_gl.h:52: multiple definition of `qglGenBuffers';
+    #     r_gl.h:52: first defined here
+    # TODO: drop once release contains upstream fix:
+    #   https://github.com/ufoai/ufoai/commit/8a3075fffdad294e
+    NIX_CFLAGS_COMPILE = "-fcommon";
+    NIX_CFLAGS_LINK = toString [
+      # to avoid occasional runtime error in finding libgcc_s.so.1
+      "-lgcc_s"
+      # tests are underlinked against libm:
+      # ld: release-linux-x86_64/testall/client/sound/s_mix.c.o: undefined reference to symbol 'acos@@GLIBC_2.2.5'
+      "-lm"
+    ];
+  };
 
   preConfigure = ''tar xvf "${finalAttrs.srcData}"'';
 
@@ -60,14 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     cunit
   ];
 
-  NIX_CFLAGS_LINK = [
-    # to avoid occasional runtime error in finding libgcc_s.so.1
-    "-lgcc_s"
-    # tests are underlinked against libm:
-    # ld: release-linux-x86_64/testall/client/sound/s_mix.c.o: undefined reference to symbol 'acos@@GLIBC_2.2.5'
-    "-lm"
-  ];
-
   meta = {
     homepage = "http://ufoai.org";
     description = "Squad-based tactical strategy game in the tradition of X-Com";
