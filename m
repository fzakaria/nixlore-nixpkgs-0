From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphicsmagick: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 08:22:09 +0000
Message-ID: <597408.patch.5d956d7b2aa2@nixpkgs.nixlore.dev>
In-Reply-To: <597408@nixpkgs.nixlore.dev>
References: <597408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597408/commits/5d956d7b2aa24302e0f15ba67cb17101ccc17cc1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphicsmagick/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
index c403b3f9b1e4..51f25752645f 100644
--- a/pkgs/by-name/gr/graphicsmagick/package.nix
+++ b/pkgs/by-name/gr/graphicsmagick/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   bzip2,
   callPackage,
   coreutils,
@@ -41,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     bzip2
     freetype
     ghostscript
@@ -57,6 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     nukeReferences
     pkg-config
@@ -68,6 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
     # specify delegates explicitly otherwise `gm` will invoke the build
     # coreutils for filetypes it doesn't natively support.
     "MVDelegate=${lib.getExe' coreutils "mv"}"
+    # Host delegate programs, which configure does not find in PATH
+    "DOTDecodeDelegate=${lib.getExe' graphviz "dot"}"
+    "PSDelegate=${lib.getExe ghostscript}"
     (lib.enableFeature true "shared")
     (lib.withFeature true "frozenpaths")
     (lib.withFeatureAs true "quantum-depth" (toString quantumdepth))
