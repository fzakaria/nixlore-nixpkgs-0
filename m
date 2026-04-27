From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] pdfium: add integration test
Date: Mon, 27 Apr 2026 04:31:56 +0000
Message-ID: <513864.patch.c3bd66f6c921@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/c3bd66f6c921539d0f31267e3fef517224d231c8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6 sol medium
---
 pkgs/by-name/pd/pdfium/package.nix         |  5 ++
 pkgs/by-name/pd/pdfium/tests/default.nix   | 17 ++++++
 pkgs/by-name/pd/pdfium/tests/integration.c | 70 ++++++++++++++++++++++
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfium/tests/default.nix
 create mode 100644 pkgs/by-name/pd/pdfium/tests/integration.c

diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index 4e62201792df..3241520144da 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -431,6 +431,11 @@ stdenv.mkDerivation (finalAttrs: {
       }
       // lib.optionalAttrs canCrossTest {
         cross = pkgsCross.aarch64-multiplatform.pdfium;
+      }
+      // lib.optionalAttrs canRunTests {
+        integration = pkgsBuildHost.callPackage ./tests {
+          pdfium = finalAttrs.finalPackage;
+        };
       };
   };
 
diff --git a/pkgs/by-name/pd/pdfium/tests/default.nix b/pkgs/by-name/pd/pdfium/tests/default.nix
new file mode 100644
index 000000000000..b3acd3ecccb1
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/tests/default.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  pdfium,
+  runCommandCC,
+}:
+
+runCommandCC "pdfium-integration-test" { } ''
+  $CC \
+    -I${lib.getDev pdfium}/include/public \
+    ${./integration.c} \
+    -L${lib.getLib pdfium}/lib \
+    -lpdfium \
+    -o pdfium-integration-test
+
+  ./pdfium-integration-test
+  touch $out
+''
diff --git a/pkgs/by-name/pd/pdfium/tests/integration.c b/pkgs/by-name/pd/pdfium/tests/integration.c
new file mode 100644
index 000000000000..68d52bd72064
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/tests/integration.c
@@ -0,0 +1,70 @@
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdio.h>
+
+#include <fpdf_edit.h>
+#include <fpdfview.h>
+
+int main(void) {
+  int result = 1;
+  FPDF_DOCUMENT document = NULL;
+  FPDF_PAGE page = NULL;
+  FPDF_BITMAP bitmap = NULL;
+
+  FPDF_InitLibrary();
+
+  document = FPDF_CreateNewDocument();
+  if (!document) {
+    fputs("failed to create document\n", stderr);
+    goto cleanup;
+  }
+
+  page = FPDFPage_New(document, 0, 200, 100);
+  if (!page) {
+    fputs("failed to create page\n", stderr);
+    goto cleanup;
+  }
+
+  FPDF_PAGEOBJECT rectangle = FPDFPageObj_CreateNewRect(10, 10, 50, 40);
+  if (!rectangle || !FPDFPageObj_SetFillColor(rectangle, 255, 0, 0, 255) ||
+      !FPDFPath_SetDrawMode(rectangle, FPDF_FILLMODE_WINDING, false)) {
+    fputs("failed to create rectangle\n", stderr);
+    FPDFPageObj_Destroy(rectangle);
+    goto cleanup;
+  }
+
+  FPDFPage_InsertObject(page, rectangle);
+  if (!FPDFPage_GenerateContent(page)) {
+    fputs("failed to generate page content\n", stderr);
+    goto cleanup;
+  }
+
+  bitmap = FPDFBitmap_Create(200, 100, false);
+  if (!bitmap) {
+    fputs("failed to create bitmap\n", stderr);
+    goto cleanup;
+  }
+
+  FPDFBitmap_FillRect(bitmap, 0, 0, 200, 100, 0xffffffff);
+  FPDF_RenderPageBitmap(bitmap, page, 0, 0, 200, 100, 0, 0);
+
+  const unsigned char *buffer = FPDFBitmap_GetBuffer(bitmap);
+  const size_t size = (size_t)FPDFBitmap_GetStride(bitmap) * 100;
+  for (size_t i = 0; i < size; ++i) {
+    if (buffer[i] != 0xff) {
+      result = 0;
+      break;
+    }
+  }
+
+  if (result != 0) {
+    fputs("rendering did not change the bitmap\n", stderr);
+  }
+
+cleanup:
+  FPDFBitmap_Destroy(bitmap);
+  FPDF_ClosePage(page);
+  FPDF_CloseDocument(document);
+  FPDF_DestroyLibrary();
+  return result;
+}
