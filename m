From: "Raul E Rangel" <raul@bestmail.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/stirling-pdf: test office-to-PDF conversion
Date: Tue, 27 Oct 2026 04:07:04 +0000
Message-ID: <579508.patch.657a67b7fe39@nixpkgs.nixlore.dev>
In-Reply-To: <579508@nixpkgs.nixlore.dev>
References: <579508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579508/commits/657a67b7fe396397e7ae4f6e0d388b472e93486d
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert a CSV through LibreOffice and check the PDF contains its text.
This fails without the previous commit.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/stirling-pdf.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/stirling-pdf.nix b/nixos/tests/stirling-pdf.nix
index 40b1d090dd4a..8f8d76b17ec6 100644
--- a/nixos/tests/stirling-pdf.nix
+++ b/nixos/tests/stirling-pdf.nix
@@ -38,6 +38,10 @@ in
         };
       };
       environment.etc."stirling-test.pdf".source = fixture;
+      environment.etc."stirling-test.csv".text = ''
+        Item,Amount
+        OFFICE WORDS,42
+      '';
       environment.systemPackages = [
         pkgs.curl
         pkgs.poppler-utils
@@ -75,5 +79,13 @@ in
     )
     machine.succeed("pdfinfo /tmp/image-redacted.pdf | grep -q 'Pages:.*1'")
     machine.succeed("! pdftotext /tmp/image-redacted.pdf - | grep -q 'REMOVE ME 12345'")
+
+    # Office documents are converted by LibreOffice running inside the
+    # service's sandbox.
+    machine.succeed(
+        "curl -fsS -X POST http://127.0.0.1:${toString port}/api/v1/convert/file/pdf "
+        "-F fileInput=@/etc/stirling-test.csv -o /tmp/office.pdf"
+    )
+    machine.succeed("pdftotext /tmp/office.pdf - | grep -q 'OFFICE WORDS'")
   '';
 }
