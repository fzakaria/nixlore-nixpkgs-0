From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] miro: use nixpkgs libraries
Date: Wed, 11 Nov 2026 09:15:16 +0000
Message-ID: <586630.patch.c5ebbe99ea41@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/c5ebbe99ea41f1cf2b0fae101b8439197fca5d55
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a56afc5f9446055433aa3174260c7b68d8a491b)
---
 pkgs/by-name/mi/miro/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/by-name/mi/miro/package.nix b/pkgs/by-name/mi/miro/package.nix
index 215688f9f7de..ff6afd5ea5b8 100644
--- a/pkgs/by-name/mi/miro/package.nix
+++ b/pkgs/by-name/mi/miro/package.nix
@@ -5,6 +5,18 @@
   libcosmicAppHook,
   pkg-config,
   fontconfig,
+  freetype,
+  gumbo,
+  harfbuzz,
+  jbig2dec,
+  lcms,
+  libjpeg,
+  openjpeg,
+  zlib,
+  leptonica,
+  tesseract,
+  libarchive,
+  brotli,
   versionCheckHook,
   nix-update-script,
 }:
@@ -30,8 +42,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     fontconfig
+    freetype
+    gumbo
+    harfbuzz
+    jbig2dec
+    lcms
+    libjpeg
+    openjpeg
+    zlib
+    leptonica
+    tesseract
+    libarchive
+    brotli
   ];
 
+  env = {
+    # https://github.com/messense/mupdf-rs/blob/d03a17106e0164fe84c6e7fbe415cda20297825f/mupdf-sys/make.rs#L93
+    CARGO_FEATURE_SYS_LIB_FREETYPE = true;
+    CARGO_FEATURE_SYS_LIB_GUMBO = true;
+    CARGO_FEATURE_SYS_LIB_HARFBUZZ = true;
+    CARGO_FEATURE_SYS_LIB_JBIG2DEC = true;
+    # CARGO_FEATURE_SYS_LIB_JPEGXR = true;
+    CARGO_FEATURE_SYS_LIB_LCMS2 = true;
+    CARGO_FEATURE_SYS_LIB_LIBJPEG = true;
+    CARGO_FEATURE_SYS_LIB_OPENJPEG = true;
+    CARGO_FEATURE_SYS_LIB_ZLIB = true;
+    CARGO_FEATURE_SYS_LIB_TESSERACT = true;
+    CARGO_FEATURE_SYS_LIB_LEPTONICA = true;
+    CARGO_FEATURE_SYS_LIB_LIBARCHIVE = true;
+    # CARGO_FEATURE_SYS_LIB_ZXINGCPP = true;
+    CARGO_FEATURE_SYS_LIB_BROTLI = true;
+  };
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
