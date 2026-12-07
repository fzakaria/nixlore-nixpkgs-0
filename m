From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprgraphics: 0.6.0 -> 0.8.0
Date: Mon, 07 Dec 2026 20:33:33 +0000
Message-ID: <598915.patch.ce8b48dfb8ed@nixpkgs.nixlore.dev>
In-Reply-To: <598915@nixpkgs.nixlore.dev>
References: <598915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598915/commits/ce8b48dfb8edffaa679ae708d539818490d4b83d
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/hy/hyprgraphics/package.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprgraphics/package.nix b/pkgs/by-name/hy/hyprgraphics/package.nix
index 4eaa61d031be..b17b8ad370bb 100644
--- a/pkgs/by-name/hy/hyprgraphics/package.nix
+++ b/pkgs/by-name/hy/hyprgraphics/package.nix
@@ -7,6 +7,8 @@
   pkg-config,
   cairo,
   file,
+  freefont_ttf,
+  giflib,
   hyprutils,
   libGL,
   libdrm,
@@ -15,18 +17,19 @@
   librsvg,
   libspng,
   libwebp,
+  makeFontsConf,
   pango,
 }:
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprgraphics";
-  version = "0.6.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprgraphics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SdzBAddYgebEcMI9hnQim4SCgQJrFBi8ezyFXS5yJ40=";
+    hash = "sha256-AbJVB88enocK6i0rtpWI/qodiyurre5bal710sAFj+A=";
   };
 
   nativeBuildInputs = [
@@ -43,6 +46,7 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     file
+    giflib
     libdrm
     libjpeg
     libjxl
@@ -57,6 +61,17 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+
+  # Text rendering tests require a configured font environment.
+  preCheck = ''
+    export FONTCONFIG_FILE=${
+      makeFontsConf {
+        fontDirectories = [ freefont_ttf ];
+      }
+    }
+    export XDG_CACHE_HOME="$TMPDIR"
+  '';
+
   strictDeps = true;
 
   cmakeBuildType = "RelWithDebInfo";
