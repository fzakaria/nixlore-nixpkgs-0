From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liteparse: minor cleanup
Date: Tue, 04 Aug 2026 22:42:11 +0000
Message-ID: <549325.patch.d2557dac9948@nixpkgs.nixlore.dev>
In-Reply-To: <549325@nixpkgs.nixlore.dev>
References: <549325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549325/commits/d2557dac9948578f6e6e15f666a8c7c5f663446a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liteparse/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
index 9545faedc614..f67f8d727925 100644
--- a/pkgs/by-name/li/liteparse/package.nix
+++ b/pkgs/by-name/li/liteparse/package.nix
@@ -65,6 +65,7 @@ in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "liteparse";
   version = "2.8.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
@@ -77,9 +78,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mkdir -p .tesseract-rs/third_party
     ln -s ${leptonicaSrc} .tesseract-rs/third_party/leptonica
     ln -s ${tesseractSrc} .tesseract-rs/third_party/tesseract
-
-    # tesseract-rs builds leptonica/tesseract via cmake and expects libraries under
-    # lib/, while newer upstream sources may install to lib64 on some platforms.
+  ''
+  # tesseract-rs builds leptonica/tesseract via cmake and expects libraries under
+  # lib/, while newer upstream sources may install to lib64 on some platforms.
+  + ''
     tesseractRsBuildRs=$(echo "$cargoDepsCopy"/source-registry-*/tesseract-rs-*/build.rs)
     substituteInPlace "$tesseractRsBuildRs" \
       --replace-fail \
@@ -126,13 +128,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     OPENSSL_NO_VENDOR = true;
-    PDFIUM_INCLUDE_PATH = "${pdfium}/include";
-    PDFIUM_LIB_PATH = "${pdfium}/lib";
+    PDFIUM_INCLUDE_PATH = "${lib.getInclude pdfium}/include";
+    PDFIUM_LIB_PATH = "${lib.getLib pdfium}/lib";
   };
 
   postInstall = ''
     wrapProgram $out/bin/lit \
-      --set PDFIUM_LIB_PATH "${pdfium}/lib" \
+      --set PDFIUM_LIB_PATH "${lib.getLib pdfium}/lib" \
       --set TESSDATA_PREFIX "${tesseract}/share/tessdata"
   '';
 
