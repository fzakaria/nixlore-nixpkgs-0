From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_cudatext:_1.237.1.0_=E2=86=92_1.237.2.0?=
Date: Thu, 15 Oct 2026 23:06:45 +0000
Message-ID: <574637.patch.658c057766f0@nixpkgs.nixlore.dev>
In-Reply-To: <574637@nixpkgs.nixlore.dev>
References: <574637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574637/commits/658c057766f010218c3adf324dcb2bc594c59c88
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json       |  8 ++++----
 pkgs/by-name/cu/cudatext/lazarus48.patch | 11 -----------
 pkgs/by-name/cu/cudatext/package.nix     |  6 ++----
 3 files changed, 6 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/cu/cudatext/lazarus48.patch

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index 7f0253e46747..67c0f90bf56a 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -16,8 +16,8 @@
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.10.03",
-    "hash": "sha256-bnIOQoaZQxa0B2Zyxy1B0FYbi8IXb4ja2wPtPIoSjdw="
+    "rev": "2026.10.05",
+    "hash": "sha256-am6sT1e7zzO7oUVNEz09I54Ee6J9p0ErJNlTTu/b/YQ="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
@@ -51,7 +51,7 @@
   },
   "bgrabitmap": {
     "owner": "bgrabitmap",
-    "rev": "v11.6.6",
-    "hash": "sha256-bA8tvo7Srm5kIZTVWEA2+gjqHab7LByyL/zqdQxeFlA="
+    "rev": "v11.6.8",
+    "hash": "sha256-g6ujLtG1JetOuY/bv3MIL/sDq5RIm8fvWyJBlmUwCDA="
   }
 }
diff --git a/pkgs/by-name/cu/cudatext/lazarus48.patch b/pkgs/by-name/cu/cudatext/lazarus48.patch
deleted file mode 100644
index 6c709a107473..000000000000
--- a/pkgs/by-name/cu/cudatext/lazarus48.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- i/ATSynEdit/atsynedit/atsynedit_canvasproc_text_gtk3.pas
-+++ w/ATSynEdit/atsynedit/atsynedit_canvasproc_text_gtk3.pas
-@@ -162,7 +162,7 @@ begin
-       cairo_get_font_matrix(ct, @LastFontMatrix);
- 
-       // Calculate and cache the font baseline.
--      cairo_font_extents(ct, @extents);
-+      cairo_font_extents(Cairo.Pcairo_t(ct), @extents);
-       LastBaseline := Ceil(extents.height - extents.descent);
-     end;
- 
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index 2e1456def3b6..5cda38bdde48 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -42,19 +42,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.237.1.0";
+  version = "1.237.2.0";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-7u4mddZO5uT64HjbgRrznPkyp/CvPKqFFBgvEEe6vQ0=";
+    hash = "sha256-K2GGfgWyXV92s6TEWP4T2qfWFF4QRXmxaaGUoidP8oE=";
   };
 
   patches = [
     ./proc_globdata.patch
-    # https://github.com/Alexey-T/ATSynEdit/issues/388
-    ./lazarus48.patch
   ];
 
   prePatch = lib.concatStringsSep "\n" (
