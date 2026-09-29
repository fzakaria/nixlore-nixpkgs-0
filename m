From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] stirling-pdf: reduce oversized-input test allocation
Date: Tue, 29 Sep 2026 02:56:21 +0000
Message-ID: <568090.patch.8e99ba4c155e@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090/commits/8e99ba4c155e709c40a6bd220e0a9e7574307401
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Construct the same oversized base64 fixture directly, avoiding a transient 280 MiB char array that exhausts the Gradle test worker heap.

Assisted-by: Codex (GPT-6)
---
 .../st/stirling-pdf/avoid-oversize-test-oom.patch  | 14 ++++++++++++++
 pkgs/by-name/st/stirling-pdf/package.nix           |  3 +++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/st/stirling-pdf/avoid-oversize-test-oom.patch

diff --git a/pkgs/by-name/st/stirling-pdf/avoid-oversize-test-oom.patch b/pkgs/by-name/st/stirling-pdf/avoid-oversize-test-oom.patch
new file mode 100644
index 000000000000..c089ae77e231
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/avoid-oversize-test-oom.patch
@@ -0,0 +1,14 @@
+diff --git a/app/core/src/test/java/stirling/software/SPDF/controller/api/PdfTextEditorCharcodeControllerTest.java b/app/core/src/test/java/stirling/software/SPDF/controller/api/PdfTextEditorCharcodeControllerTest.java
+--- a/app/core/src/test/java/stirling/software/SPDF/controller/api/PdfTextEditorCharcodeControllerTest.java
++++ b/app/core/src/test/java/stirling/software/SPDF/controller/api/PdfTextEditorCharcodeControllerTest.java
+@@ -231,9 +231,7 @@ class PdfTextEditorCharcodeControllerTest {
+         EncodeCharcodesRequest req = new EncodeCharcodesRequest();
+         // A base64 string long enough that length/4*3 exceeds the 100MB cap, without
+         // ever allocating the decoded bytes (the guard runs before decode).
+-        char[] huge = new char[140 * 1024 * 1024];
+-        java.util.Arrays.fill(huge, 'A');
+-        req.setPdfBase64(new String(huge));
++        req.setPdfBase64("A".repeat(140 * 1024 * 1024));
+         req.setLocatorChar("M");
+         req.setText("M");
+         ResponseEntity<EncodeCharcodesResponse> resp = controller().encodeCharcodes(req);
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index a057c9a5b4f2..489d2b6cda7f 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -102,6 +102,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # A busy wait can finish before the timeout callback runs on loaded builders.
     ./fix-flaky-job-timeout-test.patch
+
+    # Avoid a 280 MiB temporary char array in the oversized-input test.
+    ./avoid-oversize-test-oom.patch
   ]
   ++ lib.optionals (withAdditionalFeatures || isDesktopVariant) [
     ./skip-proprietary-network-test.patch
