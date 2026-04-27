From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] pdfium: add pypdfium2 passthru test
Date: Mon, 27 Apr 2026 04:31:57 +0000
Message-ID: <513864.patch.7c6f510ed3fa@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/7c6f510ed3fa6090d557f42360baa4adb9153831
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfium/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index 3241520144da..e3b3dc711f94 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -436,6 +436,9 @@ stdenv.mkDerivation (finalAttrs: {
         integration = pkgsBuildHost.callPackage ./tests {
           pdfium = finalAttrs.finalPackage;
         };
+        pypdfium2 = pkgsBuildHost.python3Packages.pypdfium2.override {
+          pdfium = finalAttrs.finalPackage;
+        };
       };
   };
 
