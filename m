From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dolibarr: add extraPDFFonts attribute
Date: Tue, 06 Oct 2026 15:28:50 +0000
Message-ID: <570923.patch.7269dc99f56b@nixpkgs.nixlore.dev>
In-Reply-To: <570923@nixpkgs.nixlore.dev>
References: <570923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570923/commits/7269dc99f56b6e3fc1802b25ad71e1bbb29d5400
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolibarr/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index 8583fdbfd8a6..307dd2da3085 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -4,8 +4,28 @@
   fetchFromGitHub,
   nixosTests,
   stateDir ? "/var/lib/dolibarr",
+  # > Q: My PDF template doesn’t understand foreign characters, it outputs them
+  # > as ???
+  # >
+  # > — https://wiki.dolibarr.org/index.php/Create_document_model#Q:_My_PDF_template_doesn't_understand_foreign_characters,_it_outputs_them_as_???
+  #
+  # Add fonts for generating PDFs (NOTE: the default only supports ASCII).
+  #
+  # Usage:
+  #
+  #   dolibarr.override {
+  #     extraPDFFonts = { foofont = $DERVIATION_OR_PATH; };
+  #   }
+  #
+  extraPDFFonts ? { },
 }:
 
+assert builtins.isAttrs extraPDFFonts;
+assert lib.all (
+  { name, value }:
+  builtins.match "[a-z0-9_]+" name != null && (lib.isDerivation value || builtins.isPath value)
+) (lib.attrsToList extraPDFFonts);
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
   version = "24.0.3";
@@ -31,6 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace htdocs/install/inc.php \
       --replace-fail '//$conffile = ' '$conffile = ' \
       --replace-fail '//$conffiletoshow = ' '$conffiletoshow = '
+
+    ${lib.optionalString (extraPDFFonts != { }) /* bash */ ''
+      fonts_dir="htdocs/includes/tecnickcom/tcpdf/fonts"
+
+      ${lib.concatMapAttrsStringSep "\n" (family: drvOrPath: /* bash */ ''
+        if [ ! -f "${drvOrPath}/${family}.php" ]; then
+          echo "extraPDFFonts.${family}: missing ${family}.php in derivation or path" >&2
+          exit 1
+        fi
+        for f in "${drvOrPath}"/*; do
+          ln -s "$f" "$fonts_dir/"
+        done
+      '') extraPDFFonts}
+    ''}
   '';
 
   installPhase = ''
