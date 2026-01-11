From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.md2pdf: 1.0.1 -> 2.0.0
Date: Sun, 11 Jan 2026 16:06:50 +0000
Message-ID: <479067.patch.3cac4721a9b7@nixpkgs.nixlore.dev>
In-Reply-To: <479067@nixpkgs.nixlore.dev>
References: <479067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479067/commits/3cac4721a9b7569da9cd72efe489b0b14e94017a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmaupetit/md2pdf/compare/1.0.1...v2.0.0

Changelog: https://github.com/jmaupetit/md2pdf/blob/v2.0.0/CHANGELOG.md
---
 .../python-modules/md2pdf/default.nix         | 33 ++++++++++---------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/md2pdf/default.nix b/pkgs/development/python-modules/md2pdf/default.nix
index cb866fe9eedb..e3cdf1cfe9b8 100644
--- a/pkgs/development/python-modules/md2pdf/default.nix
+++ b/pkgs/development/python-modules/md2pdf/default.nix
@@ -1,37 +1,40 @@
 {
   buildPythonPackage,
-  docopt,
+  click,
   fetchFromGitHub,
+  hatchling,
+  jinja2,
   lib,
-  markdown2,
+  markdown,
+  pygments,
+  pymdown-extensions,
   pytest-cov-stub,
   pytestCheckHook,
-  setuptools,
+  python-frontmatter,
   weasyprint,
 }:
 
 buildPythonPackage rec {
   pname = "md2pdf";
-  version = "1.0.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmaupetit";
     repo = "md2pdf";
-    tag = version;
-    hash = "sha256-9B1vVfcBHk+xdE2Xouu95j3Hp4xm9d5DgPv2zKwCvHY=";
+    tag = "v${version}";
+    hash = "sha256-Do4GW3Z1LmcFSOSCQ0ESztJSrtaNp+2gfci2tDH3+E8=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"pytest-runner",' ""
-  '';
-
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
-    docopt
-    markdown2
+    click
+    jinja2
+    markdown
+    pygments
+    pymdown-extensions
+    python-frontmatter
     weasyprint
   ];
 
@@ -47,7 +50,7 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    changelog = "https://github.com/jmaupetit/md2pdf/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/jmaupetit/md2pdf/blob/${src.tag}/CHANGELOG.md";
     description = "Markdown to PDF conversion tool";
     homepage = "https://github.com/jmaupetit/md2pdf";
     license = lib.licenses.mit;
