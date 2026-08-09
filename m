From: "Souheab" <souheab@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imlib2Full: enable JPEG 2000 support
Date: Sun, 09 Aug 2026 00:47:04 +0000
Message-ID: <550659.patch.07e4aeb5730a@nixpkgs.nixlore.dev>
In-Reply-To: <550659@nixpkgs.nixlore.dev>
References: <550659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550659/commits/07e4aeb5730aa09fbdd7b352f8af86ef087c98a8
X-GitHub-Login: Souheab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream Imlib2 provides its JP2/J2K loader through OpenJPEG

Added optional J2K support to the package expression and enabled it
for imlib2Full.
---
 pkgs/by-name/im/imlib2/package.nix | 6 +++++-
 pkgs/top-level/all-packages.nix    | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/imlib2/package.nix b/pkgs/by-name/im/imlib2/package.nix
index 716707df70ab..b0562fb23855 100644
--- a/pkgs/by-name/im/imlib2/package.nix
+++ b/pkgs/by-name/im/imlib2/package.nix
@@ -10,6 +10,7 @@
   libwebp,
   libjxl,
   libspectre,
+  openjpeg,
   # imlib2 can load images from ID3 tags.
   libid3tag,
   librsvg,
@@ -23,6 +24,7 @@
   heifSupport ? false,
   jxlSupport ? false,
   psSupport ? false,
+  j2kSupport ? false,
 
   # for passthru.tests
   libcaca,
@@ -68,7 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional svgSupport librsvg
   ++ optional webpSupport libwebp
   ++ optional jxlSupport libjxl
-  ++ optional psSupport libspectre;
+  ++ optional psSupport libspectre
+  ++ optional j2kSupport openjpeg;
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -80,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     optional stdenv.hostPlatform.isDarwin "--enable-amd64=no"
     ++ optional (!svgSupport) "--without-svg"
     ++ optional (!heifSupport) "--without-heif"
+    ++ optional (!j2kSupport) "--without-j2k"
     ++ optional (!x11Support) "--without-x";
 
   outputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3735560b0e13..c9f8247ad8cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5891,6 +5891,7 @@ with pkgs;
     webpSupport = true;
     jxlSupport = true;
     psSupport = true;
+    j2kSupport = true;
   };
   imlib2-nox = imlib2.override {
     x11Support = false;
