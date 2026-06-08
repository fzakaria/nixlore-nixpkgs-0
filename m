From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpdf: build with zopfli support
Date: Mon, 08 Jun 2026 12:52:16 +0000
Message-ID: <529515.patch.d410e9eabc4d@nixpkgs.nixlore.dev>
In-Reply-To: <529515@nixpkgs.nixlore.dev>
References: <529515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529515/commits/d410e9eabc4d9b37517b3ff94ba0a8b844dcbb8d
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpdf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index b3877e9943c3..5db87c3e8a43 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -7,6 +7,7 @@
   perl,
   zlib,
   bash,
+  zopfli,
   ctestCheckHook,
 
   # for passthru.tests
@@ -42,8 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    zlib
     libjpeg
+    zlib
+    zopfli
   ];
 
   nativeCheckInputs = [
@@ -56,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "SHOW_FAILED_TEST_OUTPUT" true)
+    (lib.cmakeBool "ZOPFLI" true)
   ];
 
   preConfigure = ''
