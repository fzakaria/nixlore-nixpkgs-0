From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _4th: 3.64.1 -> 3.64.2; adopted
Date: Tue, 09 Dec 2025 04:32:33 +0000
Message-ID: <469175.patch.2b65711ef005@nixpkgs.nixlore.dev>
In-Reply-To: <469175@nixpkgs.nixlore.dev>
References: <469175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469175/commits/2b65711ef0056ac6564962fee2ff267733568aac
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_4/_4th/001-install-manual-fixup.diff | 12 ------------
 pkgs/by-name/_4/_4th/package.nix                   | 11 +++--------
 2 files changed, 3 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/_4/_4th/001-install-manual-fixup.diff

diff --git a/pkgs/by-name/_4/_4th/001-install-manual-fixup.diff b/pkgs/by-name/_4/_4th/001-install-manual-fixup.diff
deleted file mode 100644
index 6002e7a0d99f..000000000000
--- a/pkgs/by-name/_4/_4th/001-install-manual-fixup.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -Naur 4th-3.64.0-old/sources/Makefile 4th-3.64.0-new/sources/Makefile
---- 4th-3.64.0-old/sources/Makefile	2022-03-15 12:37:45.925122854 -0300
-+++ 4th-3.64.0-new/sources/Makefile	2022-03-15 12:38:50.987870211 -0300
-@@ -125,7 +125,7 @@
- 
- install: mostlyinstall
- 	install -Dm644 ../documentation/4th.1 $(MANDIR)/man1/4th.1
--	install -Dm644 ../documentation/4tHmanual.txt $(DOCDIR)/4th/
-+	install -Dm644 ../documentation/4tHmanual.pdf $(DOCDIR)/4th/
- 
- uninstall:
- 	-rm -f $(LIBRARIES)/lib4th.{a,so*}
diff --git a/pkgs/by-name/_4/_4th/package.nix b/pkgs/by-name/_4/_4th/package.nix
index b73c18fd613d..b0a291f9f761 100644
--- a/pkgs/by-name/_4/_4th/package.nix
+++ b/pkgs/by-name/_4/_4th/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "4th";
-  version = "3.64.1";
+  version = "3.64.2";
 
   src = fetchurl {
     url = "https://sourceforge.net/projects/forth-4th/files/4th-${finalAttrs.version}/4th-${finalAttrs.version}-unix.tar.gz";
-    hash = "sha256-+W6nTNsqrf3Dvr+NbSz3uJdrXVbBI3OHR5v/rs7en+M=";
+    hash = "sha256-ufQiuRDPmcYzFSQf16cuZSrOEbH3itq7yZYo87zPs1g=";
   };
 
   outputs = [
@@ -18,11 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  patches = [
-    # Fix install manual; report this patch to upstream
-    ./001-install-manual-fixup.diff
-  ];
-
   dontConfigure = true;
 
   makeFlags = [
@@ -50,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Portable Forth compiler";
     license = lib.licenses.lgpl3Plus;
     mainProgram = "4th";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ chillcicada ];
     platforms = lib.platforms.unix;
   };
 })
