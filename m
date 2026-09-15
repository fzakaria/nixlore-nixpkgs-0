From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.18.3 -> 1.18.4
Date: Tue, 15 Sep 2026 08:36:32 +0000
Message-ID: <563511.patch.10ae0ed33ec6@nixpkgs.nixlore.dev>
In-Reply-To: <563511@nixpkgs.nixlore.dev>
References: <563511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563511/commits/10ae0ed33ec6f4f89699323a8be62e8a20f67259
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Samsung/CredSweeper/compare/v1.18.3...v1.18.4

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.18.4
---
 .../python-modules/credsweeper/default.nix    | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index fb09758a484b..eb0ddb3f024b 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -1,19 +1,21 @@
 {
   lib,
   stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
   base58,
   beautifulsoup4,
   bech32,
   brotli,
-  buildPythonPackage,
   colorama,
   cryptography,
-  deepdiff,
-  fetchFromGitHub,
   gitpython,
-  hatchling,
   humanfriendly,
-  hypothesis,
   lxml,
   numpy,
   odfpy,
@@ -21,39 +23,43 @@
   openpyxl,
   pandas,
   pdfminer-six,
-  psutil,
   pybase62,
   pygments,
   pyjks,
   pysquashfsimage,
-  pytestCheckHook,
   python-dateutil,
   python-docx,
   python-pptx,
-  pythonOlder,
   pyxlsb,
   pyyaml,
   rpmfile,
   striprtf,
   tqdm,
-  versionCheckHook,
   whatthepatch,
   xlrd,
+  # python>=3.14 only:
   zstandard,
+
+  # tests
+  deepdiff,
+  hypothesis,
+  psutil,
+  pytestCheckHook,
+  pythonOlder,
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.18.3";
+  version = "1.18.4";
   pyproject = true;
-
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3PE/tf8GjDY6yakMuWCTcCVZMobiEx/o/QJQdJai4JY=";
+    hash = "sha256-1ElNvejQc5pzMvPJVjEyCkIY14M42W0ktNY83WKWk7A=";
   };
 
   build-system = [ hatchling ];
@@ -126,6 +132,7 @@ buildPythonPackage (finalAttrs: {
     "test_it_works_n"
     "test_log_n"
     "test_log_p"
+    "test_sqlite_injection_n"
   ];
 
   meta = {
