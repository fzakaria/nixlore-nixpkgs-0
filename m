From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] visidata: fix checkPhase, add missing dependencies
Date: Thu, 29 Oct 2026 07:03:52 +0000
Message-ID: <580408.patch.96f8d2f2829c@nixpkgs.nixlore.dev>
In-Reply-To: <580408@nixpkgs.nixlore.dev>
References: <580408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580408/commits/96f8d2f2829c02197821e93e11e0635e284504e0
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

40e5b8c6053f moved the test invocation from checkPhase into preCheck.
Without a checkPhase, buildPythonApplication sets no installCheckPhase,
so preCheck never ran and dev/test.sh was dead; only versionCheckHook
ran ("no Makefile or custom installCheckPhase, doing nothing").

Restoring checkPhase surfaced 11 failures on 3.5:
- 10 duckdb tests: add duckdb, which upstream requires for its loader
- issue3195: sets LC_NUMERIC=en_US.UTF-8; provide glibcLocales

Also:
- add requests-cache, pyairtable, matrix-client and pyxlsb, which are
  now packaged in nixpkgs
- add tabula-py behind withTabula (default false): it pulls in openjdk
  (~900 MB) for the pdf-tables loader alone
- drop setuptools and importlib-metadata: only imported by sub-app
  setup.py files resp. not at all (stdlib importlib.metadata is used)
- license: gpl3 -> gpl3Only (setup.py declares GPL-3.0-only)
- changelog: use src.tag

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/vi/visidata/package.nix | 29 ++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
index 41fd4c824d98..901c8451e407 100644
--- a/pkgs/by-name/vi/visidata/package.nix
+++ b/pkgs/by-name/vi/visidata/package.nix
@@ -6,11 +6,14 @@
 
   # dependencies
   xclip,
+  glibcLocales,
 
   # tests
   versionCheckHook,
 
   withPcap ? true,
+  # tabula-py pulls in openjdk
+  withTabula ? false,
   withXclip ? stdenv.hostPlatform.isLinux,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -61,7 +64,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       #namestand
       #datapackage
       pdfminer-six
-      #tabula
       vobject
       tabulate
       wcwidth
@@ -75,17 +77,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
       psutil
       numpy
       shapely
+      duckdb
 
-      #requests_cache
+      requests-cache
       beautifulsoup4
 
       faker
       praw
       zulip
-      #pyairtable
-
-      setuptools
-      importlib-metadata
+      pyairtable
+      matrix-client
+      pyxlsb
     ]
     ++ lib.optionals withPcap (
       with python3Packages;
@@ -94,6 +96,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         dnslib
       ]
     )
+    ++ lib.optionals withTabula [ python3Packages.tabula-py ]
     ++ lib.optionals withXclip [
       xclip
     ];
@@ -102,6 +105,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     versionCheckHook
   ];
 
+  # tests/issue3195.vdx sets LC_NUMERIC=en_US.UTF-8
+  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
+  };
+
   # check phase uses the output bin, which is not possible when cross-compiling
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
@@ -116,7 +124,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     patchShebangs tests/
     substituteInPlace tests/test-vdx.sh --replace-fail "bin/vd" "$out/bin/vd"
+  '';
+
+  checkPhase = ''
+    runHook preCheck
     bash dev/test.sh
+    runHook postCheck
   '';
 
   postInstall = ''
@@ -129,12 +142,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Interactive terminal multitool for tabular data";
     mainProgram = "visidata";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       raskin
       markus1189
     ];
     homepage = "https://visidata.org/";
-    changelog = "https://github.com/saulpw/visidata/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/saulpw/visidata/blob/${finalAttrs.src.tag}/CHANGELOG.md";
   };
 })
