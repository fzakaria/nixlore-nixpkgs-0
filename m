From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.svgdigitizer: 0.13.0 -> 0.14.1
Date: Thu, 20 Nov 2025 01:54:08 +0000
Message-ID: <463352.patch.87911efdc4ae@nixpkgs.nixlore.dev>
In-Reply-To: <463352@nixpkgs.nixlore.dev>
References: <463352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463352/commits/87911efdc4ae78b9057b550709ada7ceb2c3b640
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/echemdb/svgdigitizer/compare/0.13.0...0.14.1

Changelog: https://github.com/echemdb/svgdigitizer/blob/0.14.1/ChangeLog
---
 pkgs/development/python-modules/svgdigitizer/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
index 4e2441c48e68..1c12a5f258be 100644
--- a/pkgs/development/python-modules/svgdigitizer/default.nix
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "svgdigitizer";
-  version = "0.13.0";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "echemdb";
     repo = "svgdigitizer";
     tag = version;
-    hash = "sha256-UlcvCfNoEijIKoqSbufEZ6988rqwT2xDEy4P/9fdgVM=";
+    hash = "sha256-ZOR9CviQhPyJQjbLpR53ZVwaarrICg87vtzCL1nq+jE=";
   };
 
   build-system = [
@@ -69,6 +69,11 @@ buildPythonPackage rec {
     "svgdigitizer"
   ];
 
+  disabledTests = [
+    # test tries to connect to doi.org
+    "svgdigitizer.pdf.Pdf.bibliographic_entry"
+  ];
+
   pythonImportsCheck = [
     "svgdigitizer"
   ];
