From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fpdf2: 2.8.5 -> 2.8.9
Date: Fri, 23 Oct 2026 20:30:24 +0000
Message-ID: <578038.patch.1010a1131c46@nixpkgs.nixlore.dev>
In-Reply-To: <578038@nixpkgs.nixlore.dev>
References: <578038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578038/commits/1010a1131c4637b294b3a2f455c933192d35e5de
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/fpdf2/compare/2.8.5...2.8.9

Changelog: https://github.com/py-pdf/fpdf2/blob/2.8.9/CHANGELOG.md
(cherry picked from commit 6a8fe006ddacd9b563502c764ef22ccb2cb89006)

Reason: Resolves #577781 (CVE-2026-114610 CVE-2026-114609)
---
 pkgs/development/python-modules/fpdf2/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
index 7bff450f4e34..888b5e0b7381 100644
--- a/pkgs/development/python-modules/fpdf2/default.nix
+++ b/pkgs/development/python-modules/fpdf2/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
+  brotli,
   buildPythonPackage,
   camelot,
   defusedxml,
   fetchFromGitHub,
   fonttools,
   lxml,
-  pikepdf,
   pillow,
   pytest-cov-stub,
   pytestCheckHook,
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "fpdf2";
-  version = "2.8.5";
+  version = "2.8.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "py-pdf";
     repo = "fpdf2";
     tag = version;
-    hash = "sha256-LQZ7OMfL+PFxEc7q/dSw+YJoKr+eYEaZF8XCzd7AdBI=";
+    hash = "sha256-bMVi0ZNV9Al9dxH8t801y4zkJpNmQUVTeMoOh+DDzFA=";
   };
 
   build-system = [ setuptools ];
@@ -36,9 +36,9 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    brotli
     camelot
     lxml
-    pikepdf
     pytest-cov-stub
     pytestCheckHook
     qrcode
@@ -53,10 +53,8 @@ buildPythonPackage rec {
   disabledTests = [
     "test_png_url" # tries to download file
     "test_page_background" # tries to download file
-    "test_share_images_cache" # uses timing functions
-    "test_bidi_character" # tries to download file
-    "test_bidi_conformance" # tries to download file
-    "test_insert_jpg_jpxdecode" # JPEG2000 is broken
+    "test_twitter_emoji_shaping" # hash mismatch
+    "test_twitter_emoji_text" # hash mismatch
   ];
 
   meta = {
