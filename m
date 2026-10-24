From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.ladybird: add PDF viewer test
Date: Sat, 24 Oct 2026 17:48:08 +0000
Message-ID: <578408.patch.e0e190f88546@nixpkgs.nixlore.dev>
In-Reply-To: <578408@nixpkgs.nixlore.dev>
References: <578408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578408/commits/e0e190f8854673945243a9b5d6e6bf7997bd00e8
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ladybird.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/ladybird.nix b/nixos/tests/ladybird.nix
index 216c8f4418bc..1f8aa6ed6879 100644
--- a/nixos/tests/ladybird.nix
+++ b/nixos/tests/ladybird.nix
@@ -2,7 +2,10 @@
 {
   name = "ladybird";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ fgaz ];
+    maintainers = [
+      fgaz
+      schembriaiden
+    ];
   };
 
   nodes.machine =
@@ -14,6 +17,10 @@
 
       services.xserver.enable = true;
       programs.ladybird.enable = true;
+      environment.systemPackages = [
+        pkgs.groff
+        pkgs.groff.perl
+      ];
     };
 
   enableOCR = true;
@@ -28,5 +35,12 @@
     machine.send_key("ctrl-tab")
     machine.wait_for_text("Hello world")
     machine.screenshot("screen")
+
+    # Check that the PDF.js viewer renders the document, not just its toolbar.
+    machine.succeed("printf '.ps 32\\n.sp 1i\\nPDF rendering works\\n' | SOURCE_DATE_EPOCH=1 groff -Tpdf > /tmp/ladybird-test.pdf")
+    machine.send_key("ctrl-l")
+    machine.send_chars("file:///tmp/ladybird-test.pdf\n")
+    machine.wait_for_text("PDF rendering works")
+    machine.screenshot("pdf")
   '';
 }
