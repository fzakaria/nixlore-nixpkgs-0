From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gxmatcheq-lv2: unpin gcc13, fix build with modern gcc
Date: Wed, 12 Aug 2026 02:39:55 +0000
Message-ID: <551722.patch.28ff0764fabc@nixpkgs.nixlore.dev>
In-Reply-To: <551722@nixpkgs.nixlore.dev>
References: <551722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551722/commits/28ff0764fabc0215c4e018f4eb23a5db1ad83b5b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc 13 was previously pinned to fix the build, but this was masking real
issues. one was fixed upstream, so we fetch the patch, while the other
is a missing header that we put in the correct place.
---
 pkgs/by-name/gx/gxmatcheq-lv2/package.nix | 25 ++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
index a687a0e2c1bb..c81753a5df49 100644
--- a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
+++ b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
@@ -1,20 +1,15 @@
 {
   lib,
   stdenv,
-  gcc13Stdenv,
   fetchFromGitHub,
+  fetchpatch,
   libx11,
   xorgproto,
   cairo,
   lv2,
   pkg-config,
 }:
-let
-  # see: https://github.com/brummer10/GxMatchEQ.lv2/issues/8
-  # Use gcc13 on Linux, but default stdenv (clang) elsewhere
-  buildStdenv = if stdenv.hostPlatform.isLinux then gcc13Stdenv else stdenv;
-in
-buildStdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "GxMatchEQ.lv2";
   version = "0.1";
 
@@ -25,6 +20,22 @@ buildStdenv.mkDerivation (finalAttrs: {
     hash = "sha256-4jg6DYkNRuNuQpOnsZfwJAZljBmBRzS6NcJKjv+r7Ss=";
   };
 
+  patches = [
+    # _LV2UI_Descriptor was mistakenly used instead of LV2UI_Descriptor in one
+    # signature.
+    (fetchpatch {
+      name = "use-lv2ui_descriptor-name.patch";
+      url = "https://github.com/brummer10/GxMatchEQ.lv2/commit/4ca70be32220729a5253c0bb46f5aded5ba3d00a.patch";
+      hash = "sha256-EKlv6UptUpP+LOG7S30L21o0/upeDj6WB1PZ44XtNRU=";
+    })
+  ];
+
+  # without the Xresource.h header, compilation on gcc versions > 13 fails with
+  # gui/gx_matcheq_x11ui.c:360:27: error: implicit declaration of function 'XrmUniqueQuark' [-Wimplicit-function-declaration]
+  postPatch = ''
+    sed -e '1i #include <X11/Xresource.h>' -i gui/gx_matcheq_x11ui.c
+  '';
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
