From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: fix cmake include path
Date: Sat, 19 Jul 2025 15:39:15 +0000
Message-ID: <426650.c3092416330@nixpkgs.nixlore.dev>
In-Reply-To: <426650@nixpkgs.nixlore.dev>
References: <426650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426650#issuecomment-3092416330
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@faye2go To use the upstream patch @marcin-serwin provided, I’d suggest something like this:
```diff
diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index 1f300efe0ffb..4a2463511287 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   libaom,
   cmake,
   pkg-config,
@@ -45,6 +46,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-0J56wpXa2AVh9JUp5UY2kzWijNE3i253RKhpG5oDFJE=";
   };
 
+  patches = [
+    # Correct include directory path in CMake files, cf.
+    # <https://github.com/AOMediaCodec/libavif/pull/2848>.
+    # Remove this once merged upstream.
+    (fetchpatch {
+      url = "https://github.com/AOMediaCodec/libavif/pull/2848.patch";
+      hash = "sha256-53iuPJaLkdFlrfOCimKFHHIHifrIMitHX3tlxqziNmQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace contrib/gdk-pixbuf/avif.thumbnailer.in \
       --replace-fail '@CMAKE_INSTALL_FULL_BINDIR@/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-avif"
@@ -106,11 +117,6 @@ stdenv.mkDerivation rec {
         --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufModuleFile}
     '';
 
-  postFixup = ''
-    substituteInPlace $dev/lib/cmake/libavif/libavif-config.cmake \
-      --replace-fail "_IMPORT_PREFIX \"$out\"" "_IMPORT_PREFIX \"$dev\""
-  '';
-
   meta = {
     description = "C implementation of the AV1 Image File Format";
     longDescription = ''
```
I tried this on master (75ea98e2cb6938ce3756784c485af685decc5323) and the generated `libavif-config.cmake` contains the correct include path.
