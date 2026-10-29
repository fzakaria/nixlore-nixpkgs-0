From: "Wild Sands" <152220115+wildsands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liteparse: support aarch64-darwin
Date: Thu, 29 Oct 2026 17:17:34 +0000
Message-ID: <580601.patch.847251328e65@nixpkgs.nixlore.dev>
In-Reply-To: <580601@nixpkgs.nixlore.dev>
References: <580601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580601/commits/847251328e6511f35435368ab21be879e1887e2b
X-GitHub-Login: wildsands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liteparse/package.nix | 28 +++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
index 1202f9643cf8..b8690d1f7dc6 100644
--- a/pkgs/by-name/li/liteparse/package.nix
+++ b/pkgs/by-name/li/liteparse/package.nix
@@ -24,6 +24,7 @@ let
         {
           "x86_64-linux" = "pdfium-linux-x64";
           "aarch64-linux" = "pdfium-linux-arm64";
+          "aarch64-darwin" = "pdfium-mac-arm64";
         }
         .${stdenv.hostPlatform.system};
 
@@ -31,6 +32,7 @@ let
         {
           "pdfium-linux-x64" = "sha256-r5byH9jp1TlVAT2tHRewA9ASACXnh7fOYRpoXVcodZQ=";
           "pdfium-linux-arm64" = "sha256-6B7ER90ACX6y/CbP+IvlPqMhSVcRpDr56ntQvr3qkiY=";
+          "pdfium-mac-arm64" = "sha256-lUzTFf99fsUYJMxiia0bAKCYFTPLl2Klb9EivKoSzSc=";
         }
         .${asset};
     in
@@ -117,14 +119,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doCheck = false;
 
-  preBuild = ''
-    mkdir -p "$HOME/.tesseract-rs"
-    cp -rL .tesseract-rs/third_party "$HOME/.tesseract-rs/"
-    chmod -R u+w "$HOME/.tesseract-rs"
-    mkdir -p "$HOME/.tesseract-rs/tessdata"
-    cp ${tesseract.languages.eng} "$HOME/.tesseract-rs/tessdata/eng.traineddata"
-    cp ${tesseract.languages.tur} "$HOME/.tesseract-rs/tessdata/tur.traineddata"
-  '';
+  preBuild =
+    let
+      # https://github.com/cafercangundogdu/tesseract-rs/blob/v0.2.0/build.rs#L16
+      tesseractRsDir =
+        if stdenv.hostPlatform.isDarwin then
+          "$HOME/Library/Application Support/tesseract-rs"
+        else
+          "$HOME/.tesseract-rs";
+    in
+    ''
+      mkdir -p "${tesseractRsDir}"
+      cp -rL .tesseract-rs/third_party "${tesseractRsDir}/"
+      chmod -R u+w "${tesseractRsDir}"
+      mkdir -p "${tesseractRsDir}/tessdata"
+      cp ${tesseract.languages.eng} "${tesseractRsDir}/tessdata/eng.traineddata"
+      cp ${tesseract.languages.tur} "${tesseractRsDir}/tessdata/tur.traineddata"
+    '';
 
   env = {
     OPENSSL_NO_VENDOR = true;
@@ -154,6 +165,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "aarch64-darwin"
     ];
     mainProgram = "lit";
   };
