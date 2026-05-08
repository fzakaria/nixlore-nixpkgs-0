From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuweb: 1.62 -> 1.64
Date: Fri, 08 May 2026 19:29:13 +0000
Message-ID: <518162.patch.e1c90558621b@nixpkgs.nixlore.dev>
In-Reply-To: <518162@nixpkgs.nixlore.dev>
References: <518162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518162/commits/e1c90558621b1a782c05ecd11da8e748de9a67b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuweb/package.nix | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nu/nuweb/package.nix b/pkgs/by-name/nu/nuweb/package.nix
index 99778179f95e..13162f640d1c 100644
--- a/pkgs/by-name/nu/nuweb/package.nix
+++ b/pkgs/by-name/nu/nuweb/package.nix
@@ -6,40 +6,44 @@
 }:
 
 stdenv.mkDerivation rec {
-
   pname = "nuweb";
-  version = "1.62";
+  version = "1.64";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/nuweb/${pname}-${version}.tar.gz";
-    sha256 = "sha256-JVqPYkYPXBT0xLNWuW4DV6N6ZlKuBYQGT46frhnpU64=";
+    url = "mirror://sourceforge/project/nuweb/nuweb-${version}.tar.gz";
+    hash = "sha256-DEi0cbcyO8qUDXbIRS3JtYixezaPX/vxDddbF7hbGeA=";
   };
 
   buildInputs = [ texliveMedium ];
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's|nuweb -r|./nuweb -r|' Makefile
   '';
 
-  # Workaround build failure on -fno-common toolchains like upstream
-  # gcc-10. Otherwise build fails as:
-  #   ld: global.o:/build/nuweb-1.62/global.h:91: multiple definition of
-  #     `current_sector'; main.o:/build/nuweb-1.62/global.h:91: first defined here
   # GCC 15 uses C23, which fails with the following error
   # main.c:4:5: warning: old-style function definition [-Wold-style-definition]
   #     4 | int main(argc, argv)
-  env.NIX_CFLAGS_COMPILE = "-fcommon -std=gnu17";
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
   buildPhase = ''
+    runHook preBuild
+
     make nuweb
     make nuweb.pdf nuwebdoc.pdf all
+
+    runHook postBuild
   '';
+
   installPhase = ''
-    install -d $out/bin $out/share/man/man1 $out/share/doc/${pname}-${version} $out/share/emacs/site-lisp
+    runHook preInstall
+
+    install -d $out/bin $out/share/man/man1 $out/share/doc/nuweb-${version} $out/share/emacs/site-lisp
     cp nuweb $out/bin
     cp nuweb.el $out/share/emacs/site-lisp
     gzip -c nuweb.1 > $out/share/man/man1/nuweb.1.gz
-    cp htdocs/index.html nuweb.w nuweb.pdf nuwebdoc.pdf README $out/share/doc/${pname}-${version}
+    cp htdocs/index.html nuweb.w nuweb.pdf nuwebdoc.pdf README $out/share/doc/nuweb-${version}
+
+    runHook postInstall
   '';
 
   meta = {
