From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atasm: 1.29 -> 1.32
Date: Sat, 14 Nov 2026 10:58:18 +0000
Message-ID: <588077.patch.ea4d078dcd78@nixpkgs.nixlore.dev>
In-Reply-To: <588077@nixpkgs.nixlore.dev>
References: <588077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588077/commits/ea4d078dcd781091ae3a9937e62f06a4f3cbe346
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CycoPH/atasm/compare/V1.29...V1.32

Changelog: https://github.com/CycoPH/atasm/releases/tag/V1.32
---
 pkgs/by-name/at/atasm/0000-file-not-found.diff | 16 ----------------
 pkgs/by-name/at/atasm/package.nix              |  6 ++----
 2 files changed, 2 insertions(+), 20 deletions(-)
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
index 06545ebbd68c..fa7f28501c7e 100644
--- a/pkgs/by-name/at/atasm/package.nix
+++ b/pkgs/by-name/at/atasm/package.nix
@@ -7,20 +7,18 @@
 
 stdenv.mkDerivation rec {
   pname = "atasm";
-  version = "1.29";
+  version = "1.32";
 
   src = fetchFromGitHub {
     owner = "CycoPH";
     repo = "atasm";
     rev = "V${version}";
-    hash = "sha256-TGSmlNz8kxsHlIhq4ZNDBU8uhpsZGK0oEp2qD4SndE8=";
+    hash = "sha256-PaMnBKdQJ6NuzgWrjSUyWUV8x6z7Ymmqv5fjDXxfLV0=";
   };
 
   makefile = "Makefile";
 
   patches = [
-    # make install fails because atasm.txt was moved; report to upstream
-    ./0000-file-not-found.diff
     # select flags for compilation
     ./0001-select-flags.diff
   ];
