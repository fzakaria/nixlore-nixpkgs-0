From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] auto-multiple-choice: add missing runtime dependencies
Date: Thu, 15 Jan 2026 15:34:24 +0000
Message-ID: <480399.patch.2131b0d6cb09@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/2131b0d6cb098f80dd2e921c4f04f698e2e3500e
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetCUPS and ghostscript are needed for the printing support.
netpbm (more specifically ppmtoxpm) is needed for layout visualization.

(cherry picked from commit a12cf62086a6f3072e175af347f4390c248c852b)
---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 66255e11feb1..615148dfcabc 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -7,6 +7,7 @@
   wrapGAppsHook3,
   cairo,
   dblatex,
+  ghostscript,
   gnumake,
   gobject-introspection,
   graphicsmagick,
@@ -85,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
         Gtk3
         HashMerge
         LocaleGettext
+        NetCUPS
         OpenOfficeOODoc
         PerlMagick
         TextCSV
@@ -94,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     }:"$out/share/perl5 \
     --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
-    --prefix PATH : "$out/bin" \
+    --prefix PATH : "$out/bin:${ghostscript}/bin:${netpbm}/bin" \
     --set TEXINPUTS ":.:$out/tex/latex"
   '';
 
