From: "Matthieu Moy" <git@matthieu-moy.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] auto-multiple-choice: build $PATH using lib.makeBinPath
Date: Sun, 04 Jan 2026 20:55:21 +0000
Message-ID: <476948.patch.504a1cfccd19@nixpkgs.nixlore.dev>
In-Reply-To: <476948@nixpkgs.nixlore.dev>
References: <476948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476948/commits/504a1cfccd19d8a6c31e01a15cee880ac201d3b3
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @eclairevoyant.
---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index edfdc0c2b083..9970abed7f32 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -98,7 +98,13 @@ stdenv.mkDerivation (finalAttrs: {
     ''${makeWrapperArgs[@]} \
     --prefix PERL5LIB : $out/share/perl5 \
     --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
-    --prefix PATH : "$out/bin:${ghostscript}/bin:${netpbm}/bin" \
+    --prefix PATH : ${
+      lib.makeBinPath [
+        (placeholder "out")
+        ghostscript
+        netpbm
+      ]
+    } \
     --set TEXINPUTS ":.:$out/tex/latex"
   '';
 
