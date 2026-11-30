From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sane-backends: remove broken patch
Date: Mon, 30 Nov 2026 19:55:28 +0000
Message-ID: <595762.patch.85e9ac33ca02@nixpkgs.nixlore.dev>
In-Reply-To: <595762@nixpkgs.nixlore.dev>
References: <595762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595762/commits/85e9ac33ca023ed0f4ee0891ea6d44582ac58512
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from 381d2e77a9bba6f1dc6a9af5493065edb07284be)
---
 pkgs/applications/graphics/sane/backends/default.nix |  7 -------
 .../graphics/sane/backends/sane-desc-cross.patch     | 12 ------------
 2 files changed, 19 deletions(-)
 delete mode 100644 pkgs/applications/graphics/sane/backends/sane-desc-cross.patch

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 61cfc8563ef9..874614a408ba 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -93,13 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     printf "%s\n" "$version" > .version
 
     autoreconf -fiv
-
-    # Fixes for cross compilation
-    # https://github.com/NixOS/nixpkgs/issues/308283
-
-    # sane-desc will be used in postInstall so compile it for build
-    # https://github.com/void-linux/void-packages/blob/master/srcpkgs/sane/patches/sane-desc-cross.patch
-    patch -p1 -i ${./sane-desc-cross.patch}
   '';
 
   outputs = [
diff --git a/pkgs/applications/graphics/sane/backends/sane-desc-cross.patch b/pkgs/applications/graphics/sane/backends/sane-desc-cross.patch
deleted file mode 100644
index 6acee77c0e7a..000000000000
--- a/pkgs/applications/graphics/sane/backends/sane-desc-cross.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/tools/Makefile.in
-+++ b/tools/Makefile.in
-@@ -586,7 +586,7 @@ gamma4scanimage$(EXEEXT): $(gamma4scanimage_OBJECTS) $(gamma4scanimage_DEPENDENC
- 
- sane-desc$(EXEEXT): $(sane_desc_OBJECTS) $(sane_desc_DEPENDENCIES) $(EXTRA_sane_desc_DEPENDENCIES) 
- 	@rm -f sane-desc$(EXEEXT)
--	$(AM_V_CCLD)$(LINK) $(sane_desc_OBJECTS) $(sane_desc_LDADD) $(LIBS)
-+	cc -I. sane-desc.c -I../include ../sanei/sanei_config.c ../sanei/sanei_init_debug.c ../sanei/sanei_constrain_value.c -o $@
- 
- sane-find-scanner$(EXEEXT): $(sane_find_scanner_OBJECTS) $(sane_find_scanner_DEPENDENCIES) $(EXTRA_sane_find_scanner_DEPENDENCIES) 
- 	@rm -f sane-find-scanner$(EXEEXT)
-
