From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atasm: 1.29 -> 1.30
Date: Wed, 25 Mar 2026 12:30:23 +0000
Message-ID: <503351.patch.2d43a5fe9819@nixpkgs.nixlore.dev>
In-Reply-To: <503351@nixpkgs.nixlore.dev>
References: <503351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503351/commits/2d43a5fe9819c09fad93f2ea4d7d422ccf7cfc5e
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/at/atasm/0000-file-not-found.diff | 16 -------
 pkgs/by-name/at/atasm/package.nix             | 46 ++++++++-----------
 2 files changed, 19 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/at/atasm/0000-file-not-found.diff

diff --git a/pkgs/by-name/at/atasm/0000-file-not-found.diff b/pkgs/by-name/at/atasm/0000-file-not-found.diff
deleted file mode 100644
index 39caaf304174..000000000000
--- a/pkgs/by-name/at/atasm/0000-file-not-found.diff
+++ /dev/null
@@ -1,16 +0,0 @@
-diff -Naur atasm109-old/src/Makefile atasm109-new/src/Makefile
---- atasm109-old/src/Makefile	2021-09-08 09:53:25.581598063 -0300
-+++ atasm109-new/src/Makefile	2021-09-08 09:55:20.366131338 -0300
-@@ -55,9 +55,9 @@
- 	chown root.root $(DESTDIR)/atasm || true
- 	chmod 711 $(DESTDIR)/atasm
- 	mkdir $(DOCDIR) >/dev/null 2>&1 || echo $(DOCDIR) already exists
--	cp ../atasm.txt $(DOCDIR)
--	chown root.root $(DOCDIR)/atasm.txt || true
--	chmod 644 $(DOCDIR)/atasm.txt
-+	# cp ../atasm.txt $(DOCDIR)
-+	# chown root.root $(DOCDIR)/atasm.txt || true
-+	# chmod 644 $(DOCDIR)/atasm.txt
- 	sed -e 's,%%DOCDIR%%,$(DOCDIR),g' < atasm.1.in > atasm.1
- 	cp atasm.1 $(MANDIR)
- 	chown root.root $(MANDIR)/atasm.1 || true
diff --git a/pkgs/by-name/at/atasm/package.nix b/pkgs/by-name/at/atasm/package.nix
index 06545ebbd68c..61ca1b74395b 100644
--- a/pkgs/by-name/at/atasm/package.nix
+++ b/pkgs/by-name/at/atasm/package.nix
@@ -5,22 +5,18 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "atasm";
-  version = "1.29";
+  version = "1.30";
 
   src = fetchFromGitHub {
     owner = "CycoPH";
     repo = "atasm";
-    rev = "V${version}";
-    hash = "sha256-TGSmlNz8kxsHlIhq4ZNDBU8uhpsZGK0oEp2qD4SndE8=";
+    rev = "V${finalAttrs.version}";
+    hash = "sha256-NCxXMaBh3ZplsjmrIuuZg9YReKAPqO0XTKY/PUYjdI8=";
   };
 
-  makefile = "Makefile";
-
   patches = [
-    # make install fails because atasm.txt was moved; report to upstream
-    ./0000-file-not-found.diff
     # select flags for compilation
     ./0001-select-flags.diff
   ];
@@ -31,36 +27,32 @@ stdenv.mkDerivation rec {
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
+  makeFlags = [ "-C src" ];
+
+  installFlags = [
+    "DESTDIR=$(out)/bin/"
+    "DOCDIR=$(out)/share/doc/${finalAttrs.pname}"
+    "MANDIR=$(out)/man/man1"
+  ];
 
   preInstall = ''
-    mkdir -p $out/bin/
-    install -d $out/share/doc/${pname} $out/man/man1
-    installFlagsArray+=(
-      DESTDIR=$out/bin/
-      DOCDIR=$out/share/doc/${pname}
-      MANDIR=$out/man/man1
-    )
+    mkdir -p $out/bin
+    install -d $out/share/doc/${finalAttrs.pname} $out/man/man1
   '';
 
   postInstall = ''
-    mv docs/* $out/share/doc/${pname}
+    mv docs/* $out/share/doc/${finalAttrs.pname}
   '';
 
+  doCheck = true;
+  checkTarget = "test";
+
   meta = {
     homepage = "https://github.com/CycoPH/atasm";
     description = "Commandline 6502 assembler compatible with Mac/65";
     license = lib.licenses.gpl2Plus;
-    changelog = "https://github.com/CycoPH/atasm/releases/tag/V${version}";
+    changelog = "https://github.com/CycoPH/atasm/releases/tag/V${finalAttrs.version}";
     maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
-}
+})
