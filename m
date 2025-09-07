From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesseract: fix passthru override
Date: Sun, 07 Sep 2025 13:39:23 +0000
Message-ID: <440938.patch.268fce0c7422@nixpkgs.nixlore.dev>
In-Reply-To: <440938@nixpkgs.nixlore.dev>
References: <440938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440938/commits/268fce0c74222d4c470953c33c37cfed165fed1e
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/tesseract/wrapper.nix            | 60 +++++++++++--------
 1 file changed, 34 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/graphics/tesseract/wrapper.nix b/pkgs/applications/graphics/tesseract/wrapper.nix
index 8ac5058ceebc..bcf38d2ab29c 100644
--- a/pkgs/applications/graphics/tesseract/wrapper.nix
+++ b/pkgs/applications/graphics/tesseract/wrapper.nix
@@ -58,34 +58,42 @@ let
   passthru = { inherit tesseractBase languages tessdata; };
 
   # Only run test when all languages are available
-  test = lib.optionalAttrs (enableLanguages == null) {
-    tests.default =
-      runCommand "tesseract-test-ocr"
-        {
-          buildInputs = [
-            tesseractWithData
-            imagemagick
-          ];
-        }
-        ''
-          text="hello nix"
-
-          convert -size 400x40 xc:white -font 'DejaVu-Sans' -pointsize 20 \
-            -fill black -annotate +5+20 "$text" /tmp/test-img.png 2>/dev/null
-          ocrResult=$(tesseract /tmp/test-img.png - | tr -d "\f")
-
-          if [[ $ocrResult != $text ]]; then
-            echo "OCR test failed"
-            echo "expected: '$text'"
-            echo "actual: '$ocrResult'"
-            exit 1
-          fi
-          touch $out
-        '';
-  };
+  test =
+    runCommand "tesseract-test-ocr"
+      {
+        buildInputs = [
+          tesseractWithData
+          imagemagick
+        ];
+      }
+      ''
+        text="hello nix"
+
+        convert -size 400x40 xc:white -font 'DejaVu-Sans' -pointsize 20 \
+          -fill black -annotate +5+20 "$text" /tmp/test-img.png 2>/dev/null
+        ocrResult=$(tesseract /tmp/test-img.png - | tr -d "\f")
+
+        if [[ $ocrResult != $text ]]; then
+          echo "OCR test failed"
+          echo "expected: '$text'"
+          echo "actual: '$ocrResult'"
+          exit 1
+        fi
+        touch $out
+      '';
 
   tesseract =
-    (if enableLanguages == [ ] then tesseractBase else tesseractWithData) // passthru // test;
+    (if enableLanguages == [ ] then tesseractBase else tesseractWithData).overrideAttrs
+      (old: {
+        passthru =
+          (old.passthru or { })
+          // passthru
+          // lib.optionalAttrs (enableLanguages == null) {
+            tests = (old.passthru.tests or { }) // {
+              default = test;
+            };
+          };
+      });
 in
 if enableLanguagesHash == null then
   tesseract
