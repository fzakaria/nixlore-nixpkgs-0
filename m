From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless: make tesseract languages explicit
Date: Sun, 25 Oct 2026 18:12:14 +0000
Message-ID: <578929.patch.66ba624ae954@nixpkgs.nixlore.dev>
In-Reply-To: <578929@nixpkgs.nixlore.dev>
References: <578929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578929/commits/66ba624ae9545142cf2148b439d37b066f2d00e7
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `settings.PAPERLESS_OCR_LANGUAGE` is set, this does not only set the
runtime setting for languages paperless uses for OCR, it also (silently)
forces rebuilds of tesseract, ocrmypdf and paperless-ngx. While this
reduces closure size, it also means it is not possible to use the cached
version of these packages.

By adding `tesseractLanguages`, the user can now set
`settings.PAPERLESS_OCR_LANGUAGE` while also re-using the cached
packages and preventing a compute-heavy rebuild including the paperless
test suite. The upgrade path keeps the current behaviour by default.
---
 nixos/modules/services/misc/paperless.nix | 32 +++++++++++++++++++----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 6a62807276f6..c4f9a471d172 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -294,23 +294,45 @@ in
         :::
       '';
     };
+    tesseractLanguages = lib.mkOption {
+      type = with lib.types; nullOr (listOf str);
+      default =
+        if cfg.settings ? PAPERLESS_OCR_LANGUAGE then
+          lib.splitString "+" cfg.settings.PAPERLESS_OCR_LANGUAGE
+        else
+          null;
+      defaultText = lib.literalExpression ''
+        lib.splitString "+" config.services.paperless.settings.PAPERLESS_OCR_LANGUAGE
+        # or null if setting is unset
+      '';
+      example = [
+        "deu"
+        "eng"
+      ];
+      description = ''
+        Languages to build into Tesseract. `null` includes all languages and may use
+        binary-cached packages. Setting a smaller-than-default list reduces closure
+        size, but means tesseract, ocrmypdf and paperless-ngx cannot be fetched from
+        the cache and have to be built.
+
+        `eng`, `equ` and `osd` are always included.
+      '';
+    };
 
     package = lib.mkPackageOption pkgs "paperless-ngx" { } // {
       apply =
         pkg:
         pkg.override {
           tesseract5 = pkg.tesseract5.override {
-            # always enable detection modules
-            # tesseract fails to build when eng is not present
             enableLanguages =
-              if cfg.settings ? PAPERLESS_OCR_LANGUAGE then
-                lib.lists.unique (
+              if cfg.tesseractLanguages != null then
+                lib.unique (
                   [
                     "equ"
                     "osd"
                     "eng"
                   ]
-                  ++ lib.splitString "+" cfg.settings.PAPERLESS_OCR_LANGUAGE
+                  ++ cfg.tesseractLanguages
                 )
               else
                 null;
