From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.imagecodecs: 2026.6.26 -> 2026.10.10
Date: Mon, 02 Nov 2026 06:25:01 +0000
Message-ID: <582105.patch.f5b80b9a7f8b@nixpkgs.nixlore.dev>
In-Reply-To: <582105@nixpkgs.nixlore.dev>
References: <582105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582105/commits/f5b80b9a7f8be014c4a18112cdab915ce2c2dd70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cgohlke/imagecodecs/compare/v2026.6.26...v2026.10.10

Changelog: https://github.com/cgohlke/imagecodecs/blob/v2026.10.10/CHANGES.rst
---
 .../python-modules/imagecodecs/default.nix    | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
index e07a06619ef2..92afe55669d3 100644
--- a/pkgs/development/python-modules/imagecodecs/default.nix
+++ b/pkgs/development/python-modules/imagecodecs/default.nix
@@ -21,15 +21,17 @@
   libpng,
   libtiff,
   libwebp,
+  openjph,
   xz,
   zlib,
 
   # tests
+  pytest-run-parallel,
   pytestCheckHook,
 }:
 
 let
-  version = "2026.6.26";
+  version = "2026.10.10";
 in
 buildPythonPackage rec {
   pname = "imagecodecs";
@@ -40,7 +42,7 @@ buildPythonPackage rec {
     owner = "cgohlke";
     repo = "imagecodecs";
     tag = "v${version}";
-    hash = "sha256-0o4zSf1iCzxph9tQ+b2nShaRWeCBuszf/r85Zg1BGTY=";
+    hash = "sha256-PGctU16wv0bisjJ8JwZxfUrIMzU9lR0A+pnvoBl2SY4=";
   };
 
   build-system = [
@@ -66,6 +68,7 @@ buildPythonPackage rec {
     libwebp
     pkgs.lz4
     openjpeg
+    openjph
     xz # liblzma
     zlib
     pkgs.zstd
@@ -82,9 +85,25 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
+    pytest-run-parallel
     pytestCheckHook
   ];
 
+  preCheck = ''
+    # import from $out
+    rm -r imagecodecs
+  '';
+
+  disabledTests = [
+    # alpha channel not supported by codec
+    "jpeg8-rgba"
+    "jpeg8-uint8-rgba"
+    # lossless mode not supported by legacy JPEG codec
+    "test_imread_imwrite"
+    # we don't package liblzf
+    "test_lzf_exceptions"
+  ];
+
   pythonImportsCheck = [
     "imagecodecs"
   ];
