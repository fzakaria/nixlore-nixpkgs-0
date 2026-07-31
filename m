From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giflib: patch CVE-2026-23868 and CVE-2026-26740
Date: Fri, 31 Jul 2026 22:00:44 +0000
Message-ID: <547909.patch.d610cc9cbb14@nixpkgs.nixlore.dev>
In-Reply-To: <547909@nixpkgs.nixlore.dev>
References: <547909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547909/commits/d610cc9cbb14584938357ffab13b64d6327ac141
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unstable branch upgraded to the next major version of `giflib`,
which is a change that cannot be backported.
---
 pkgs/by-name/gi/giflib/CVE-2026-23868.patch | 33 ++++++++++++++++++
 pkgs/by-name/gi/giflib/CVE-2026-26740.patch | 37 +++++++++++++++++++++
 pkgs/by-name/gi/giflib/package.nix          |  2 ++
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/gi/giflib/CVE-2026-23868.patch
 create mode 100644 pkgs/by-name/gi/giflib/CVE-2026-26740.patch

diff --git a/pkgs/by-name/gi/giflib/CVE-2026-23868.patch b/pkgs/by-name/gi/giflib/CVE-2026-23868.patch
new file mode 100644
index 000000000000..f80624a2fd82
--- /dev/null
+++ b/pkgs/by-name/gi/giflib/CVE-2026-23868.patch
@@ -0,0 +1,33 @@
+From 75acad3e1c9937f2b10330d563c4fa3e6c902d21 Mon Sep 17 00:00:00 2001
+From: "Eric S. Raymond" <esr@thyrsus.com>
+Date: Wed, 4 Mar 2026 18:49:49 -0500
+Subject: [PATCH] [CVE-2026-23868] Avoid potentuial double-free on weird
+ images.
+
+(cherry picked from commit f5b7267aed3665ef025c13823e454170d031c106)
+---
+ gifalloc.c | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/gifalloc.c b/gifalloc.c
+index 47c653930f6d..479c6c5a21bd 100644
+--- a/gifalloc.c
++++ b/gifalloc.c
+@@ -349,6 +349,14 @@ SavedImage *GifMakeSavedImage(GifFileType *GifFile,
+ 			 * aliasing problems.
+ 			 */
+ 
++			/* Null out aliased pointers before any allocations
++			 * so that FreeLastSavedImage won't free CopyFrom's
++			 * data if an allocation fails partway through. */
++			sp->ImageDesc.ColorMap = NULL;
++			sp->RasterBits = NULL;
++			sp->ExtensionBlocks = NULL;
++			sp->ExtensionBlockCount = 0;
++ 
+ 			/* first, the local color map */
+ 			if (CopyFrom->ImageDesc.ColorMap != NULL) {
+ 				sp->ImageDesc.ColorMap = GifMakeMapObject(
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/gi/giflib/CVE-2026-26740.patch b/pkgs/by-name/gi/giflib/CVE-2026-26740.patch
new file mode 100644
index 000000000000..2ba5380acba3
--- /dev/null
+++ b/pkgs/by-name/gi/giflib/CVE-2026-26740.patch
@@ -0,0 +1,37 @@
+From 88a2df92422b0aa5e52e75c5214d60080714abd7 Mon Sep 17 00:00:00 2001
+From: Anthony Hurtado <amhurtado@protonmail.com>
+Date: Mon, 1 Jun 2026 15:40:48 -0500
+Subject: [PATCH] Fix CVE-2026-26740: heap OOB write in EGifGCBToSavedExtension
+
+EGifGCBToSavedExtension calls EGifGCBToExtension which unconditionally
+writes 4 bytes into ep->Bytes without checking ep->ByteCount.  If the
+extension block was allocated with fewer than 4 bytes, this results in
+a heap buffer overflow.
+
+The read-side counterpart DGifExtensionToGCB already validates that
+GifExtensionLength == 4 before reading.  Add the symmetric check on
+the write side: return GIF_ERROR when ep->ByteCount < 4.
+
+Signed-off-by: Anthony Hurtado <amhurtado@pm.me>
+(cherry picked from commit 061605081115bbfd7019bafc119a13b6f17fcf25)
+---
+ egif_lib.c | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/egif_lib.c b/egif_lib.c
+index 152686828680..8160560a4ab6 100644
+--- a/egif_lib.c
++++ b/egif_lib.c
+@@ -678,6 +678,9 @@ int EGifGCBToSavedExtension(const GraphicsControlBlock *GCB,
+ 		ExtensionBlock *ep =
+ 		    &GifFile->SavedImages[ImageIndex].ExtensionBlocks[i];
+ 		if (ep->Function == GRAPHICS_EXT_FUNC_CODE) {
++			if (ep->ByteCount < 4) {
++				return GIF_ERROR;
++			}
+ 			EGifGCBToExtension(GCB, ep->Bytes);
+ 			return GIF_OK;
+ 		}
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/gi/giflib/package.nix b/pkgs/by-name/gi/giflib/package.nix
index 579cbd5a3e3c..7117d7c4ffdc 100644
--- a/pkgs/by-name/gi/giflib/package.nix
+++ b/pkgs/by-name/gi/giflib/package.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./CVE-2021-40633.patch
     ./CVE-2025-31344.patch
+    ./CVE-2026-23868.patch
+    ./CVE-2026-26740.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isMinGW [
     # Build dll libraries.
