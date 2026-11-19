From: "Samuel Huang" <hi@sgh.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] excalifont: install complete desktop font
Date: Thu, 19 Nov 2026 14:17:38 +0000
Message-ID: <590477.patch.0899b5f21240@nixpkgs.nixlore.dev>
In-Reply-To: <590477@nixpkgs.nixlore.dev>
References: <590477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590477/commits/0899b5f2124092cc0deb76deaed8d674d2f90f42
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Excalidraw app repository contains cn-font-split web subsets with identical family/style metadata. Desktop consumers such as Typst can select a subset without the required glyphs and silently fall back to another family.

Package the complete WOFF2 from excalidraw/cli, byte-identical to the download linked from Excalidraw's official font page, and decompress it to a single desktop TTF: https://plus.excalidraw.com/excalifont

Assisted-by: Hermes Agent (Kimi k3.1-pro)
---
 pkgs/by-name/ex/excalifont/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ex/excalifont/package.nix b/pkgs/by-name/ex/excalifont/package.nix
index e84c5ef98e74..4727863b1e84 100644
--- a/pkgs/by-name/ex/excalifont/package.nix
+++ b/pkgs/by-name/ex/excalifont/package.nix
@@ -11,9 +11,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "excalidraw";
-    repo = "excalidraw";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-XhxNXi6JwBq5vw+/6HQTp6NPX3etmCkdBdNboeBru/k=";
+    repo = "cli";
+    rev = "d1e716f1aef2c2417772366b3869bbaee7b385c6";
+    hash = "sha256-ViuUVCpGJmzJQWQiGdDWfbNmjZNfqIpG35G4b3JHG/s=";
   };
 
   nativeBuildInputs = [
@@ -23,9 +23,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    for file in packages/excalidraw/fonts/Excalifont/*.woff2; do
-      woff2_decompress $file
-    done
+    cp .github/assets/banner/Excalifont.woff2 Excalifont-Regular.woff2
+    woff2_decompress Excalifont-Regular.woff2
 
     runHook postBuild
   '';
@@ -33,8 +32,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -D -m 444 packages/excalidraw/fonts/Excalifont/*.ttf -t $out/share/fonts/ttf
-    install -D -m 444 packages/excalidraw/fonts/Excalifont/*.woff2 -t $out/share/fonts/woff2
+    install -D -m 444 Excalifont-Regular.ttf -t $out/share/fonts/ttf
+    install -D -m 444 Excalifont-Regular.woff2 -t $out/share/fonts/woff2
 
     runHook postInstall
   '';
