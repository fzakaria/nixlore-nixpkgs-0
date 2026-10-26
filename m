From: "reo101" <pavel.atanasov2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waytator: make tesseract optional
Date: Mon, 26 Oct 2026 11:54:55 +0000
Message-ID: <579192.patch.f1d804051468@nixpkgs.nixlore.dev>
In-Reply-To: <579192@nixpkgs.nixlore.dev>
References: <579192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579192/commits/f1d8040514687d908853e117b2cd9ff7f0a1c795
X-GitHub-Login: reo101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tesseract is only invoked at runtime, for OCR.
Gate it behind the enableOcr flag (default true).
---
 pkgs/by-name/wa/waytator/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index 789dec916120..92ad8474a348 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -23,6 +23,8 @@
   wl-clipboard,
   gifski,
   tesseract,
+
+  enableOcr ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "waytator";
@@ -64,11 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     wrapProgram $out/bin/waytator \
       --prefix PATH : ${
-        lib.makeBinPath [
-          tesseract
-          wl-clipboard
-          gifski
-        ]
+        lib.makeBinPath (
+          [
+            wl-clipboard
+            gifski
+          ]
+          ++ lib.optional enableOcr tesseract
+        )
       }
   '';
 
