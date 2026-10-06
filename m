From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dolibarr: add fontForLanguage option
Date: Tue, 06 Oct 2026 15:28:52 +0000
Message-ID: <570923.patch.eaf9be818f28@nixpkgs.nixlore.dev>
In-Reply-To: <570923@nixpkgs.nixlore.dev>
References: <570923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570923/commits/eaf9be818f287b083d8920ccaf0957d0cca58836
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse Spark 1.3
---
 pkgs/by-name/do/dolibarr/package.nix | 47 +++++++++++++++++++++++++---
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index f44c6c69debe..2a70322a0dd5 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -18,20 +18,34 @@
   #   dolibarr.override {
   #     extraPDFFonts =
   #       { foofont = $DERVIATION_OR_PATH; }
-  #       // dolibarr.mkTCPDFFont { name = "freesans"; src = pkgs.freefont_ttf; findFilePrefix = "FreeSans"; };
+  #       // dolibarr.mkTCPDFFont {
+  #         name = "mplus1";
+  #         src = pkgs.mplus-outline-fonts.githubRelease;
+  #         findFilePrefix = "Mplus1-";
+  #       };
+  #     fontForLanguage = {
+  #       ja_JP = "mplus1";
+  #       de_DE = "helvetica";
+  #     };
   #   }
-  #
   extraPDFFonts ? { },
+  fontForLanguage ? { },
 }:
 
 assert builtins.isAttrs extraPDFFonts;
 assert lib.all (
   { name, value }:
-  builtins.match "[a-z0-9_]+" name != null
-  && builtins.isAttrs value
-  && (lib.isDerivation value.src || builtins.isPath value.src)
+  builtins.match "[a-z0-9_]+" name != null && (lib.isDerivation value || builtins.isPath value)
 ) (lib.attrsToList extraPDFFonts);
 
+assert builtins.isAttrs fontForLanguage;
+assert lib.all (
+  { name, value }:
+  builtins.match "[a-z]+_[A-Z]+" name != null
+  && builtins.isString value
+  && builtins.match "[a-z0-9_]+" value != null
+) (lib.attrsToList fontForLanguage);
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
   version = "24.0.3";
@@ -71,6 +85,29 @@ stdenv.mkDerivation (finalAttrs: {
         done
       '') extraPDFFonts}
     ''}
+
+    ${lib.optionalString (fontForLanguage != { }) /* bash */ ''
+      fonts_dir="htdocs/includes/tecnickcom/tcpdf/fonts"
+
+      ${lib.concatMapAttrsStringSep "\n" (lang: family: /* bash */ ''
+        if [ ! -f "$fonts_dir/${family}.php" ]; then
+          echo "fontForLanguage: no TCPDF font ${family} for language ${lang}" >&2
+          exit 1
+        fi
+
+        target="htdocs/langs/${lang}/main.lang"
+
+        if [ ! -f "$target" ]; then
+          mkdir -p "htdocs/langs/${lang}"
+          printf '%s\n' "FONTFORPDF=${family}" >"$target"
+        elif grep -q '^FONTFORPDF=' "$target"; then
+          current_font=$(grep '^FONTFORPDF=' "$target" | head -n1 | cut -d '=' -f 2-)
+          substituteInPlace "$target" --replace-fail "FONTFORPDF=$current_font" "FONTFORPDF=${family}"
+        else
+          sed -i "1i FONTFORPDF=${family}" "$target"
+        fi
+      '') fontForLanguage}
+    ''}
   '';
 
   installPhase = ''
