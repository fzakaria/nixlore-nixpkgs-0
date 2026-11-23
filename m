From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] atasm: enable structuredAttrs
Date: Mon, 23 Nov 2026 14:06:08 +0000
Message-ID: <592141.patch.fb6f6ed55d8a@nixpkgs.nixlore.dev>
In-Reply-To: <592141@nixpkgs.nixlore.dev>
References: <592141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592141/commits/fb6f6ed55d8a6268270e684568321f531678aa57
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atasm/package.nix | 33 ++++++++++++++++---------------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/at/atasm/package.nix b/pkgs/by-name/at/atasm/package.nix
index fa7f28501c7e..b4503c01721d 100644
--- a/pkgs/by-name/at/atasm/package.nix
+++ b/pkgs/by-name/at/atasm/package.nix
@@ -29,30 +29,31 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  preBuild = ''
-    makeFlagsArray+=(
-      -C ./src
-      CC=cc
-      USEZ="-DZLIB_CAPABLE -I${zlib}/include"
-      ZLIB="-L${zlib}/lib -lz"
-      UNIX="-DUNIX"
-    )
-  '';
+  makeFlags = [
+    "--directory=./src"
+    "CC=cc"
+    "USEZ=-DZLIB_CAPABLE -I${zlib}/include"
+    "ZLIB=-L${zlib}/lib -lz"
+    "UNIX=-DUNIX"
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)/bin/"
+    "DOCDIR=$(out)/share/doc/atasm"
+    "MANDIR=$(out)/man/man1"
+  ];
 
   preInstall = ''
     mkdir -p $out/bin/
-    install -d $out/share/doc/${pname} $out/man/man1
-    installFlagsArray+=(
-      DESTDIR=$out/bin/
-      DOCDIR=$out/share/doc/${pname}
-      MANDIR=$out/man/man1
-    )
+    install -d $out/share/doc/atasm $out/man/man1
   '';
 
   postInstall = ''
-    mv docs/* $out/share/doc/${pname}
+    mv docs/* $out/share/doc/atasm
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/CycoPH/atasm";
     description = "Commandline 6502 assembler compatible with Mac/65";
