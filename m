From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pikepdf: 9.8.1 -> 9.11.0
Date: Wed, 16 Jul 2025 03:40:29 +0000
Message-ID: <425668.patch.51e89af9bde0@nixpkgs.nixlore.dev>
In-Reply-To: <425668@nixpkgs.nixlore.dev>
References: <425668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425668/commits/51e89af9bde0ab3d6501011f4ec32cc3a2bb4c55
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v9.8.1...v9.11.0

Changelog: https://github.com/pikepdf/pikepdf/blob/v9.11.0/docs/releasenotes/version9.md
---
 .../python-modules/pikepdf/default.nix        |  4 ++--
 .../python-modules/pikepdf/paths.patch        | 22 +++++++++----------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index dff804cbb782..6f92156c4ae9 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "pikepdf";
-  version = "9.8.1";
+  version = "9.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-gFaGHml1F5i+w68xapmPHYUK760rT4GJzTWTkDsIwC8=";
+    hash = "sha256-mdH7bFfUzjSOOIhRK4GpizohFB82s8v9N2yEX2X/dms=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/pikepdf/paths.patch b/pkgs/development/python-modules/pikepdf/paths.patch
index 83cebed5cc23..4392b7799cf2 100644
--- a/pkgs/development/python-modules/pikepdf/paths.patch
+++ b/pkgs/development/python-modules/pikepdf/paths.patch
@@ -1,18 +1,18 @@
 diff --git a/src/pikepdf/_methods.py b/src/pikepdf/_methods.py
-index da40043f..4f566f01 100644
+index 62939b47..d4807ef2 100644
 --- a/src/pikepdf/_methods.py
 +++ b/src/pikepdf/_methods.py
-@@ -74,7 +74,7 @@ def _mudraw(buffer, fmt) -> bytes:
-         tmp_in.flush()
+@@ -69,7 +69,7 @@ def _single_page_pdf(page: Page) -> bytes:
  
-         proc = run(
--            ['mutool', 'draw', '-F', fmt, '-o', '-', tmp_in.name],
-+            ['@mutool@', 'draw', '-F', fmt, '-o', '-', tmp_in.name],
-             capture_output=True,
-             check=True,
-         )
+ def _run_mudraw(in_path: Path, out_pattern: Path) -> Path:
+     run(
+-        ['mutool', 'draw', '-o', str(out_pattern), str(in_path)],
++        ['@mutool@', 'draw', '-o', str(out_pattern), str(in_path)],
+         check=True,
+     )
+     out_path = out_pattern.with_name(out_pattern.name.format(1))  # Replace %d with 1
 diff --git a/src/pikepdf/jbig2.py b/src/pikepdf/jbig2.py
-index 901f3b6f..45551820 100644
+index aff8c657..5bcf1b4f 100644
 --- a/src/pikepdf/jbig2.py
 +++ b/src/pikepdf/jbig2.py
 @@ -72,7 +72,7 @@ class JBIG2Decoder(JBIG2DecoderInterface):
@@ -25,7 +25,7 @@ index 901f3b6f..45551820 100644
                  "--format",
                  "png",
 @@ -101,7 +101,7 @@ class JBIG2Decoder(JBIG2DecoderInterface):
-     def _version(self) -> Version:
+     def _version(self) -> Version | None:
          try:
              proc = self._run(
 -                ['jbig2dec', '--version'],
