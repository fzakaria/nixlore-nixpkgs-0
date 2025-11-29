From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bx-py-utils: 113 -> 114
Date: Sat, 29 Nov 2025 22:59:16 +0000
Message-ID: <466411.patch.471f2f237e02@nixpkgs.nixlore.dev>
In-Reply-To: <466411@nixpkgs.nixlore.dev>
References: <466411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466411/commits/471f2f237e0238a2464fbe8d4edc2576a16f06de
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/boxine/bx_py_utils/compare/v113...v114

Changelog: https://github.com/boxine/bx_py_utils/releases/tag/v114
---
 .../python-modules/bx-py-utils/default.nix           | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/bx-py-utils/default.nix b/pkgs/development/python-modules/bx-py-utils/default.nix
index c31f520cf80a..c954dfbf14da 100644
--- a/pkgs/development/python-modules/bx-py-utils/default.nix
+++ b/pkgs/development/python-modules/bx-py-utils/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   beautifulsoup4,
   boto3,
@@ -19,17 +18,14 @@
 
 buildPythonPackage rec {
   pname = "bx-py-utils";
-  version = "113";
-
-  disabled = pythonOlder "3.10";
-
+  version = "114";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "boxine";
     repo = "bx_py_utils";
     tag = "v${version}";
-    hash = "sha256-rpDRLiqcbg/aRzdmKwGJAGrhBJTA+7tXsjPUIeeC03I=";
+    hash = "sha256-AAn1e5HuSngEnCoCpOvVjxavZbiH2YL+38gXxhqLLBo=";
   };
 
   postPatch = ''
@@ -78,10 +74,6 @@ buildPythonPackage rec {
     "test_assert_html_snapshot_by_css_selector"
     # test accesses the internet
     "test_happy_path"
-    # test assumes a virtual environment
-    "test_code_style"
-    # AssertionError: Lists differ: ['my...
-    "test_import_all_files"
   ];
 
   disabledTestPaths = [
