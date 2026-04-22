From: "myul" <52401682+mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.spectacle: backport tesseract linking fix for OCR
Date: Wed, 22 Apr 2026 02:58:57 +0000
Message-ID: <512240.patch.296f66161ac2@nixpkgs.nixlore.dev>
In-Reply-To: <512240@nixpkgs.nixlore.dev>
References: <512240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512240/commits/296f66161ac2688f34472da6d85a33556c3e7b2b
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/spectacle/default.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/kde/plasma/spectacle/default.nix b/pkgs/kde/plasma/spectacle/default.nix
index 7b158359610b..098bc2394cca 100644
--- a/pkgs/kde/plasma/spectacle/default.nix
+++ b/pkgs/kde/plasma/spectacle/default.nix
@@ -1,19 +1,29 @@
 {
-  lib,
+  fetchpatch,
   mkKdeDerivation,
+  pkg-config,
   qtwayland,
   qtmultimedia,
   opencv,
   tesseractLanguages ? [ ],
   tesseract5,
 }:
-let
-  tesseract = tesseract5.override { enableLanguages = tesseractLanguages; };
-in
 mkKdeDerivation {
   pname = "spectacle";
 
+  # Backport the upstream switch from runtime QLibrary loading to direct
+  # linking so Spectacle OCR can find Tesseract reliably on NixOS.
+  patches = [
+    (fetchpatch {
+      url = "https://invent.kde.org/graphics/spectacle/-/commit/13b0be099e7abe9bbb17b90e62c2e83afb248db7.patch";
+      hash = "sha256-HEgHsuajaF+WVMiRp0YKRmi+/NsIy5s8frwMJRIdDY8=";
+    })
+  ];
+
+  extraNativeBuildInputs = [ pkg-config ];
+
   extraBuildInputs = [
+    (tesseract5.override { enableLanguages = tesseractLanguages; })
     qtwayland
     qtmultimedia
     (opencv.override {
@@ -26,10 +36,5 @@ mkKdeDerivation {
     })
   ];
 
-  # no point adding the dependency when we have no language packs
-  preFixup = lib.optionalString (tesseractLanguages != [ ]) ''
-    patchelf --add-needed libtesseract.so.5 --add-rpath ${tesseract}/lib $out/bin/spectacle
-  '';
-
   meta.mainProgram = "spectacle";
 }
